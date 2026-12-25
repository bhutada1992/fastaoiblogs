from sqlalchemy import Column,Integer,String,Text
from databse import Base

class blog(Base):
    __tablename__ = "blogs"
    
    id=Column(Integer,primary_key=True,index=True)
    title = Column(String)
    content = Column(Text)
    
    
class user(Base):
    __tablename__="users"
    
    id=Column(Integer,primary_key=True,index=True,autoincrement=True)
    username=Column(String,unique=True,index=True,nullable=False)
    password = Column(String,nullable=False)