const mysql = require('mysql');
const { connectionConfig, queryAsync } = require('./routes/shared.cjs');

const MIN_SHARED_BOOKS = 6;
const MAX_NEIGHBOURS = 10;

function calculateNeighbours(ratingRows, userId, candidateRows, bookStatsRows, activeUserCount) {
  const ratingsByUser = new Map();

  for (const row of ratingRows) {
    const user = String(row.user);
    const book = String(row.book);
    const rating = Number(row.rating);
    if (!user || !book || !Number.isFinite(rating)) {
      throw new Error('Invalid rating row encountered while calculating neighbours.');
    }

    if (!ratingsByUser.has(user)) {
      ratingsByUser.set(user, new Map());
    }

    const userRatings = ratingsByUser.get(user);
    const previous = userRatings.get(book);
    userRatings.set(book, previous
      ? { total: previous.total + rating, count: previous.count + 1 }
      : { total: rating, count: 1 });
  }

  const bookStats = new Map();
  for (const row of bookStatsRows) {
    const average = Number(row.average);
    const raters = Number(row.raters);
    if (!Number.isFinite(average) || !Number.isFinite(raters) || raters < 1) {
      throw new Error('Invalid book statistics encountered while calculating neighbours.');
    }
    bookStats.set(String(row.book), { average, raters });
  }

  const harshnessByUser = new Map();
  for (const [user, userRatings] of ratingsByUser) {
    let totalDeviation = 0;
    for (const [book, value] of userRatings) {
      const rating = value.total / value.count;
      const stats = bookStats.get(book);
      if (!stats) {
        throw new Error('Missing book statistics while calculating neighbour harshness.');
      }
      totalDeviation += rating - stats.average;
    }
    harshnessByUser.set(user, totalDeviation / userRatings.size);
  }

  const targetRatings = ratingsByUser.get(String(userId));
  if (!targetRatings) {
    return { harshnessIndex: null, neighbours: [] };
  }

  const targetHarshness = harshnessByUser.get(String(userId));
  const neighbours = [];

  for (const candidate of candidateRows) {
    const candidateId = String(candidate.user_id);
    if (candidateId === String(userId)) {
      continue;
    }

    const candidateRatings = ratingsByUser.get(candidateId);
    if (!candidateRatings) {
      continue;
    }

    let overlap = 0;
    let weightedDot = 0;
    let targetNorm = 0;
    let candidateNorm = 0;

    for (const [book, targetValue] of targetRatings) {
      const candidateValue = candidateRatings.get(book);
      if (!candidateValue) {
        continue;
      }

      overlap += 1;
      const stats = bookStats.get(book);
      if (!stats || activeUserCount < 1) {
        throw new Error('Missing popularity statistics while calculating neighbours.');
      }
      const popularityRatio = stats.raters / activeUserCount;
      const nicheWeight = 1 + Math.log(1 / popularityRatio);
      const targetResidual = targetValue.total / targetValue.count
        - stats.average
        - targetHarshness;
      const candidateResidual = candidateValue.total / candidateValue.count
        - stats.average
        - harshnessByUser.get(candidateId);

      weightedDot += nicheWeight * targetResidual * candidateResidual;
      targetNorm += nicheWeight * targetResidual * targetResidual;
      candidateNorm += nicheWeight * candidateResidual * candidateResidual;
    }

    if (overlap !== Number(candidate.shared_books)) {
      continue;
    }

    const denominator = Math.sqrt(targetNorm * candidateNorm);
    if (denominator === 0) {
      continue;
    }

    const cosineSimilarity = Math.max(0, Math.min(1, weightedDot / denominator));
    if (cosineSimilarity === 0) {
      continue;
    }

    const overlapConfidence = overlap / (overlap + MIN_SHARED_BOOKS - 1);
    neighbours.push({
      neighbourId: candidateId,
      similarityRate: Number((cosineSimilarity * overlapConfidence).toFixed(6)),
      sharedBooks: overlap
    });
  }

  neighbours.sort((left, right) =>
    right.similarityRate - left.similarityRate
    || right.sharedBooks - left.sharedBooks
    || left.neighbourId.localeCompare(right.neighbourId)
  );

  return {
    harshnessIndex: Number(targetHarshness.toFixed(6)),
    neighbours: neighbours.slice(0, MAX_NEIGHBOURS)
  };
}

function transactionAction(connection, action) {
  return new Promise((resolve, reject) => {
    connection[action](error => error ? reject(error) : resolve());
  });
}

async function recomputeNeighbours(userId) {
  if (typeof userId !== 'string' || !userId) {
    throw new TypeError('A user login is required to calculate neighbours.');
  }

  const db = mysql.createConnection(connectionConfig);
  let transactionStarted = false;

  try {
    await transactionAction(db, 'beginTransaction');
    transactionStarted = true;

    const candidateRows = await queryAsync(
      db,
      `SELECT other_ratings.\`user\` AS \`user_id\`,
              COUNT(DISTINCT own_ratings.\`book\`) AS \`shared_books\`
       FROM \`ratings\` AS own_ratings
       JOIN \`ratings\` AS other_ratings
         ON other_ratings.\`book\` = own_ratings.\`book\`
        AND other_ratings.\`user\` <> own_ratings.\`user\`
       WHERE own_ratings.\`user\` = ?
       GROUP BY other_ratings.\`user\`
       HAVING COUNT(DISTINCT own_ratings.\`book\`) >= ?`,
      [userId, MIN_SHARED_BOOKS]
    );
    const userIds = Array.from(new Set([
      userId,
      ...candidateRows.map(row => String(row.user_id))
    ]));
    const userPlaceholders = userIds.map(() => '?').join(', ');
    const ratingRows = await queryAsync(
      db,
      `SELECT \`user\`, \`book\`, AVG(\`rating\`) AS \`rating\`
       FROM \`ratings\`
       WHERE \`user\` IN (${userPlaceholders})
       GROUP BY \`user\`, \`book\``,
      userIds
    );
    const bookIds = Array.from(new Set(ratingRows.map(row => String(row.book))));
    let bookStatsRows = [];
    if (bookIds.length > 0) {
      const bookPlaceholders = bookIds.map(() => '?').join(', ');
      bookStatsRows = await queryAsync(
        db,
        `SELECT per_user_ratings.\`book\`,
                AVG(per_user_ratings.\`rating\`) AS \`average\`,
                COUNT(*) AS \`raters\`
         FROM (
           SELECT \`book\`, \`user\`, AVG(\`rating\`) AS \`rating\`
           FROM \`ratings\`
           WHERE \`book\` IN (${bookPlaceholders})
           GROUP BY \`book\`, \`user\`
         ) AS per_user_ratings
         GROUP BY per_user_ratings.\`book\``,
        bookIds
      );
    }
    const activeUserRows = await queryAsync(
      db,
      'SELECT COUNT(DISTINCT `user`) AS `active_user_count` FROM `ratings`',
      []
    );
    const activeUserCount = Number(activeUserRows[0].active_user_count);
    const calculation = calculateNeighbours(
      ratingRows,
      userId,
      candidateRows,
      bookStatsRows,
      activeUserCount
    );
    const computedAt = new Date();

    await queryAsync(db, 'DELETE FROM `neighbours` WHERE `user_id` = ?', [userId]);

    if (calculation.neighbours.length > 0) {
      const values = [];
      const placeholders = calculation.neighbours.map(() => '(?, ?, ?, ?)').join(', ');
      for (const neighbour of calculation.neighbours) {
        values.push(userId, neighbour.neighbourId, computedAt, neighbour.similarityRate);
      }
      await queryAsync(
        db,
        `INSERT INTO \`neighbours\` (\`user_id\`, \`neighbour_id\`, \`computed_at\`, \`similarity_rate\`)
         VALUES ${placeholders}`,
        values
      );
    }

    await transactionAction(db, 'commit');
    transactionStarted = false;

    return {
      userId,
      computedAt,
      harshnessIndex: calculation.harshnessIndex,
      neighbours: calculation.neighbours
    };
  } catch (error) {
    if (transactionStarted) {
      try {
        await transactionAction(db, 'rollback');
      } catch (rollbackError) {
        console.error('Failed to roll back neighbour recomputation:', rollbackError);
      }
    }
    throw error;
  } finally {
    db.end(error => {
      if (error) {
        console.error('Failed to close neighbour database connection:', error);
      }
    });
  }
}

module.exports = { calculateNeighbours, recomputeNeighbours };
