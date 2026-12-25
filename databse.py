from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker,declarative_base

# DATABASE_URL= "postgresql://postgres:admin@localhost:5432/blogdb"
DATABASE_URL= "postgresql://blogdb_zxbe_user:JSydXkAPpyYt7d2pyR3AvODp8KmiX7Jj@dpg-dcn5mhd9fdbs73cufdng-a/blogdb_zxbe"

engine=create_engine(DATABASE_URL)

sessionLocal =  sessionmaker(bind=engine)

Base =declarative_base()