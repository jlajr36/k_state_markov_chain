# Designing a K-State Discrete-Time Markov Chain: Assignment Specification & Reference Implementation Report

## 1. Mathematical Foundations of the Discrete Time Markov Chain (DTMC)

A Discrete Time Markov Chain (DTMC) models a stochastic system that transitions between a finite set of states at discrete time increments. As established in the course lecture notes, a system governed by a DTMC consists of $K$ discrete states, denoted as $S_1, S_2, \dots, S_K$, where $K \in \{2, 3, \dots\}$. The evolution of the system over time is represented as a random process:

$$X_n, \quad n = 0, 1, 2, \dots$$

Here, the index $n$ represents discrete time steps, beginning at the initial time step $n = 0$.

### State Transition Probabilities and Matrix Constraints
The dynamics of a DTMC are fully governed by a $K \times K$ probability transition matrix, denoted as $P$. Each element $p_{ij}$ of the matrix defines the conditional probability of transitioning from state $S_i$ at time $n-1$ to state $S_j$ at time $n$:

$$p_{ij} = P[X_n \in S_j \mid X_{n-1} \in S_i]$$

Because the system must transition to one of the $K$ valid states at every step, the probabilities across each row of $P$ must sum exactly to one:

$$\sum_{j=1}^{K} p_{ij} = 1, \quad \forall i \in \{1, 2, \dots, K\}$$

### Numerical Outcome Assignment
In addition to state transition dynamics, the model assigns a numerical outcome $O_i$ to each state $S_i$. When the system enters state $S_i$ at step $n$, it generates the corresponding numerical value:

$$X_n \in S_i \implies X_n = O_i$$

These outcomes reflect performance metrics, financial gains, or operational losses accrued as the system evolves:
* **Positive Outcomes ($O_i > 0$)**: Represent positive gains or successful operational steps.
* **Negative Outcomes ($O_i < 0$)**: Represent losses, costs, or error penalties.

---

## 2. Assignment Directives and Submission Requirements

The assignment expands upon previous two-state ($K=2$) DTMC examples to design and evaluate a four-state ($K=4$) system. 

### Required System Parameterization
Students must construct a 4-state DTMC by explicitly defining the following parameters:
1. **Probability Transition Matrix ($P$)**: A $4 \times 4$ matrix where every row entry is non-negative and sums to 1.0.
2. **State Outcome Vector ($O$)**: A vector designating specific numerical values $O_1, O_2, O_3, O_4$ for each state, ensuring that a designated subset of states yields positive outcomes while others yield negative outcomes.
3. **Initial State ($X_0$)**: The simulation must start in state $S_1$ at time step $n = 0$.

### Cumulative Outcome Tracking
To evaluate the long-term performance of the Markov chain, students are required to compute the cumulative outcome sum $T_N$ over $N$ discrete time steps:

$$T_N = \sum_{n=1}^{N} X_n$$

### Deliverables and Submission Package
The assignment submission must include:
* **Transition Matrix Specification**: The complete $4 \times 4$ transition probability matrix $P$.
* **Outcome Vector Specification**: The defined vector $O = [O_1, O_2, O_3, O_4]$.
* **Graphical Figure**: A plot illustrating the cumulative total $T_N$ as the step count $N$ increases from 100 to 1000 time steps ($N \in [100, 1000]$).
* **Implementation Tool**: The simulation and visualization are to be implemented in MATLAB.

---

## 3. Reference Implementation: Hardware-in-the-Loop (HIL) Bench Test

The notebook includes a complete reference MATLAB script (`k_state_markov_chain_amos.txt`) that implements a 4-state DTMC for a Hardware-in-the-Loop (HIL) system. The script models a physical testbench transitioning between nominal operation, transient noise, fault injection, and emergency shutdowns.

### System Parameterization
The reference implementation defines the state space across four operational conditions, assigning higher gains to normal execution and heavy penalties to system faults:

| State Designation | State Name | Description | Outcome ($O_i$) |
| :--- | :--- | :--- | :--- |
| **State $S_1$** | Nominal | Normal benchmark execution | $+10$ |
| **State $S_2$** | Transient Noise | Low-level system interference | $+2$ |
| **State $S_3$** | Fault Injection | Simulated hardware/software error | $-5$ |
| **State $S_4$** | Emergency Stop (E-Stop) | Critical system shutdown | $-20$ |

The corresponding outcome vector is:

$$O = [10, 2, -5, -20]$$

The $4 \times 4$ probability transition matrix $P$ parameterizes the operational transitions between these states:

$$P = \begin{bmatrix} 
0.70 & 0.20 & 0.08 & 0.02 \\ 
0.50 & 0.35 & 0.10 & 0.05 \\ 
0.20 & 0.30 & 0.40 & 0.10 \\ 
0.10 & 0.00 & 0.30 & 0.60 
\end{bmatrix}$$

As required by the model constraints, each row sums to 1.0 (e.g., Row 1: $0.70 + 0.20 + 0.08 + 0.02 = 1.00$).

### Simulation Algorithm and Monte Carlo Execution
The MATLAB script executes the stochastic simulation using the following stepwise procedure:
1. **Initialization**: Sets `currentState = 1` ($S_1$) at step $n = 0$, allocates a vector of length $N = 1000$ for `cumulativeTotal`, and initializes `runningSum = 0`.
2. **Transition Mechanics**: At each step $n \in \{1, \dots, N\}$:
   * Extracts row `probRow = P(currentState, :)`.
   * Draws a uniform pseudo-random number $r \sim U(0,1)$ using `rand()`.
   * Determines the next state using cumulative probability thresholds: `nextState = find(r <= cumsum(probRow), 1, 'first')`.
   * Updates `currentState = nextState`.
   * Accumulates the outcome: `runningSum = runningSum + O(currentState)`.
   * Stores $T_N$ in `cumulativeTotal(n)`.
3. **Visualization Focus**: Plots $T_N$ versus $N$ using a solid blue line (`b-`, width 1.8) and restricts the x-axis limits to `xlim([100, 1000])`.
4. **Monte Carlo Comparison**: Runs 5 additional random simulation trials (`Trial 1` through `Trial 5`), plotting them as dashed lines (`--`) alongside the primary trial to compare alternative random trajectories under the same transition matrix.

---

## 4. Pedagogical Progression: From DTMC to Reinforcement Learning

The study of K-state Markov chains provides the essential foundation for analyzing autonomous and decision-driven stochastic systems.

### Understanding System Dynamics
By graphing $T_N$ over time, students observe how transition probabilities $P$ and outcome vectors $O$ dictate long-term system behavior. Depending on matrix parameterization, running totals may show steady growth, stochastic drift, or severe degradation when stuck in penalty states like Emergency Stop ($S_4$).

### Transition to Markov Decision Processes (MDPs)
This assignment directly prepares students for the next unit on **Markov Decision Processes (MDPs)**:
* **Active Decisions**: While a DTMC transitions passively based on fixed matrix probabilities $P$, an MDP introduces active decisions/actions at each state.
* **Objective Optimization**: MDP models focus on evaluating control policies to maximize a cumulative reward function or minimize a total cost function over time.

### Connection to Reinforcement Learning
Understanding MDPs forms the theoretical framework for **reinforcement learning (RL)** in machine learning. Future course lessons will demonstrate how RL agents learn optimal decision-making strategies in unknown or complex environments by interacting with MDP-based system models.
