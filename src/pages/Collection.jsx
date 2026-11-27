import { useEffect, useState } from "react"
import { NavLink, useNavigate } from "react-router-dom"
import NoMatch from "./NoMatch"
import { useDecision } from "../components/useDecision"
import Multiselect from "multiselect-react-dropdown"

function Collection(props) {
  const navigator = useNavigate()
  let id = window.location.href.split('/').at(-1)
  const [collection, setCollection] = useState()
  const [filtered, setFiltered] = useState([])
  const [user, setUser] = useState()
  const [editName, setEditName] = useState("")
  const [editDesc, setEditDesc] = useState("")
  const [editPrivate, setEditPrivate] = useState(false)
  const [search, setSearch] = useState("")
  const [autofill, setAutofill] = useState([])
  const [loading, setLoading] = useState(true)
  const [tags,setTags] = useState([])
  const [selectedTags,setSelectedTags] = useState([])
  const [sort, setSort] = useState("default")
  const [bookCount, setBookCount] = useState(50)
  useEffect(() => {
    fetch("http://localhost:3000/tags").then(res => res.json()).then(res => {
      res.tags = JSON.parse(res.tags)
      setTags(res.tags)
    })
  }, [])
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
          },
          body: JSON.stringify({
            collection: id
          })
        }).then(res2 => res2.json()).then(async res2 => {
          if(!res2.text){
            setUser(res2[0])
            console.log(res2[0])
          }
        })
      }
    })
    fetch("http://localhost:3000/collection/"+id).then(res => res.json()).then(async res => {
      if(!res.text){
        res[0].books = JSON.parse(res[0].books)
        for (let [index,book] of res[0].books.entries()) {
          const bookRes = await fetch("http://localhost:3000/book/"+book.id)
          const bookData = await bookRes.json();
          bookData[0].tagi = JSON.parse(bookData[0].tagi)
          res[0].books[index] = bookData[0];
        }
        document.title = `${res[0].name} | Librea`
        setCollection(res[0])
        setEditDesc(res[0].description)
        setEditName(res[0].name)
        setEditPrivate(res[0].private == "1" ? true : false)
      }
      setLoading(false)
    })
  }, [])
  const like = (e) => {
    let link = ""
    if(e.target.classList.contains("fa-regular")){
      e.target.classList.remove("fa-regular")
      e.target.classList.add("fa-solid")
      link = "collection_like"
      let likes = parseInt(e.target.parentElement.querySelector("span").innerHTML)
      e.target.parentElement.querySelector("span").innerHTML = likes+1
    }else{
      e.target.classList.remove("fa-solid")
      e.target.classList.add("fa-regular")
      link = "collection_unlike"
      let likes = parseInt(e.target.parentElement.querySelector("span").innerHTML)
      e.target.parentElement.querySelector("span").innerHTML = likes-1
    }
    fetch("http://localhost:3000/"+link, {
      credentials: 'include',
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        collection: id
      }),
    })
  }
  useEffect(() => {
    if(!collection) return
    setFiltered([...collection.books])
  }, [collection])
  useEffect(() => {
    if(!collection) return
    let new_tab = [...collection.books];
    if(sort == "title"){
      new_tab.sort((a, b) => a.tytul.localeCompare(b.tytul))
    }else if(sort == "author"){
      new_tab.sort((a, b) => a.autor.split(" ").slice(-1)[0].localeCompare(b.autor.split(" ").slice(-1)[0]))
    }else if(sort == "rating"){
      new_tab.sort((a, b) => {
        const ratingA = a.ilosc_ocen === 0 ? 0 : a.suma_ocen / a.ilosc_ocen;
        const ratingB = b.ilosc_ocen === 0 ? 0 : b.suma_ocen / b.ilosc_ocen;
        return ratingB - ratingA;
      })
    }else{
      new_tab = [...collection.books]
    }
    if(selectedTags.length > 0){
      selectedTags.forEach(tag => {
        new_tab = new_tab.filter(x => x.tagi.includes(tag))
      })
    }
    setFiltered([...new_tab])
  }, [selectedTags, sort])
  const deleteBook = async (ev) => {
    ev.preventDefault()
    ev.stopPropagation();
    ev.nativeEvent.stopImmediatePropagation()
    if(collection.name.toLowerCase() !== "read" && collection.books.length < 2){
      props.setToast({type: "error", text: "You can't have an empty collection!"})
      return;
    }
    if (document.querySelector(".decision")) document.querySelector('.decision').remove()
      const response = await useDecision().then(function () {
          document.querySelector(".decision").remove()
          return
      }, function () {
          document.querySelector(".decision").remove()
          return "stop"
      });
      if(response) return
    let new_books = collection.books.filter(x => x.id != ev.target.dataset.book)
    let new_books_id = []
    new_books.forEach(el => {
      new_books_id.push({id: el.id})
    })
    fetch("http://localhost:3000/collection_delete_book", {
      credentials: 'include',
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        books: new_books_id,
        collection: collection.id
      }),
    }).then(res => {
      collection.books = new_books
      props.setToast({type: "msg", text: "Deleted a book!"})
      setCollection(structuredClone(collection))
    })
  }
  const editInfo = async () => {
    if(editName.length < 1){
      props.setToast({type: "error", text: "New collection's name is required!"})
      return;
    }
    if(editName.trim().toLowerCase() === "read" && collection.name.toLowerCase() !== "read"){
      props.setToast({type: "error", text: "The Read collection name is reserved!"})
      return;
    }
    if (document.querySelector(".decision")) document.querySelector('.decision').remove()
      const response = await useDecision().then(function () {
          document.querySelector(".decision").remove()
          return
      }, function () {
          document.querySelector(".decision").remove()
          return "stop"
      });
      if(response) return
      fetch("http://localhost:3000/collection_edit_info", {
        credentials: 'include',
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          name: editName,
          desc: editDesc,
          private: editPrivate ? "1" : "0",
          collection: id
        })
      }).then(res => {
        collection.name = editName;
        collection.description = editDesc;
        setCollection(structuredClone(collection))
        props.setToast({type: "msg", text: "Edited collection's info!"})
        closeEdit()
      })
  }
  const closeEdit = () => {
    document.querySelector('.edit').classList.add("hidden")
  }
  const showEdit = () => {
    document.querySelector('.edit').classList.remove("hidden")
  }
  const closeAdd = () => {
    document.querySelector('.add').classList.add("hidden")
  }
  const showAdd = () => {
    document.querySelector('.add').classList.remove("hidden")
  }
  useEffect(() => {
    if(search.length < 2){
      setAutofill([...[]])
      return
    }
    fetch("http://localhost:3000/search_autocomplete/"+search).then(res => res.json()).then(res => {
      if(res.text){
        setAutofill([])
      }else{
        setAutofill([...res])
      }
    })
  }, [search])
  useEffect(() => {
    document.addEventListener("click", function(e){
      setAutofill([])
    })
  }, [])
  const addBook = async (book) => {
    try {
      const response = await fetch("http://localhost:3000/collection_add_book", {
        credentials: 'include',
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          collection: collection.id,
          book: book.id
        }),
      })
      const result = await response.json()
      if (!response.ok) {
        throw new Error(result.error || "Failed to add book to collection.")
      }
      if (result.added) {
        setCollection(previous => ({
          ...previous,
          books: [...previous.books, book]
        }))
        props.setToast({type:"msg", text: "Added a book to the list!"})
      } else {
        props.setToast({type:"error", text: "This book is already on the list!"})
      }
    } catch (error) {
      console.error("Failed to add book to collection:", error)
      props.setToast({type:"error", text: error.message})
    }
  }
  var throttleTimer;
  const throttle = (callback, time) => {
    if (throttleTimer) return;
    throttleTimer = true;
    setTimeout(() => {
      callback();
      throttleTimer = false;
    }, time);
  };
  const handleInfiniteScroll = () => {
    throttle(() => {
      const endOfPage = window.innerHeight + window.pageYOffset >= document.body.offsetHeight;
      if (endOfPage) {
        setBookCount(prevCount => prevCount + 50)
      }
    }, 1000);
  };
  useEffect(() => {
    document.addEventListener('scroll', handleInfiniteScroll)
  }, [])
  const deleteCollection = async () => {
    if (document.querySelector(".decision")) document.querySelector('.decision').remove()
      const response = await useDecision().then(function () {
          document.querySelector(".decision").remove()
          return
      }, function () {
          document.querySelector(".decision").remove()
          return "stop"
      });
      if(response) return
      fetch("http://localhost:3000/collection_delete", {
        credentials: 'include',
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          id: collection.id
        })
      }).then(() => {
        props.setToast({type: "msg", text: "Deleted a collection!", stay: true})
        navigator('/')
      })
  }
  return (
    <>
      {collection && (collection.private == "0" || (user && user.login == collection.user)) &&
      <>
        <div className="px-5 mt-10">
          <h1 className="text-slate-200 text-3xl flex justify-between"><span>{collection.name}
              {user && user.login == collection.user &&
              <>
              <i className="fa fa-pencil ml-2 text-amber-500 cursor-pointer text-2xl" onClick={showEdit}></i>
              {collection.name.toLowerCase() !== "read" &&
                <i className="fa fa-trash ml-2 text-red-600 cursor-pointer text-2xl" onClick={deleteCollection}></i>
              }
              </>
            }
            </span><div>
            <span className="text-slate-200 text-2xl">{collection.likes}</span>
            {!user &&
              <NavLink to={"/login"}><i className="fa-regular ml-3 fa-heart text-2xl cursor-pointer"></i></NavLink>
            }
            {user && user.collections_likes.find(x => x.collection == id) &&
              <i className="fa-solid ml-3 fa-heart text-2xl cursor-pointer" onClick={like}></i>
            }
            {user && !user.collections_likes.find(x => x.collection == id) &&
              <i className="fa-regular ml-3 fa-heart text-2xl cursor-pointer" onClick={like}></i>
            }
          </div></h1>
          <NavLink to={"/profile/"+collection.user}><h2 className="text-neutral-400 text-2xl float-left">by: <span className="text-blue-500">{collection.user}</span></h2></NavLink>
          <p className="text-neutral-400 text-xl mt-10">{collection.description}</p>
          <div className="my-6 flex flex-col clear-both">
          {user && user.login == collection.user &&
            <button className='bg-blue-600 w-fit text-white px-10 text-lg p-3 mt-5 block hover:bg-blue-700' onClick={showAdd}><i className="fa fa-plus mr-1"></i>Add a book</button>
          }
          <div className="flex gap-3 flex-wrap mt-5">
          <select className="border text-sm rounded-lg outline-none block w-48 p-2.5 bg-neutral-600 border-gray-600 placeholder-gray-400 text-white" onChange={(e) => setSort(e.target.value)}>
            <option defaultValue="id">Sort by: Default</option>
            <option value="title">Sort by: Title</option>
            <option value="author">Sort by: Author</option>
            <option value="rating">Sort by: Rating</option>
            </select>     
              <Multiselect
                isObject={false}
                options={tags}
                onSelect={(e) => setSelectedTags([...e])}
                onRemove={(e) => setSelectedTags([...e])}
                placeholder="Tags"
                emptyRecordMsg="No tags found"
                style={{
                  multiselectContainer: {
                    background: "#525252",
                    borderRadius: "10px",
                    border: "1px solid #505050",
                    padding: "3px",
                    color: "#fff",
                    paddingTop: "0"
                  },
                  searchBox: {
                    border: 'none'
                  }
                }}
              />
            </div>
          {filtered.slice(0, bookCount).map((el,i) => {
            return (
              <NavLink to={"/book/"+el.id} key={el.id} className="bg-neutral-700 text-white p-3 mt-4 hover:bg-neutral-600 shadow-lg">
                <img src={"/uploads/"+el.okladka} onError={(e) => e.target.src = "../../public/default.jpg"} className="h-64 sm:float-left mr-3 mb-2"></img>
                <div>
                <h2 className="text-2xl break-keep">{el.tytul}
                  {user && user.login == collection.user &&
                    <i onClick={deleteBook} data-book={el.id} className="fa fa-trash ml-2 text-red-500 sm:float-right"></i>
                  }
                </h2>
                <p className="text-neutral-300 text-lg">{el.autor}</p>
                <p className="text-neutral-300 text-lg">{el.rok}</p>
                <div className="flex my-2">
                  <svg className="w-6 h-6 text-yellow-300" aria-hidden="true" xmlns="http://www.w3.org/2000/svg" fill="currentColor" viewBox="0 0 22 20">
                        <path d="M20.924 7.625a1.523 1.523 0 0 0-1.238-1.044l-5.051-.734-2.259-4.577a1.534 1.534 0 0 0-2.752 0L7.365 5.847l-5.051.734A1.535 1.535 0 0 0 1.463 9.2l3.656 3.563-.863 5.031a1.532 1.532 0 0 0 2.226 1.616L11 17.033l4.518 2.375a1.534 1.534 0 0 0 2.226-1.617l-.863-5.03L20.537 9.2a1.523 1.523 0 0 0 .387-1.575Z"/>
                    </svg>
                    {el.ilosc_ocen > 0 &&
                      <span className="ms-2 text-md font-bold text-gray-900 dark:text-white">{ (el.suma_ocen/el.ilosc_ocen).toFixed(1) } ({el.ilosc_ocen})</span>
                    }
                    {el.ilosc_ocen == 0 &&
                      <span className="ms-2 text-md font-bold text-gray-900 dark:text-white">No ratings</span>
                    }
                  </div>
                <p className="text-neutral-200 text-lg mt-3 pr-5">{el.opis.slice(0,200)+"..."}</p>
                </div>
              </NavLink>
            )
          })}
          {collection.books.length === 0 &&
            <p className="text-neutral-300 text-lg mt-4">No books in this collection yet.</p>
          }
          </div>
        </div>
        <div className="edit z-50 hidden fixed top-0 bottom-0 right-0 left-0 bg-neutral-800 flex justify-center items-center" style={{background: "rgba(50,50,50,0.9)"}}>
        <div className="bg-neutral-700 p-5 pb-8 text-white">
          <div className="flex justify-between">
            <h1 className="text-xl font-semibold">Edit info</h1>
            <i className="fa fa-close mr-1 text-xl cursor-pointer" onClick={closeEdit}></i>
          </div>
          <input type="text" value={editName} onChange={(e) => setEditName(e.target.value)} readOnly={collection.name.toLowerCase() === "read"} className="mt-4 outline-none text-lg border text-sm rounded-lg block sm:w-96 w-64 p-2.5 bg-neutral-600 border-neutral-500 placeholder-gray-400 text-white" placeholder="Name" maxLength={200}/>
        <input type="text" value={editDesc}  onChange={(e) => setEditDesc(e.target.value)} className="mt-4 outline-none text-lg border text-sm rounded-lg block w-full p-2.5 bg-neutral-600 border-neutral-500 placeholder-gray-400 text-white" placeholder="Description" maxLength={1000}/>
         <div className="flex items-center my-4">
            <input checked={editPrivate} onChange={() => setEditPrivate(prev => !prev)} id="default-checkbox" type="checkbox" value="" className="w-4 h-4 text-blue-600 bg-gray-100 border-gray-300 rounded-sm dark:bg-gray-700 dark:border-gray-600"></input>
            <label className="ms-2 text-sm font-medium text-gray-900 dark:text-gray-300">Private collection</label>
        </div> 
        <button className='bg-blue-600 text-white px-8 text-lg p-3 mt-5 block hover:bg-blue-700' onClick={editInfo}><i className="fa fa-pencil mr-2"></i>Edit</button>
        </div>
      </div>
      <div className="add z-50 fixed hidden top-0 bottom-0 right-0 left-0 bg-neutral-800 flex justify-center items-center" style={{background: "rgba(50,50,50,0.9)"}}>
        <div className="bg-neutral-700 p-5 pb-8 text-white">
          <div className="flex justify-between">
            <h1 className="shadow text-xl font-semibold">Add a book</h1>
            <i className="fa fa-close mr-1 text-xl cursor-pointer" onClick={closeAdd}></i>
          </div>
          <div className="h-11 w-72 relative">
            <input type="text" onChange={(e) => setSearch(e.target.value)} placeholder="Search..." className="w-full outline-none h-11 mt-3 bg-neutral-800 text-slate-200 px-3 add_search" />
            <div className="absolute top-12 right-0 left-0 flex flex-col">
              {autofill.map(el => {
                return (
                  <span key={el.id} onClick={(e) => {
                    closeAdd();
                    if(!collection.books.find(x => x.id == el.id)){
                      addBook(el)
                    }else{
                      props.setToast({type:"error", text: "This book is already on the list!"})
                    }
                    document.querySelector(".add_search").value = ""
                  }} className="cursor-pointer block add_suggestion bg-neutral-600 p-3 border-b border-neutral-800 hover:bg-neutral-700" data-book={el.id}><img src={"/uploads/"+el.okladka} onError={(e) => e.target.src = "../../public/default.jpg"} className="h-10 float-left mr-2 mt-1"></img><span>{el.tytul}</span><br/><span className="text-neutral-300">{el.autor} - {el.rok}</span></span>
                )
              })}
            </div>
          </div>
        </div>
      </div>
      </>
      }
      {!collection && !loading &&
        <NoMatch></NoMatch>
      }
      {!collection && loading &&
        <div role="status" className="fixed top-0 left-0 right-0 bottom-0 flex justify-center items-center bg-neutral-800 z-50">
        <svg aria-hidden="true" className="inline w-16 h-16 text-gray-200 animate-spin dark:text-gray-600 fill-blue-600" viewBox="0 0 100 101" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M100 50.5908C100 78.2051 77.6142 100.591 50 100.591C22.3858 100.591 0 78.2051 0 50.5908C0 22.9766 22.3858 0.59082 50 0.59082C77.6142 0.59082 100 22.9766 100 50.5908ZM9.08144 50.5908C9.08144 73.1895 27.4013 91.5094 50 91.5094C72.5987 91.5094 90.9186 73.1895 90.9186 50.5908C90.9186 27.9921 72.5987 9.67226 50 9.67226C27.4013 9.67226 9.08144 27.9921 9.08144 50.5908Z" fill="currentColor"/>
            <path d="M93.9676 39.0409C96.393 38.4038 97.8624 35.9116 97.0079 33.5539C95.2932 28.8227 92.871 24.3692 89.8167 20.348C85.8452 15.1192 80.8826 10.7238 75.2124 7.41289C69.5422 4.10194 63.2754 1.94025 56.7698 1.05124C51.7666 0.367541 46.6976 0.446843 41.7345 1.27873C39.2613 1.69328 37.813 4.19778 38.4501 6.62326C39.0873 9.04874 41.5694 10.4717 44.0505 10.1071C47.8511 9.54855 51.7191 9.52689 55.5402 10.0491C60.8642 10.7766 65.9928 12.5457 70.6331 15.2552C75.2735 17.9648 79.3347 21.5619 82.5849 25.841C84.9175 28.9121 86.7997 32.2913 88.1811 35.8758C89.083 38.2158 91.5421 39.6781 93.9676 39.0409Z" fill="currentFill"/>
        </svg>
        </div>
      }
      {collection && collection.private == "1" && (!user || user.login != collection.user) &&
          <div className="h-screen w-full flex flex-col justify-center items-center">
            <img src="/404.svg" className="h-96 -mt-16"></img>
            <span className="text-white text-center text-4xl mt-10">Sorry, this collection is private!</span>
          </div>
      }
    </>
  )
}

export default Collection
