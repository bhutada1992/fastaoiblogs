from pydantic import BaseModel

#input

class blogcreat(BaseModel):
    title:str
    content:str
    
    
# Output

class blogresposne(BaseModel):
    id:int
    title:str
    content:str
    
class Congif:
    from_attrbute=True
    