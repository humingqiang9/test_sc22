from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uvicorn
import json

app = FastAPI()

# Define a request model
class PostRequest(BaseModel):
    name: str
    email: str
    message: Optional[str] = None

@app.post("/data")
async def create_item(request: PostRequest):
    """
    POST endpoint that accepts JSON data and returns a confirmation
    """
    # Process the received data
    response_data = {
        "message": "Data received successfully",
        "received_data": request.dict(),
        "status": "success"
    }
    
    return response_data

@app.get("/")
def read_root():
    return {"message": "FastAPI POST endpoint is running!"}

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)