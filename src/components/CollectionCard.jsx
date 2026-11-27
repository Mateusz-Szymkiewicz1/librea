import { NavLink } from 'react-router-dom';
function CollectionCard(props) {
  let collection = props.collection
  const books = Array.isArray(collection.books) ? collection.books : []
  let light = props.light || false
  let bg;
  light ? bg = "bg-neutral-600 hover:bg-neutral-500" : bg = "bg-neutral-700 hover:bg-neutral-600"
  const displayName = collection.name.length > 12 ? collection.name.slice(0,12)+"..." : collection.name
  return (
      <NavLink to={"/collection/"+collection.id} key={collection.id}><div className={bg+' p-5 shadow-lg'}>
                  <div className='grid grid-cols-2'>
                  {[0, 1, 2, 3].map(index =>
                    <img
                      key={index}
                      className="h-20 w-20 object-cover border border-neutral-500"
                      src={books[index] ? `/uploads/${books[index].okladka}` : "/default.jpg"}
                      onError={(e) => e.target.src = "/default.jpg"}
                    ></img>
                  )}
                  </div>
                  <p className="text-white mt-3 text-xl">{displayName}</p>
                  <p className="text-slate-200 mt-1 text-lg">by: {collection.user}</p>
                </div></NavLink>
  )
}

export default CollectionCard
