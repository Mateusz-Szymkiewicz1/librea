const express = require('express');
const { connection, queryAsync, requireAuthentication } = require('./shared.cjs');
const { recomputeNeighbours } = require('../neighbourService.cjs');

const router = express.Router();
const MIN_NEIGHBOUR_RATING = 8;
const MIN_POPULAR_RATERS = 2;
const MIN_POPULAR_RATING = 7;
const RECOMMENDATION_LIMIT = 10;

router.get('/neighbours', async (req, res) => {
  if (!requireAuthentication(req, res, { message: 'Please sign in to view your neighbours.' })) {
    return;
  }

  try {
    const rows = await queryAsync(
      connection,
      `SELECT neighbour_id, similarity_rate, computed_at
       FROM neighbours
       WHERE user_id = ?
       ORDER BY similarity_rate DESC, computed_at DESC, neighbour_id ASC`,
      [req.session.user]
    );
    return res.json(rows.map(row => ({
      neighbour_id: row.neighbour_id,
      similarity_rate: Number(row.similarity_rate),
      computed_at: row.computed_at
    })));
  } catch (error) {
    console.error('Failed to fetch neighbours:', error);
    return res.status(500).json({ error: 'Failed to fetch neighbours.' });
  }
});

router.get('/recommendations', async (req, res) => {
  try {
    if (req.session.user) {
      const neighbourBooks = await queryAsync(
        connection,
        `SELECT books.*,
                rating_stats.ilosc_ocen,
                rating_stats.suma_ocen,
                recommendations.average_neighbour_rating,
                recommendations.neighbour_count
         FROM (
           SELECT neighbour_ratings.book,
                  SUM(n.similarity_rate * neighbour_ratings.rating)
                    / SUM(n.similarity_rate) AS average_neighbour_rating,
                  COUNT(*) AS neighbour_count
           FROM neighbours AS n
           JOIN (
             SELECT \`user\`, \`book\`, AVG(\`rating\`) AS \`rating\`
             FROM ratings
             GROUP BY \`user\`, \`book\`
           ) AS neighbour_ratings
             ON neighbour_ratings.\`user\` = n.neighbour_id
           WHERE n.user_id = ?
             AND neighbour_ratings.rating >= ?
             AND NOT EXISTS (
               SELECT 1 FROM ratings AS own_ratings
               WHERE own_ratings.\`user\` = n.user_id
                 AND own_ratings.\`book\` = neighbour_ratings.book
             )
           GROUP BY neighbour_ratings.book
         ) AS recommendations
         JOIN books ON books.id = recommendations.book
         LEFT JOIN (
           SELECT user_ratings.book,
                  COUNT(*) AS ilosc_ocen,
                  SUM(user_ratings.rating) AS suma_ocen
           FROM (
             SELECT \`book\`, \`user\`, AVG(\`rating\`) AS \`rating\`
             FROM ratings
             GROUP BY \`book\`, \`user\`
           ) AS user_ratings
           GROUP BY user_ratings.book
         ) AS rating_stats ON rating_stats.book = books.id
         ORDER BY recommendations.average_neighbour_rating DESC,
                  recommendations.neighbour_count DESC,
                  rating_stats.ilosc_ocen DESC
         LIMIT ?`,
        [req.session.user, MIN_NEIGHBOUR_RATING, RECOMMENDATION_LIMIT]
      );

      if (neighbourBooks.length > 0) {
        return res.json({ source: 'neighbours', books: neighbourBooks });
      }
    }

    const popularBooks = await queryAsync(
      connection,
      `SELECT books.*,
              rating_stats.ilosc_ocen,
              rating_stats.suma_ocen,
              rating_stats.average_rating
       FROM books
       JOIN (
         SELECT user_ratings.book,
                COUNT(*) AS ilosc_ocen,
                SUM(user_ratings.rating) AS suma_ocen,
                AVG(user_ratings.rating) AS average_rating
         FROM (
           SELECT \`book\`, \`user\`, AVG(\`rating\`) AS \`rating\`
           FROM ratings
           GROUP BY \`book\`, \`user\`
         ) AS user_ratings
         GROUP BY user_ratings.book
         HAVING COUNT(*) >= ? AND AVG(user_ratings.rating) >= ?
       ) AS rating_stats ON rating_stats.book = books.id
       WHERE (? IS NULL OR NOT EXISTS (
         SELECT 1 FROM ratings AS own_ratings
         WHERE own_ratings.\`user\` = ? AND own_ratings.\`book\` = books.id
       ))
       ORDER BY rating_stats.ilosc_ocen DESC,
                rating_stats.average_rating DESC
       LIMIT ?`,
      [
        MIN_POPULAR_RATERS,
        MIN_POPULAR_RATING,
        req.session.user || null,
        req.session.user || null,
        RECOMMENDATION_LIMIT
      ]
    );

    return res.json({ source: 'popular', books: popularBooks });
  } catch (error) {
    console.error('Failed to fetch book recommendations:', error);
    return res.status(500).json({ error: 'Failed to fetch book recommendations.' });
  }
});

router.post('/neighbours/recompute', async (req, res) => {
  if (!requireAuthentication(req, res, { message: 'Please sign in to recompute your neighbours.' })) {
    return;
  }

  try {
    const result = await recomputeNeighbours(req.session.user);
    return res.json(result);
  } catch (error) {
    console.error('Failed to recompute neighbours:', error);
    return res.status(500).json({ error: 'Failed to recompute neighbours.' });
  }
});

module.exports = router;
