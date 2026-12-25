from datetime import datetime,timedelta,timezone
from fastapi import Depends, FastAPI,HTTPException
from fastapi.security import  OAuth2PasswordBearer
from jose import JWTError,jwt

secret_key ="mykey"
algorithm = "HS256"
token_expiry=30

oath_schema = OAuth2PasswordBearer(tokenUrl="login")

#create token

def createToekn(data:dict):
    to_encode = data.copy()
    
    expire = datetime.now(timezone.utc)+timedelta(minutes=token_expiry)
    
    to_encode.update({"exp":expire})
    return jwt.encode(to_encode,secret_key,algorithm=algorithm)

def verifyToken(token:str = Depends(oath_schema)):
    
    try:
        payload=jwt.decode(token,secret_key,algorithms=algorithm)
        return payload
    except JWTError as error:
        raise HTTPException(status_code=401,detail=JWTError)
    
    
        