from fastapi import FastAPI
from app.api import router as api_router
from fastapi.responses import FileResponse
from fastapi.staticfiles import StaticFiles
import os

app = FastAPI(
    title="RAG API",
    description="Upload documents and query them using LLMs with RAG.",
    version="1.0.0"
)

# Include API routes
app.include_router(api_router)

# Serve the frontend folder
frontend_path = os.path.join(os.path.dirname(__file__), '..', 'frontend')
app.mount("/frontend", StaticFiles(directory=frontend_path), name="frontend")

# Serve index.html at the root URL
@app.get("/")
def read_root():
    return FileResponse(os.path.join(frontend_path, "index.html"))