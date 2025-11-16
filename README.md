# Optimal Feedback Control of Gaze

> Computational modeling of human head-eye coordination using optimal control theory and Kalman filtering

## Overview

This project models the neural control mechanisms underlying coordinated gaze shifts in humans. When we naturally shift our gaze from one point to another, our eyes and head execute a precisely choreographed movement—eyes lead with a rapid saccade, followed by head rotation, while the eyes counter-rotate back to center. This research demonstrates how optimal control theory with state estimation can replicate these complex biological behaviors.

## Key Innovation

**Can computational models explain biological motor control?** This project demonstrates that human gaze behavior emerges naturally from:

- **Optimal feedback control** that minimizes a biologically-motivated cost function
- **Kalman filtering** for real-time state estimation under sensory uncertainty  
- **Signal-dependent noise** modeling the reality that larger motor commands are inherently noisier

The model successfully replicates experimentally observed gaze patterns across diverse conditions without hand-tuning for each scenario.

## Research Highlights

### Simulated Experimental Conditions

| Case | Signal-Dependent Noise | Head Hold Duration | Key Finding |
|------|------------------------|-------------------|-------------|
| **Case 1** | None | 0 ms | Baseline coordination pattern |
| **Case 2** | Small | 0 ms | Natural gaze shift behavior |
| **Case 3** | Large | 0 ms | Eyes compensate for noisy head commands |
| **Case 4** | Small | 50 ms | Delayed but coordinated head movement |
| **Case 5** | Small | 100 ms | Extended delay with precise coordination |

### Novel Findings

1. **Noise-Adaptive Strategy**: Under high signal-dependent noise, the system preferentially uses eye movements over head movements, revealing an optimal trade-off between movement efficiency and control precision.

2. **Natural Coordination Emerges**: The characteristic pattern of eye saccade → head rotation → eye counter-rotation arises spontaneously from the optimization, not from explicit programming.

3. **Robustness to Constraints**: Head-hold constraints (simulating external restrictions) are naturally accommodated with delayed but well-coordinated compensatory movements.

## 🛠️ Technical Implementation

### System Architecture

```
State Vector: [eye_position, eye_velocity, eye_command, 
               head_position, head_velocity, head_command, gaze_angle]

Control Loop:
┌─────────────────────────────────────────────┐
│  Kalman Filter (State Estimation)           │
│            ↓                                 │
│  Optimal Feedback Controller                │
│            ↓                                 │
│  Motor Commands (with noise injection)      │
│            ↓                                 │
│  Biomechanical Plant (eye & head dynamics)  │
│            ↓                                 │
│  Sensory Feedback (noisy measurements)      │
└─────────────────────────────────────────────┘
```

### Core Components

- **`calculateAandB.m`**: Discretizes continuous-time biomechanical models
- **`calculateKalmanGains.m`**: Computes optimal state estimation gains
- **`calculateFeedbackGains.m`**: Derives optimal control policy via dynamic programming
- **`simulateCase.m`**: Iterative convergence of estimation and control gains
- **`simulateSystem.m`**: Monte Carlo simulation of stochastic gaze shifts

### Biomechanical Parameters

**Eye dynamics**: Fast, lightweight system
- τ₁ = 0.224 s, τ₂ = 0.013 s, τ₃ = 0.004 s

**Head dynamics**: Slower, inertial system  
- τ₁ = 0.270 s, τ₂ = 0.150 s, τ₃ = 0.010 s

## Results

### Case 2: Natural Gaze Shift (Small Noise, No Hold)
- Eyes initiate movement with sharp saccade (~100 ms)
- Head begins rotation shortly after
- Eye counter-rotation maintains gaze accuracy
- Total gaze shift: 40° achieved in ~300 ms

### Case 3: High-Noise Adaptation
- **Unique finding**: Head motor commands *smaller* than eye commands
- System exploits eye movements to avoid noisy large head commands
- Monotonically decreasing command profile (gradual fine-tuning preferred)

### Case 5: Extended Head Hold (100 ms)
- Gaze initially achieved through eye movement alone
- Head smoothly engages post-release with perfect compensation
- Demonstrates system's predictive coordination capabilities

## Applications

- **Neuroscience**: Understanding sensorimotor integration in the oculomotor system
- **Robotics**: Designing gaze control for humanoid robots and camera stabilization
- **Clinical**: Diagnosing and treating gaze disorders (e.g., vestibular dysfunction)
- **Human-Computer Interaction**: Natural gaze-based interfaces

## Mathematical Framework

The system minimizes a cost function balancing:
- **Accuracy**: Gaze error from target (quadratic penalty)
- **Effort**: Motor command magnitude (control cost)
- **Stability**: Variance in state estimates under uncertainty

Subject to:
- Stochastic state dynamics with multiplicative noise
- Partial state observability (sensory noise)
- Biomechanical constraints (muscle dynamics)

## Getting Started

### Prerequisites
- MATLAB R2020a or later

### Installation & Running

```bash
# Clone the repository
git clone https://github.com/Karol-Sun/Optimal-Feedback-Control-of-Gaze.git

# Navigate to project directory
cd Optimal-Feedback-Control-of-Gaze
```

```matlab
% Open MATLAB in the project directory and run:
__mainScript

% The script will automatically:
% 1. Calculate system matrices A and B
% 2. Simulate all 5 experimental cases
% 3. Generate plots for each case showing:
%    - Individual simulation runs (25th iteration)
%    - Average states across 50 Monte Carlo runs
%    - Motor command profiles
```

### Expected Output

After running `__mainScript.m`, you will see:
- **15 figure windows** (3 plots × 5 cases)
- Console output showing simulation progress
- Results matching the patterns described in the Results section

### Quick Start Example

To run a single case independently:
```matlab
% Set parameters for Case 2 (Small noise, no hold)
C1 = [0.01 0; 0 0];
C2 = [0 0; 0 0.01];
hold_time = 0;

% Run simulation
simulateCase(C1, C2, hold_time);
```

<p align="center">
  <i>Demonstrating that complex biological behaviors emerge from simple optimization principles</i>
</p>
