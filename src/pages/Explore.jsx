import { useState, useEffect } from "react"
import { NavLink } from "react-router-dom"
import BookCard from "../components/BookCard"
import "keen-slider/keen-slider.min.css";
import { useKeenSlider } from "keen-slider/react"

function Explore() {
  document.title = `Explore | Librea`
  const [user, setUser] = useState()
  const [loading, setLoading] = useState()
  const [popular, setPopular] = useState([])
  const [newlyAdded, setNewlyAdded] = useState([])
  const [posts, setPosts] = useState([])
  const [recommendations, setRecommendations] = useState([])
  const [recommendationSource, setRecommendationSource] = useState('popular')

  const [sliderRef, slider] = useKeenSlider({
    slides: { perView: 1, spacing: 20 },
    breakpoints: {
      "(min-width: 640px)": { slides: { perView: 2, spacing: 20 } },
      "(min-width: 1024px)": { slides: { perView: 3, spacing: 20 } },
      "(min-width: 1280px)": { slides: { perView: 4, spacing: 20 } },
    },
    loop: false,
  })

  useEffect(() => {
    fetch("http://localhost:3000/login", {
      credentials: 'include',
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      }
    }).then(res => res.json()).then(res => {
      if(!res.text){
        fetch("http://localhost:3000/user/"+res, {
          credentials: 'include',
          method: "POST",
          headers: {
            "Content-Type": "application/json",
          }
        }).then(res2 => res2.json()).then(async res2 => {
          if(!res2.text){
            setUser(res2[0])
            setLoading(false)
          }
        })
      }
    })
    fetch("http://localhost:3000/popular_books").then(res => res.json()).then(res => {
      setPopular([...res])
    })
    fetch("http://localhost:3000/recent_posts").then(res => res.json()).then(res => {
      setPosts([...res])
    })
    fetch("http://localhost:3000/new_books").then(res => res.json()).then(res => {
      setNewlyAdded([...res])
    })
    fetch("http://localhost:3000/recommendations", {
      credentials: 'include',
    }).then(async response => {
      const result = await response.json()
      if (!response.ok) {
        throw new Error(result.error || "Failed to fetch book recommendations.")
      }
      if (!Array.isArray(result.books)) {
        throw new Error("The book recommendations response was invalid.")
      }
      setRecommendations(result.books)
      setRecommendationSource(result.source)
    }).catch(error => {
      console.error("Failed to fetch book recommendations:", error)
    })
  }, [])
  return (
    <>
      {!loading &&
      <>
          <div className="mx-5 mt-10">
          <h1 className="text-3xl"><i className="fa fa-binoculars mr-3 text-blue-500"></i>Explore</h1>
          {recommendations.length > 0 &&
            <>
              <p className='text-slate-200 font-semibold text-2xl mt-16'>
                {recommendationSource === 'neighbours' ? 'Recommended' : 'Popular and well-rated'}
              </p>
              <p className='text-slate-300 text-lg mt-2'>
                {recommendationSource === 'neighbours'
                  ? "Books we thought you might enjoy"
                  : 'Well-rated, popular'}
              </p>
              <div className='flex flex-wrap gap-5 my-3 mb-20'>
                {recommendations.map(book =>
                  <BookCard book={book} key={book.id}></BookCard>
                )}
              </div>
            </>
          }
          {popular.length > 0 &&
            <>
              <p className='text-slate-200 font-semibold text-2xl mt-16'>Popular recently</p>
              <p className='text-slate-300 text-lg mt-2'>These ones have been popping off 🔥🔥🔥</p>
              <div className='flex flex-wrap gap-5 my-3 mb-20'>
                {popular.map((el,i) => 
                  <BookCard book={el} key={el.id}></BookCard>
                )}
              </div>
            </>
          }
          </div>
          <div className='bg-neutral-700 p-5 shadow-lg'>
          <p className='text-slate-200 font-semibold text-2xl'>New blog posts</p>
          <p className='text-slate-300 text-lg mt-2'>Check what's been happening lately!</p>
          {posts.length > 0 &&
            <div ref={sliderRef} className="keen-slider my-3">
                {posts.map((el, i) => (
                  <NavLink to={"/post/"+el.id} className="shadow keen-slider__slide bg-neutral-600 p-3 hover:bg-neutral-500" key={el.id}>
                    <span className='text-lg text-slate-200'>{el.date.slice(0,10)}</span>
                    <p className='text-xl mb-2'>{el.title}</p>
                    {!el.thumbnail &&
                      <img src="../../public/post_default.jpg"></img>
                    }
                    {el.thumbnail &&
                      <img src={"../../public/uploads/blog/"+el.thumbnail} onError={(e) => e.target.src = "../../public/post_default.jpg"}></img>
                    }
                  </NavLink>
                ))}
            </div>
          }
            <NavLink to="/posts" className='text-blue-500 text-lg mt-2'>See more posts</NavLink>
            </div>
              <div className="mx-5 mt-10">
                  {newlyAdded.length > 0 &&
                      <>
                        <p className='text-slate-200 fontg-semibold text-2xl mt-16'>Newly added</p>
                        <p className='text-slate-300 text-lg mt-2'>Might want to give these ones a chance</p>
                        <div className='flex flex-wrap gap-5 my-3 mb-20'>
                          {newlyAdded.map((el,i) => 
                            <BookCard book={el} key={el.id}></BookCard>
                          )}
                        </div>
                      </>
                    }
                  </div>
        </>
      }
      {loading &&
        <div role="status" className="fixed top-0 left-0 right-0 bottom-0 flex justify-center items-center bg-neutral-800 z-50">
        <svg aria-hidden="true" className="inline w-16 h-16 text-gray-200 animate-spin dark:text-gray-600 fill-blue-600" viewBox="0 0 100 101" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M100 50.5908C100 78.2051 77.6142 100.591 50 100.591C22.3858 100.591 0 78.2051 0 50.5908C0 22.9766 22.3858 0.59082 50 0.59082C77.6142 0.59082 100 22.9766 100 50.5908ZM9.08144 50.5908C9.08144 73.1895 27.4013 91.5094 50 91.5094C72.5987 91.5094 90.9186 73.1895 90.9186 50.5908C90.9186 27.9921 72.5987 9.67226 50 9.67226C27.4013 9.67226 9.08144 27.9921 9.08144 50.5908Z" fill="currentColor"/>
            <path d="M93.9676 39.0409C96.393 38.4038 97.8624 35.9116 97.0079 33.5539C95.2932 28.8227 92.871 24.3692 89.8167 20.348C85.8452 15.1192 80.8826 10.7238 75.2124 7.41289C69.5422 4.10194 63.2754 1.94025 56.7698 1.05124C51.7666 0.367541 46.6976 0.446843 41.7345 1.27873C39.2613 1.69328 37.813 4.19778 38.4501 6.62326C39.0873 9.04874 41.5694 10.4717 44.0505 10.1071C47.8511 9.54855 51.7191 9.52689 55.5402 10.0491C60.8642 10.7766 65.9928 12.5457 70.6331 15.2552C75.2735 17.9648 79.3347 21.5619 82.5849 25.841C84.9175 28.9121 86.7997 32.2913 88.1811 35.8758C89.083 38.2158 91.5421 39.6781 93.9676 39.0409Z" fill="currentFill"/>
        </svg>
        </div>
      }
      </>
  )
}

export default Explore
