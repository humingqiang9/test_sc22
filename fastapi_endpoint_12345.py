from fastapi import FastAPI
import uvicorn
import random
import string

app = FastAPI()

@app.post("/data")
async def receive_post_data(data: dict):
    """
    A POST endpoint that accepts JSON data
    """
    # Process the received data
    response_data = {
        "received_data": data,
        "status": "success",
        "message": "POST request received successfully"
    }
    
    return response_data

@app.post("/submit")
async def submit_form(name: str, email: str):
    """
    A POST endpoint that accepts form data
    """
    return {
        "name": name,
        "email": email,
        "status": "received"
    }

if __name__ == "__main__":
    # Generate a random port number
    port = random.randint(8000, 9999)
    uvicorn.run(app, host="0.0.0.0", port=port)