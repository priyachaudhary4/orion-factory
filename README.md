<div align="center">
  
# 🌌 ORION-FACTORY
> *"Where factories heal themselves before they break."*

[![Python](https://img.shields.io/badge/Python-3.10+-blue.svg)](https://www.python.org)
[![React](https://img.shields.io/badge/React-18.x-61DAFB.svg?logo=react&logoColor=white)](https://reactjs.org/)
[![MuJoCo](https://img.shields.io/badge/MuJoCo-Physics_Engine-red.svg)](https://mujoco.org/)
[![LangGraph](https://img.shields.io/badge/LangGraph-StateGraph-green.svg)](https://python.langchain.com/docs/langgraph)

**ORION-FACTORY** is a state-of-the-art **Self-Healing Manufacturing Digital Twin**. It orchestrates a sophisticated multi-agent ecosystem powered by **LangGraph**, **MuJoCo**, and **Llama 3.2** to simulate, predict, diagnose, and autonomously repair factory equipment in real-time.

[Architecture](#-architecture) • [Agents](#-the-6-agent-ecosystem) • [Quick Start](#-quick-start) • [Tech Stack](#-tech-stack)

</div>

---

## ✨ Features
* **Real-time Physics Simulation:** Powered by Google DeepMind's MuJoCo physics engine.
* **Predictive Maintenance:** Zero-shot forecasting of Remaining Useful Life (RUL) using TimeGPT.
* **Autonomous Root Cause Analysis:** Local inference using Ollama (Llama 3.2) to deduce physical faults.
* **Parallel Self-Healing Execution:** Executes concurrent mitigation tasks via LangGraph's Send API.
* **Interactive Live Dashboard:** FastAPI and React-powered dashboard visualizing factory health and agent workflows.

---

## 🤖 The 6-Agent Ecosystem

ORION-FACTORY utilizes 6 highly specialized AI agents running on a single stateful `LangGraph` StateGraph.

1. **Digital Twin Agent (Perception)**: Simulates machine physics in real-time using `mujoco` and Gymnasium.
2. **Predictive Health Agent (Prediction)**: Zero-shot forecasting of RUL and health scores using Nixtla TimeGPT.
3. **Root Cause Diagnosis Agent (Diagnosis)**: Causal inference of physical faults using a local `llama3.2` model.
4. **Self-Healing Scheduler Agent (Execution)**: Executes parallel repair tasks (e.g., Reduce RPM, Activate Coolant).
5. **Quality Assurance Agent (Validation)**: Validates repairs statistically using `scipy.stats` T-tests.
6. **Dashboard & Reporting Agent (Visualization)**: Serves a real-time interactive UI using FastAPI and React/Plotly.

---

## 🏗 Architecture

The workflow begins with continuous physics simulation, performs predictive health checks, and triggers a parallel self-healing loop if anomalies are detected.

```mermaid
graph TD
    Start([Start]) --> TwinNode[Digital Twin Agent]
    TwinNode --> PredictiveNode[Predictive Health Agent]
    PredictiveNode --> RouteDecision{Health Score < 70?}
    
    RouteDecision -- Yes --> DiagnosisNode[Root Cause Diagnosis Agent]
    RouteDecision -- No --> End([End / Loop])
    
    DiagnosisNode --> SchedulerNode[Self-Healing Scheduler Agent]
    
    subgraph Parallel Actions [Parallel Repair Execution]
        Action1[Reduce RPM]
        Action2[Activate Coolant]
        Action3[Adjust Joint Tension]
    end
    
    SchedulerNode --> Action1
    SchedulerNode --> Action2
    SchedulerNode --> Action3
    
    Action1 --> QANode[Quality Assurance Agent]
    Action2 --> QANode
    Action3 --> QANode
    
    QANode --> ValidationDecision{Validation Pass?}
    ValidationDecision -- Yes --> DashboardNode[Dashboard & Reporting Agent]
    ValidationDecision -- No --> DiagnosisNode
    
    DashboardNode --> End
```

---

## 🚀 Quick Start

### 1. Setup Environment
Install all required backend dependencies and set up your virtual environment:
```bash
bash scripts/setup.sh
```

### 2. Launch the Backend & Simulation
Start the AI agents and MuJoCo simulation stream:
```bash
bash scripts/run_backend.sh
```

### 3. Launch the Frontend Dashboard
Spin up the interactive React dashboard to monitor the Digital Twin:
```bash
bash scripts/run_frontend.sh
```

---

## 📚 Documentation
For a deep dive into the system's design, please refer to the `docs/` directory:
- [Architecture Details](docs/1_architecture.md)
- [Agent Configurations](docs/2_agents.md)
- [Tech Stack](docs/4_tech_stack.md)
- [Demo Scripts](docs/5_demo_script.md)

---
<div align="center">
  <i>Built with ❤️ for the future of Autonomous Manufacturing.</i>
</div>
