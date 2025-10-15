🧠 Pan-Science RAG Pipeline

A Retrieval-Augmented Generation (RAG) application that allows users to upload documents, create embeddings, and query them using Large Language Models — all through a simple web interface.

🚀 Features

📁 Upload and process PDF or text documents

🔍 Retrieve context-relevant information using vector embeddings

🤖 Query the knowledge base through an integrated LLM

🧩 Built with FastAPI, Python, and a minimal HTML frontend

🐳 Containerized with Docker for easy setup and deployment

🛠️ Tech Stack

Backend: FastAPI

Frontend: HTML + JavaScript

Vector Store: FAISS

Embedding Model: Sentence Transformers / HuggingFace

LLM API: GROQ API (configurable in .env)

Deployment: Docker / Render / Railway

⚙️ Setup Instructions
1. Clone the Repository
git clone https://github.com/<your-username>/pan-science-rag-pipeline.git
cd pan-science-rag-pipeline

2. Create a .env File

Create a file named .env in the root directory with:

GROQ_API_KEY=your_api_key_here

3. Build and Run with Docker
docker-compose up --build


Once the server starts, you’ll see:

Uvicorn running on http://0.0.0.0:8000


Visit 👉 http://localhost:8000
 in your browser.
You’ll see the frontend interface to upload files and query your data.

🧩 Folder Structure
pan-science-rag-pipeline/
│
├── app/
│   ├── main.py          # FastAPI entry point
│   ├── api/             # API routes
│   ├── core/            # Core logic (RAG, embeddings)
│   └── ...
│
├── frontend/
│   └── index.html       # Simple UI for interaction
│
├── Dockerfile           # Container setup
├── docker-compose.yml   # Compose configuration
├── requirements.txt     # Dependencies
└── .env                 # Environment variables

🧪 Example Usage

Open the web interface at http://localhost:8000

Upload one or more documents

Ask a question based on the uploaded content

The app retrieves relevant text chunks and generates a response using the LLM


👤 Author

Ayushi Singh