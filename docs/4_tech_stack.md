# Technology Stack

ORION-FACTORY uses a modern, lightweight, and local-friendly technology stack:

- **Simulation Engine**: `mujoco` (Google DeepMind)
- **Agent Orchestration**: `langgraph` & `langgraph-checkpoint-sqlite` (Stateful SQLite checkpointer)
- **Time-Series Forecasting**: `nixtla` TimeGPT API with a fallback to `scipy` / statistical 3-sigma rules
- **Causal Reasoning (LLM)**: Local Ollama with `llama3.2`
- **Statistical Testing**: `scipy` for T-tests
- **Backend API**: `fastapi` and `uvicorn` with WebSockets for real-time updates
- **Frontend Dashboard**: React with Plotly for real-time telemetry and state visualization
