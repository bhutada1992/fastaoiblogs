from fastapi import FastAPI,Depends,HTTPException,status,Query
from fastapi.security import OAuth2PasswordRequestForm
from sqlalchemy.orm import Session
from databse import engine,sessionLocal
import models,schemas
from auth import createToekn,verifyToken
from sqlalchemy import String, cast, or_
models.Base.metadata.create_all(bind=engine)

app =FastAPI()

def get_db():
    db =  sessionLocal()
    try:
        yield db
    finally:
        db.close()

@app.get("/")
def home():
    return {
        "message":"Blog started"
    }
    
    
#protected
@app.post("/blogs",response_model=schemas.blogresposne)
def create_blog(blog:schemas.blogcreat,db:Session=Depends(get_db),user=Depends(verifyToken)):
    for i in range(1,10):
        new_blog =  models.blog(
        title=blog.title,
        content=blog.content
        )
        db.add(new_blog)
    db.commit()
    db.refresh(new_blog)
    return new_blog


#read blog

# @app.get("/blogs",response_model=list[schemas.blogresposne])
# def getblog(db:Session=Depends(get_db),user=Depends(verifyToken)):
#     return db.query(models.blog).all()
    
    
    
@app.get("/blogs/{id}",response_model=schemas.blogresposne)
def getblogbyid(id:int,db:Session=Depends(get_db)):

    blog= db.query(models.blog).filter(models.blog.id==id).first()
    if not blog:
        raise HTTPException(status_code=404,detail="Not found")
    return blog

    
#update

@app.put("/blogs/{id}",response_model=schemas.blogresposne)
def update(id:int,blog:schemas.blogcreat,db:Session=Depends(get_db),user=Depends(verifyToken)):
    existing= db.query(models.blog).filter(models.blog.id==id).first()
    
    if not existing:
        raise HTTPException(status_code=404,detail="Not found")
    
    existing.title=blog.title
    existing.content=blog.content
    db.commit()
    db.refresh(existing)
    return existing
    
    
@app.delete("/blogs/{id}",response_model=schemas.blogresposne)
def delete(id:int,db:Session=Depends(get_db)):
    blog = db.query(models.blog).filter(models.blog.id == id).first()
    
    if not blog:
                raise HTTPException(status_code=404,detail="Not found")

    db.delete(blog)
    db.commit()
    return blog
    
#login api

@app.post("/login")
def login(form_data:OAuth2PasswordRequestForm=Depends(),db:Session=Depends(get_db)):
    
    user= db.query(models.user).filter(models.user.username ==form_data.username).first()
    if not user or user.password!=form_data.password:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid Username or password"
        )
    
    access_token = createToekn({"sub":user.username})
    
    return {
        "access_token":access_token,
        "tokentype":"bearer"
    }
    
    
#pagination

@app.get("/blogs")
def get_blogs(page:int=1,limit:int=5,search:str=Query(""),db:Session =Depends(get_db)):
    query = db.query(models.blog)
    
    if search:
        query = query.filter(models.blog.title.ilike(f"%{search}%"))
        
    total =query.count()
        
    start = (page-1)*limit
    blogs=query.offset(start).limit(limit).all()
        
    return{
            "page":page,
            "limit":limit,
            "total":total,
            "data":blogs
            
        }
    

@app.get("/search")
def search(search:str=Query(""),db:Session =Depends(get_db)):
    # query = db.query(models.blog).filter(models.blog.title.ilike(f"%{search}%")).all() #to search for sigle col
    
    # for all col
    
    conditions = [
        cast(column, String).ilike(f"%{search}%")
        for column in models.blog.__table__.columns
    ]
    
    query = db.query(models.blog).filter(or_(*conditions)).all()
    
    if  not query :

            raise HTTPException(status_code=404,detail="Not found")
         
    return{
           "data":query       
        }
    

        
    