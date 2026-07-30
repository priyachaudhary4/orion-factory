# 3-Minute Demo Script

Follow this structured flow for the live hackathon presentation:

## Step 1: The "Before" State (30 seconds)
- **Visual**: Show MuJoCo simulation running smoothly on the dashboard.
- **State**: LangGraph shows Digital Twin and Predictive Health Agents active. Health Score is stable at ~95.
- **Speech**: *"This is our digital twin. The system is stable, monitoring real-time physics data including joint torque and temperature."*

## Step 2: The Injection of Failure (60 seconds)
- **Visual**: Click "Inject Fault" (simulates vibration spike / motor overheating).
- **State**: Health score drops. Root Cause Diagnosis, Scheduler, and Quality Assurance Agents light up. The Scheduler executes 3 parallel fixes (Reduce RPM, Activate Coolant, Adjust Joint Tension).
- **Speech**: *"Watch as the Predictive Health Agent detects a sudden anomaly. The Root Cause Agent diagnoses the issue, and the Scheduler automatically schedules three parallel fixes—all without human intervention."*

## Step 3: The Heal (30 seconds)
- **Visual**: Dashboard shows simulation stabilizing. Health Score returns to ~95. LangGraph nodes turn green.
- **Speech**: *"The machines self-healed in under 2 seconds. Zero downtime, preventing a $12,000 failure. This is the future of autonomous manufacturing."*
