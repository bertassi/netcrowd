# Multi-Agent-Based Simulation of a Microtask Crowdsourcing Platform Using NetLogo

16th International Conference on Information Systems and Technology Management – CONTECSI 2019
DOI: 10.5748/16CONTECSI/SOC-6329

**Marcel Simonette** – Universidade de São Paulo – marceljs@usp.br
**Edison Spina** – Universidade de São Paulo – spina@usp.br
**Eduardo Bertassi** – Universidade de São Paulo – eduardo.bertassi@usp.br

## Abstract

Microtask crowdsourcing platforms provide support to an online business model in which workers scattered over the internet interact with the system to solve problems or simple tasks. The use of agent-based simulations is particularly useful to investigate the complex dynamics between workers and tasks execution in a microtask crowdsourcing environment for identifying how different levels of task difficulty and reward can be modified to maximize their execution considering the workers' diversity of skills and motivations. However, many agent-based simulation tools require specific knowledge of particular programming languages, which could make the study of the dynamics between workers and tasks more time-consuming and challenging to execute, especially if the goal is only to understand the basic principles ruling the dynamics of tasks execution. The objective of this paper is to demonstrate that the studies of the basic principles governing the dynamics of task execution in a microtask crowdsourcing platform can be initiated by using a more straightforward tool that does not require advanced programming knowledge. Hence, we present a reactive agent-based model of a microtask crowdsourcing environment, an implementation of the model using the NetLogo tool, and the results of two experiments based on questions regarding the dynamics of task execution in such environments. The experimental results show that, although the model is simple, changes in the tasks difficulty and reward values alter the tasks execution dynamics and that tasks (even without rewards) will be executed eventually, confirming the basic principles that rule the dynamics of task execution in a microtask crowdsourcing environment. We conclude by presenting a discussion between the pros and cons of the presented approach and by suggesting new studies using other types of agents and tools.

**Keywords** – crowdsourcing, microtasks, multi-agent-based simulation, netlogo.

## 1 Introduction

For decades, companies outsourced their work activities to foreign countries, such as India or China, to lower their contracting and production costs. However, due to the advancements in communications and information technologies, several geographical barriers have virtually ceased to exist; thereby, anyone in the world can be hired at any moment, and the contracting costs that normally differentiated professionals from amateurs also declined (Martins, Zambalde, & Bermejo, 2019; Woodcock et al., 2017). Part-time or freelance workers scattered on the Internet became able to offer their services through a business model known as crowdsourcing.

Since 2006, when the term crowdsourcing was coined for the first time (Howe, 2006, p. 2), several research questions have been proposed for dealing with the main crowdsourcing challenges (Chittilappilly, Chen, & Amer-Yahia, 2016; Doan, Ramakrishnan, & Halevy, 2011). Two questions motivated the elaboration of this work:

- How to recruit and retain workers in a crowdsourcing platform?
- How to motivate workers so that they keep executing tasks in the platform?

When a company intends to use crowdsourcing in its business model or just part of it, these questions are difficult to be answered because during the inception phase of a project, it is hard to foresee how the production environment of a system could be impacted by the resulting dynamic behavior that might emerge as the result of thousands of unknown workers interacting with the system having different levels of knowledge, skills, and motivations.

Therefore, the use of techniques that simulate the dynamics of the workers' behavior and tasks execution in crowdsourcing platforms might become a valuable resource if employed during the inception phase of a project. The objective of such simulations is to evaluate in advance the project's tasks breakdown, the workers' incentive schemes, the workers' recruiting and retaining mechanisms, the assigning tasks algorithms, the tasks execution quality control processes, and the microtasks aggregation mechanisms that aid the crowdsourcer to consolidate the task execution results and obtain what he expected from the crowd.

It is essential to notice that simulations based on mathematical models, such as partial differential equations (PDEs), present some disadvantages when used to simulate large groups of autonomous entities because the characteristics of a population (i.e., the population variables) are averaged together and if the variables increase the PDEs will be more difficult to solve (Buecheler, Lonigro, Füchslin, & Pfeifer, 2011, p. 111). On the other hand, the use of agent-based modeling (ABM) combined with multiagent systems (MAS) has proven to be a suitable approach for simulating societies and studying some of the factors involved in the emergence of social complexity (Wooldridge, 2009, pp. 11-12).

According to Zou, Gil, & Tharayil (2014, p. 408), ABM enables the study of the complex behavioral patterns of autonomous entities (agents) by modeling their behaviors according to their specific stages of life (e.g., birth, moving, assigning tasks, executing tasks and death); thereby, helping researchers gather valuable information on emerging behavioral patterns from the dynamics of the agents with the tasks and the modeled environment. MAS are computerized systems in which agents are associated to a program to simulate an artificial world populated by interacting processes and agents capable of making independent decisions to satisfy their design objectives (Wooldridge, 2009, pp. 11-12). Multiagent-based simulations (MABS) are the resulting combination of ABM, MAS and simulation techniques (Avegliano, 2008, p. 5) to explore the agent's autonomous decision-making capabilities during the execution of one or more tasks aiming particular objectives in a specific environment.

MABS are particularly useful to use with crowdsourcing simulations because in this business model both requesters and workers are continually making autonomous decisions, workers and workloads are continuously changing (J. Jiang et al., 2018, p. 2), workers behave differently from each other due to their heterogeneity (Davidsson, 2000, p. 101); for those reasons, the outcomes of a crowdsourcing environment are complicated to predict with mathematical models.

However, before adopting a MABS approach to study the interactions and general dynamic behavior that exist in crowdsourcing platforms it is necessary to choose an agent-based modeling and simulation tool from the, approximately, 85 available tools that have been mapped (Abar, Theodoropoulos, Lemarinier, & O'Hare, 2017, pp. 15-29). Most of these tools require advanced programming knowledge (such as Java, .NET, C, C++, Lisp, among others) to use them. Thus, if the objective is only to understand the basic principles ruling the dynamics between workers and tasks execution, the study might become more time-consuming and challenging to execute if a less straightforward tool ends up being chosen.

The main objective of the presented work is to show that it is possible to use a multiagent-based simulation to understand the basic dynamic of a crowdsourcing environment using the NetLogo tool, which is a tool that does not require advanced programming knowledge to be used, most used for social and natural sciences studies and educational purposes.

Hence, this paper presents a MABS of a microtask crowdsourcing platform implemented with reactive agents using the NetLogo modeling environment to investigate how the workers' retention level and tasks execution can be influenced by changes in the tasks difficulty and reward levels, and to investigate if workers would still execute unpaid tasks in a simulated situation. This paper is organized as follows: in Section 2, we present the related works on microtask crowdsourcing, MABS, and crowdsourcing simulations that were used as a theoretical foundation for this work; Section 3 describes the methodology used to build a MABS model based on the research questions; Section 4 shows the results of two experiments using the proposed model and its implementation; in Section 5, we discuss the results of the experiments; and in Section 6, we conclude by summarizing our findings and suggesting new studies using other types of agents and tools.

## 2 Related Works

### 2.1 Crowdsourcing and Microtask Crowdsourcing

Although the word crowdsourcing means "the outsourcing of an activity to the crowd", researchers Estellés-Arolas & González-Ladrón-De-Guevara (2012, p. 197) proposed a broader definition that addresses the following characteristics:

- It is an online activity made possible through a software that provides the functionalities for managing the crowd and workers (crowdsourcing platform).
- Individuals or institutions (crowdsourcers) create open calls for task-execution.
- Individuals or groups of individuals (crowdworkers) with distinct levels of knowledge and skills execute the tasks according to the proponents' specifications.
- Activities (tasks) have variable modularities and complexities, and their accomplishment rewards (incentives) might be in the form of money, knowledge or experience acquisition, or other types of personal recognition.
- Both crowdsourcers and workers mutually benefit from the outcome of the execution of the tasks (solution).

Different authors proposed taxonomies in an attempt to classify the types of crowdsourcing initiatives and their supporting principles from perspectives such as software or system architecture, forms or participation, types, platform requirements or its constituting components (Aris & Din, 2016, p. 1). One perspective of crowdsourcing initiatives comes from the kinds of problems they address (Hosseini, Shahri, Phalp, & Ali, 2015, pp. 424–425):

- **Opinion-based Problems:** the crowd takes part by answering questions with no right or wrong answers.
- **Basic Problems:** the crowd takes part by executing simple tasks that, usually, do not require previous knowledge or expertise.
- **Complex Problems:** the crowd takes part by executing tasks that require specific knowledge or expertise.
- **Competition-type Problems:** tasks might or might not require previous knowledge or expertise, but some participants, not all, end up receiving the reward.
- **Collaborative Fundraising:** the crowd takes part by donating money; specific knowledge or expertise is not required.

Microtask crowdsourcing falls into the category of basic problems because large tasks can be broken down into smaller and simple tasks that can be executed in a short period of time by workers with few or no previous knowledge or expertise requirements at low, or zero, monetary compensations (L. Jiang, Wagner, & Nardi, 2015, pp. 774–775). Known microtask crowdsourcing platforms are Amazon Mechanical Turk[^1] (a general-purpose platform to perform various kinds of simple tasks), Figure Eight (formerly known as CrowdFlower, the platform combines the efforts of its workers with machine learning to train and test AI models)[^2], and Crowd4U[^3] (a nonprofit general-purpose platform that supports and incentivizes microvolunteering).

In general, microtask crowdsourcing processes are simple to describe (Difallah, Catasta, Demartini, Ipeirotis, & Cudré-Mauroux, 2015, p. 238). First, the crowdsourcer (a person, a company, or an organization) designs and breaks down the tasks based on their requirements. Next, the crowdsourcer publishes the tasks on the crowdsourcing platform, highlighting their accomplishment requirements and the monetary incentives that will be rewarded to workers in exchange for the completion of each task. Then, available workers execute the tasks and submit their work back to the crowdsourcer, who verifies the results, evaluates them, and pays the workers if the accomplishment requirements were met (Figure 1).

```mermaid
sequenceDiagram
    participant CS as CROWDSOURCER<br/>(person, organizations, companies)
    participant PF as PLATFORM
    participant CR as CROWD<br/>(workers)

    Note over CS: 1. Design tasks (T1 ... Tn)
    CS->>PF: 2. Publish tasks (T1 ... Tn)
    Note over PF: Microtasks Environment<br/>(published tasks T1 ... Tn)
    PF->>CR: Make tasks available
    Note over CR: 3. Execute tasks
    CR->>PF: 4. Submit results (T1 ... Tn)
    Note over PF: Submitted results (T1 ... Tn)
    PF->>CS: Deliver results
    Note over CS: 5. Evaluate results
    Note over CS: 6. Authorize reward
    CS->>CR: Reward received
```

*Figure 1 – General microtask crowdsourcing process*

In this work, a generic microtask crowdsourcing process was chosen to be modeled for a MABS due to its simplicity, because, in general, microtasks are designed to be small, self-contained (no dependency relationship), quick to execute, and present few requirements for domain knowledge or specialized skills (L. Jiang et al., 2015, pp. 773–774). Macrotasks platforms are harder to model because task characteristics such as complexity, decomposability, and verifiability might present several variables that might complicate the control of larger MABS (Cheng, Teevan, Iqbal, & Bernstein, 2015).

[^1]: https://www.mturk.com/
[^2]: https://www.figure-eight.com/
[^3]: https://crowd4u.org/

### 2.2 Multiagent-Based Simulation

Agents (or intelligent agents) are artificial, autonomous software entities capable of cooperating, negotiating, and effectively competing with each other in conducting operations in dynamic and open environments (Marik & McFarlane, 2005, p. 27). Multiagent systems (MAS) are those that have groups of agents organized in a specific way that follows organization and operation principles (architecture, messages, negotiation protocols, etc.) supported by a platform or an adequate software infrastructure (Marik & McFarlane, 2005, p. 27). Multiagent-based simulations (MABS) are simulations that combine agent-based modeling with multi-agent systems (Avegliano, 2008, p. 5) to explore the agent's autonomous decision-making capabilities during the execution of one or more tasks aiming at specific objectives.

According to Abar et al. (2017, p. 19), a complex system can be thought of as a set of agents or entities interacting with each other (humans, companies or institutions) pursuing a particular goal. Thus, MABS is mainly employed in situations where it is desired to investigate how the macroscopic behavior of a system is dependent on the properties, limitations, and rules found in its micro-levels.

In MABS it is possible to model a complex system from a bottom-up approach, that is, starting from the individual agents modeling. The agents can be created to exhibit simpler behaviors (reactive agents) or to present more complex behaviors (cognitive agents); cognitive agents can have internal states, beliefs, can establish relationships of trust with other agents, make decisions and perform actions, which makes the possibilities of responses in a simulation infinite (Abar et al., 2017, p. 14).

In this work, as the objective was to model a crowdsourcing microtask environment where workers did not need to have specific cognitive skills or abilities to perform a task, it was decided to implement a MABS using reactive agents. Reactive agents are agents that present intelligence as a result of interactions with the environment, since they merely respond to the perceptions of the environment, interpret the data from their sensors, consult their rule base, and then take the appropriate action in accordance with the objective that must be reached (Wooldridge, 2009, pp. 85–86).

### 2.3 Crowdsourcing Simulation

The workers interaction with crowdsourcing platforms is difficult to predict because it is not clear how many workers will be available, when workers will interact with the platform, how much knowledge and skill the workers have, how tasks will be broken down by the crowdsourcers, how task rewards may influence the workers motivation, among other aspects.

A crowdsourcing environment can be considered as a complex system composed of several autonomous agents in which one or more patterns of behavior can emerge. The modeling and simulation of a crowdsourcing environment, even if simple, can aid in understanding the platform operation mechanisms, present insights on complex behavior patterns, and provide valuable insights regarding the dynamics of the real-world system (Zou et al., 2014, p. 408).

It is possible to find in the literature several works in which the simulation of crowdsourcing environments was used to understand the dynamics of this business model under distinct aspects. Buecheler, Lonigro, Füchslin, & Pfeifer (2011) presented a modeling and simulation of a collective problem-solving environment as a complex biological system. Scekic, Dorn, & Dustdar (2013) used simulation to investigate how to design and calibrate incentive schemes. Machado, Prikladnicki, Meneguzzi, de Souza, & Carmel (2016) proposed a simulation of task allocation in a crowdsourcing environment as if it were a planning problem in artificial intelligence. Tunio et al. (2018) created a simulation to test different task allocation algorithms to prevent workers from spending time searching and assigning tasks to themselves.

In this paper, we present a multiagent-based simulation of a microtask platform using the NetLogo platform. This platform is both an agent-based programming language and an integrated modeling environment with a visual graphical interface that allows non-specialized audiences in the computing area to perform agent programming and develop an application (Avegliano, 2008, p. 11; Tisue & Wilensky, 2004, p. 1). The platform also has APIs that allow more experienced users in the computing area to create software objects in Java that can be accessed by the platform; this allows the platform to interact with external systems, databases, among other possibilities. Therefore, one of the contributions of this work is to show that crowdsourcing enthusiasts, interested in exploring the dynamics of this business model, can initiate studies in the area of multiagent-based simulation using a tool that is easy to access and learn.

## 3 Methodology

### 3.1 Research Questions

The development of this work was motivated by three questions related to the use of crowdsourcing as a business model and the possibility of simulating it using MABS: "how to recruit and retain workers?", "how to motivate workers?", and "how to simulate worker retention and motivation using MABS with a more straightforward simulation tool?". From these three initial concerns, two experimental research questions (**RQ1** and **RQ2**) were formalized.

Concerning the workers' recruitment and retention, Difallah, Catasta, Demartini, & Cudré-Mauroux (2014, p. 52) proposed a pricing scheme aimed at workers who intend to spend more time on the platform working for longer periods in large work batches with similar tasks (such as image classification); Gadiraju & Dietze (2017) proposed a method for engaging and retaining workers by exploiting their intrinsic motivation to keep them working on the platform also in larger work batches with similar tasks. In both works, it is mentioned that the majority of workers from crowdsourcing platforms perform few tasks and then quit the execution of the remaining tasks from a given work batch, while just a few workers persist until the end of the work batch. In this sense, the first question that motivated the elaboration of the first experiment of this work was:

> **RQ1:** Is it possible to simulate in NetLogo how the workers' retention level and tasks execution can be influenced by changes in the tasks difficulty and reward levels?

Related to how to increase the workers' motivations, Kavaliova et al. (2016, pp. 7–13) conducted an analysis from a case study that showed that extrinsic motivations (such as payments) are important in a crowdsourcing environment, but intrinsic motivations (such as amusement) are also important for retaining workers (that is why several platforms adopt gamification as a significant motivational element); Pilourdault et al. (2017, pp. 247–248) proposed a motivational model to balance the diversity of tasks (i.e., tasks that require different skill levels) with the payment for their execution, aiming at improving task execution performance. Based on these works, the second experimental research question that motivated Experiment 2 was:

> **RQ2:** Is it possible to identify through simulations with NetLogo if unpaid tasks would still be executed by agents (workers)?

Based on these questions, a model based on reactive agents was created in NetLogo to verify if the implementation of a simple environment for microtasks execution could lead to insights based on the workers' task execution behavior during the simulation.

### 3.2 Simulation Model

#### 3.2.1 Assumptions and Objective

This work did not intend to reliably model a crowdsourcing platform such as Amazon Mechanical Turk, but rather the most relevant features that allow the initial study of the governing principles that rule the dynamics between workers and tasks to be executed on this type of platform. The objective was to purposely model workers with no cognitive abilities to observe whether a purely reactive behavior could provide insights into the basic principles related to the workers' retention, task assignment, and motivation.

#### 3.2.2 Definitions and Premises

**A. System**

The simulated microtask crowdsourcing platform is the virtual environment containing a set T of tasks (t₁, t₂, … tₙ) to be executed by a set W of workers (w₁, w₂, … wₙ).

```
T = {t1, t2, … tn}
W = {w1, w2, … wn}
```

**B. Workers**

Workers are the reactive agents implemented with simple micro-level behavior coding to execute microtasks in the system. They wander through the system, one simulation step at a time (called ticks), searching for tasks to be completed within their execution radius. When in range, the task is executed, and the reward is transferred to the worker. Each worker is created with the following internal variables:

- **Motivation (M):** Random integer value ranging from 0 to 100 units representing the worker motivation for performing tasks. The final motivation (Mf) increases after receiving a reward (R) for a task execution by adding the reward value to the initial motivation value (Mi) (Equation 1). The worker motivation decreases one unit per simulation step (tick) if it keeps wandering in the system without executing a task (Equation 2). When motivation reaches zero, the worker leaves the simulation; thus, higher motivation levels allow workers to remain in the simulation for more extended periods.

  ```
  Mf(Mi, R) = Mi + R    (Equation 1)
  Mf(Mi)    = Mi − 1    (Equation 2)
  ```

- **Skills (S):** Random integer value ranging from 0 to 100 units representing the worker's capability for executing a task. The final skill (Sf) increases after completing a task (Equation 3) and simulates the workers gain of knowledge depending on the task difficulty value (D). Workers with high skill values might execute tasks with higher difficulty values.

  ```
  Sf(Si, D) = Si + D    (Equation 3)
  ```

**C. Tasks**

Tasks are created at the beginning of each simulation, representing microtasks that do not require complex reasoning to be executed (e.g., answering questions, translating phrases, collecting pictures). For simplicity, tasks that are closer to workers can be considered as "similar" tasks, i.e., tasks without precedence order of execution and are created with the following internal attributes:

- **Reward (R):** Random integer value ranging from 0 to 100 units representing the reward to be paid to a worker after executing a task. If the task is executed the value of the reward is added to the workers' motivation (Equation 1).
- **Difficulty (D):** Random integer value ranging from 0 to 100 units representing the skill a worker must have to execute a task. If the task is executed the value of the difficulty is added to the workers' skill (Equation 3) to simulate the gain of knowledge.

**D. Workers and Tasks Positioning**

Each time workers and tasks are created, they are randomly positioned in the system to simulate the randomness with which a worker chooses a task to be executed as soon as he enters a crowdsourcing platform. Workers might keep executing tasks that are similar (i.e., that are merely within his execution radius) or might randomly search for other tasks.

**E. Halting Condition**

The simulation halts when there are no workers in the system or when there are no tasks in the system because all of them were executed. Workers leave the system and never return if their motivation value reaches zero (meaning they no longer intend to use the system). If there are no motivated workers in the system the simulation halts, even if there are several tasks yet to be executed.

> **Implementation note:** In the final model ([src/Netcrowd_CONTECSI_2019.nlogo](../../src/Netcrowd_CONTECSI_2019.nlogo)), the implementation evolved beyond the simplified description above: initial worker motivation, initial skill, task difficulty, and task reward start from `1` (rather than `0`; the exception is `TaskMaxReward = 0`, which creates unpaid tasks, as in Experiment 2), skill gain supports `Linear` (the value saved in the interface), `Ln`, and `Sigmoid` learning curves, and a reputation mechanism (`workerReputation` / `CalculateReputation`) was added.

### 3.3 Simulation Platform

#### 3.3.1 NetLogo Environment

The microtask crowdsourcing simulation environment modeled and created in NetLogo for this work has the following elements (Figure 2):

- **Workers:** reactive agents that move in a two-dimensional world represented by a black patched grid. In the proposed simulation, workers are represented as yellow agents with a white label showing their instant motivation value.
- **Tasks:** tasks are represented as red-painted targets with a white label showing their reward value.
- **Patches:** Each patch is a piece of the two-dimensional grid, colored black, where workers and tasks can be placed. In the proposed simulation, a grid of 33 x 33 patches was chosen. This grid is the system where the simulation occurs.

The simulation can be controlled using NetLogo's components: buttons (to initialize and execute the simulation), switches and sliders (to set values to the variables of the simulation), choosers, monitors and plots (for displaying simulation data and graphics during the simulation).

*Figure 2 – NetLogo platform representing the crowdsourcing platform environment with workers (yellow person) and tasks (red targets) on a black patch* *(figure not included in this conversion)*

#### 3.3.2 Workers Modelling

Workers were modeled with the following micro-level behavior instructions:

- The worker's motivation decreases one unit per tick each time it moves in the system.
- When a worker finds a task whose difficulty level is lower than or equal to the worker's skill, the worker executes the task. When the difficulty level is higher than the worker's skill, he ignores the task and tries to search for another one that he can execute.
- When a worker executes a task, he adds the task reward unit points to his internal motivation counter, which cannot be higher than 100.
- When a worker executes a task, to simulate gain of knowledge, he adds the task difficulty unit points to his skill counter, which cannot be higher than 100.

#### 3.3.3 Task Modelling

Tasks were modeled as follows: each task has reward and difficulty values attributed to it (unit points), and the tasks are eliminated from the system once they have been executed.

#### 3.3.4 Initial Setup

Every time the system restarts it executes the following procedures:

1. `clear-all`: clears all NetLogo internal loggers.
2. `setup-globals`: sets all global variables of the simulation.
3. `setup-environment`: cleans the patch.
4. `setup-tasks`: creates an "n" number of tasks set by the user.
5. `setup-workers`: creates an "n" number of initial workers set by the user.
6. `reset-ticks`: clears the simulation ticks counter.

#### 3.3.5 Simulation Main Fluxogram

Once the simulation starts, the main simulation steps for each worker are (Figure 3):

1. **Assign Tasks:**
   - a. If a free worker is set to execute the nearest task available, he checks if there is any task in its perception radius and assigns the most appropriate to be executed according to the simulation parameters and maximization criterium that was chosen by the user. If the worker can execute the task, he becomes a busy worker and creates a yellow task link with the assigned task (and the task turns from red to yellow).
   - b. If a free worker is set to execute a random task (situation not investigated and shown in this paper, although it was implemented), he skips this simulation step unless he is standing in the exact coordinates of a task, which in this case he assigns the task to himself to execute it in the next simulation step.
   - c. Busy workers cannot assign themselves more than one task per simulation tick.
2. **Execute Tasks:**
   - a. If a busy worker is set to execute the nearest task, first, he corrects his trajectory to move towards the assigned task in the next simulation step; then, if the busy worker is already in the same coordinates of its assigned task, he executes it and updates its motivation and skill internal attributes.
   - b. If a free worker is set to execute a random task, first, he checks if he is in the same coordinates of a task and, if he is, he executes it and updates its motivation, and skill internal attributes (no maximization criterium works in this situation).
   - c. If a free worker is set to execute a random task and the worker is not in the same coordinates of a task, he skips this simulation step.
3. **Move Workers:**
   - a. If a busy worker is set to execute an assigned task, he moves one step towards it.
   - b. Free workers will randomly wander in the environment one step per tick.
4. **Add Tasks:**
   - a. If the simulation controls are set to add new tasks during the simulation, new tasks will be added.
5. **Add Workers:**
   - a. If the simulation controls are set to add new workers during the simulation, new workers will be added.
6. **Halt Conditions:**
   - a. If the number of workers or the number of tasks reaches zero, the simulation halts.
   - b. If the simulation controls are set to reach a maximum number of ticks the simulation halts when the number of ticks is reached.

```mermaid
flowchart TD
    S["Start: setup<br/>(clear-all, setup-globals, setup-environment,<br/>setup-tasks, setup-workers, reset-ticks)"]
    S --> A["1. Assign Tasks<br/>(each free worker)"]
    A --> M{"Mode?"}
    M -- "Nearest task" --> N{"Task in perception<br/>radius that the<br/>worker can execute?"}
    N -- "Yes" --> B["Worker becomes busy<br/>and links to the task<br/>(task turns red to yellow)"]
    N -- "No" --> E
    M -- "Random task" --> R{"Standing on<br/>a task?"}
    R -- "Yes" --> R1["Assigns the task to itself<br/>(executes in the next step)"]
    R -- "No" --> R2["Skips this step"]
    B --> E["2. Execute Tasks"]
    R1 --> E
    R2 --> E
    E --> E1{"Busy worker on the<br/>same coordinates<br/>as its task?"}
    E1 -- "Yes" --> E2["Executes the task:<br/>updates motivation and skill"]
    E1 -- "No" --> V
    E2 --> V["3. Move Workers<br/>(busy: one step toward the task;<br/>free: random wander, one step per tick)"]
    V --> T["4. Add Tasks<br/>(if enabled)"]
    T --> W["5. Add Workers<br/>(if enabled)"]
    W --> H{"6. Halt?<br/>No workers, no tasks,<br/>or maximum ticks reached"}
    H -- "No (next tick)" --> A
    H -- "Yes" --> F["End"]
```

*Figure 3 – Simulation main steps*

## 4 Experiments and Results

To investigate how the dynamic behavior of reactive agents change in the microtask simulated environment, two experiments were proposed; in both, the simulation parameters that remained fixed were (Table 1):

| Parameter | Value | Description |
|---|---|---|
| Degrees | 30 | Maximum direction degrees a worker can turn when searching for tasks. |
| Worker Perception Radius | 4 | The number of patches a worker can perceive in the environment when searching for tasks. |
| Search Nearest Task | On | If "On", workers search for tasks within their perception radius instead of randomly searching them. |
| Avoid Execution Concurrence | On | If "On", workers execute one task at a time avoiding execution concurrence. |
| Adjust Worker Step | On | If "On", improves the workers' coordinates precision when wandering in the environment. |
| Worker Maximum Motivation | 100 | Sets the maximum motivation value a worker might have for staying in the environment executing tasks. |
| Worker Maximum Skill | 100 | Sets the maximum skill value a worker might have for executing tasks. |
| Force Endless Motivation | Off | If "Off", the workers' motivation decreases each time the agent wanders without executing a task. |
| Max Simulation Ticks | 1000 | The maximum simulation time is measured in ticks. |

*Table 1 – Invariable parameters*

The variable parameters that change according to each experiment were: task maximum reward, task maximum difficulty, the initial number of workers, the initial number of tasks, add new task rate, new task amount, add new worker rate, new worker amount.

### 4.1 Experiment 1 – Number of Workers x Number of Tasks

The objective was to identify if there were significant changes in the number of tasks to be executed or in the number of workers executing tasks when the parameters of task reward and task difficulty were altered. The parameters set for the experiment were (Table 2):

| Parameter | Simulation 1 | Simulation 2 | Simulation 3 | Simulation 4 |
|---|---|---|---|---|
| Task Maximum Reward | 5 | 5 | 100 | 100 |
| Task Maximum Difficulty | 5 | 100 | 5 | 100 |
| Initial Number of Workers | 50 | 50 | 50 | 50 |
| Initial Number of Tasks | 50 | 50 | 50 | 50 |
| New Tasks Addition Rate | 50% | 50% | 50% | 50% |
| Number of New Tasks | 2 | 2 | 2 | 2 |
| New Workers Addition Rate | 50% | 50% | 50% | 50% |
| Number of New Workers | 1 | 1 | 1 | 1 |

*Table 2 – Experiment 1 simulation parameters*

The experiment had the following results:

1. In simulation 1, when the task difficulty value was low, workers tended to execute tasks faster (Figure 4a), because they had higher skill values compared with the task difficulty level. In addition, as the reward value was also low, the workers' motivation tended to decrease (Figure 4b) and the resulting number of workers in the environment also decreased (Figure 4a). The combination of tasks with low difficulty and reward levels contributed to a short simulation time (around 300 ticks).

2. In simulation 2, when the task difficulty value was high, workers with lower skills could not find many tasks to execute. In addition, as the reward was low, the motivation tended to decrease more rapidly (Figure 5b), making workers with lower skills leave the execution environment sooner. Albeit new tasks and workers were being added to the environment with the same addition rate as before, as workers with lower skills left faster, harder tasks took more time to be executed because they had to wait for workers with higher skill levels to enter the environment and execute them (Figure 5a), but the lower rewards made them leave the environment as well; for that reason, the simulation had a longer simulation time (around 1000 ticks).

3. In simulation 3, when the task difficulty value was low, workers tended to execute tasks very fast (Figure 6a), as in simulation 1. However, as the reward value was higher, the workers' motivation tended to increase more rapidly (Figure 6b). This combination caused motivated workers to remain in the environment while new workers were being added, which explains why the number of workers kept increasing (Figure 6a) and the simulation time was shorter (around 70 ticks).

4. In simulation 4, although the task difficulty value was high, the task reward was also high, which led to more skilled workers remaining in the environment while new workers were being added (Figure 7a). More skilled workers in the system caused tasks to be executed in a shorter simulation time (around 350 ticks).

*Figure 4 – Graphs from experiment 1, simulation 1*

*Figure 5 – Graphs from experiment 1, simulation 2*

*Figure 6 – Graphs from experiment 1, simulation 3*

*Figure 7 – Graphs from experiment 1, simulation 4*

*(Figures 4 to 7 not included in this conversion; see the original PDF)*

### 4.2 Experiment 2 – Execution of Unpaid Tasks

The objective was to identify if there were significant changes in the number of tasks to be executed or in the number of workers executing tasks during the simulations when the parameter of task reward was always zero, but the parameter of task difficulty changed. The parameters set for the experiment were (Table 3):

| Parameter | Simulation 1 | Simulation 2 |
|---|---|---|
| Task Maximum Reward | 0 | 0 |
| Task Maximum Difficulty | 5 | 100 |
| Initial Number of Workers | 50 | 50 |
| Initial Number of Tasks | 50 | 50 |
| New Tasks Addition Rate[^4] | 100% | 100% |
| Number of New Tasks | 2 | 2 |
| New Workers Addition Rate[^4] | 50% | 50% |
| Number of New Workers | 1 | 1 |
| Max Simulation Ticks | 0 to 8000 | 8001 to 16000 |

*Table 3 – Experiment 2 simulation parameters*

[^4]: The addition rate indicates the percentage of chance that a new task or new worker will be created in each tick.

The experiment had the following results:

1. First, in simulation 1 of experiment 1, when the task reward and difficulty values were low, workers tended to execute the tasks relatively fast because of their easiness (Figure 4a). However, as workers were practically not being rewarded, their motivation level dropped and they started to leave the environment. It must be highlighted that, during the simulation, both workers and tasks were set to have constant addition rates (for every 1 tick, 2 tasks were created with 100% chance of occurrence), which granted that all new tasks with different difficulty values ended up being eventually executed by the new workers with varying levels of skill (that is why in simulation 1 of experiment 1 we saw an increase of workers and a decrease of tasks around 150 ticks, as seen in Figure 4). However, it was necessary to increase the time of simulation 1 of experiment 2 to observe what could happen with longer task execution periods, which is why 2 tasks were being created for each tick (to guarantee that the environment would always have tasks to be executed) and the maximum simulation ticks were set to 8000 and then to 16000.

2. Then, in simulation 1 of experiment 2, when the tasks reward was zero, and the difficulty was low, we set the simulation to occur from 0 to 8000 ticks (Figure 8a). The graph shows a very irregular workers' curve indicating that many workers were leaving and entering the system, albeit all tasks were being executed (including the ones with no reward). The no reward condition is what caused the high workers turnover (depicted as the irregular workers' curve) because workers were not being rewarded and, consequently, they did not have enough motivation to stay in the environment.

   *Figure 8 – Graphs from experiment 2, simulations 1 and 2* *(figure not included in this conversion)*

3. Finally, in simulation 2 of experiment 2, when the tasks reward was zero, and the difficulty was high, the simulation was set to occur from 8001 to 16000 ticks (Figure 8a). The graph shows an irregular workers' curve indicating that much more workers were leaving and entering the system, albeit all tasks were being executed. A higher task difficulty increased the workers' turnover and increased the time in which tasks had to wait to be executed by workers with higher skills.

## 5 Discussion on Experimental Results

By executing experiment 1 and revisiting RQ1, Netcrowd provided the following insights on workers retention and tasks execution time:

- Tasks with low difficulty and rewards values tended to be executed relatively faster by workers with lower skills values but lead to lower averages of worker motivation values.
- Tasks with high difficulty and low rewards values took longer to be executed because it was necessary to wait longer for skilled workers to enter in the environment and execute the tasks with high difficulty values that were left. Due to the tasks high difficulty and low reward values, a high turnover of workers (i.e., the rate in which workers enter and leave the environment) might occur (that is why the graph has a less smooth curve).
- Tasks with low difficulty and high rewards values tended to be executed faster because more workers with high or low skill levels tended to stay longer in the environment since the tasks were easy and the high reward kept them motivated to stay in the environment.
- Tasks with higher difficulty and rewards values tended to be executed relatively faster because more workers with high or low skill levels tended to stay longer in the environment since the high reward kept them motivated to stay in the environment.

By executing experiment 2 and revisiting RQ2, Netcrowd provided the following insights on the execution of unpaid tasks:

- Tasks with no reward will be executed eventually, no matter their difficulty levels if new workers keep continually being added to the crowdsourcing environment.
- Tasks with no reward will be executed eventually; however, the workers turnover will be higher because they will not be motivated to stay in the environment.

The workers' behavioral results for retention and motivation were consistent with data presented by other researchers; i.e., changes in the tasks' reward and difficulty values resulted in an immediate change in the workers' motivation and retention in the execution environment. However, the simplicity of the ABM used in this work could not lead to satisfactory conclusions regarding the workers' gain of knowledge because all graphs presented similar values for the workers' skill. Therefore, future investigations regarding the workers' skills using other algorithms should be considered to evaluate this variable better.

Considering the experiments' repeatability, the attribution of random values for the workers' and tasks' attributes (including patch coordinates) can be controlled in NetLogo by setting a random seed at the beginning of every simulation; however, finding a reasonable seed value was hard because this particular tool does not provide built-in functionalities to evaluate the suitability of the seed that will be used for carrying out the experiments. Thus, we recommend studies on how to improve the experiments' repeatability to avoid biased results.

## 6 Conclusion and Future Works

The study of the workers behavior when using crowdsourcing platforms is important because this type of business model has the power to channel the creative (or idle) work efforts of thousands of users scattered on the Internet towards the realization of collective works or problem-solving tasks that will bring concrete results to society, either by its outcomes or by its economic return.

The objective of this paper was to demonstrate that studies of the basic principles ruling the dynamics of task execution in microtask crowdsourcing platforms could be initiated by using an agent-based simulation tool that did not require advanced programming knowledge. In fact, the modeling and simulation implementation used in this work took, approximately, 40 hours (time necessary to learn the NetLogo language, implementing it, and performing tests).

The experiments and simulations that were conducted helped to acquire some insights into the basic principles that rule the dynamics of workers tasks execution. It was verified that changes in the tasks reward and difficulty values resulted in an immediate change in the workers' motivation and retention in the execution environment. We recommend that future works using the same model improve the experiments regarding the workers' skills since it was not possible to infer information on this specific attribute.

It was also verified that the use of MABS for simulating a microtask crowdsourcing environment was useful to confirm that an implementation of workers' simple behavioral rules (according to their specific stages of life in the environment) made it possible to investigate the workers' autonomous decision-making capabilities during the execution of tasks, despite the workers' and tasks' heterogeneity.

Although NetLogo is an excellent tool for educational purposes and for initiating studies on MABS with reactive agents, we recommend to experienced researchers the modeling and implementation of crowdsourcing environments using cognitive agents together with tools such as JaCaMo (an open source framework for multiagent programming that combines technologies for programming agents, artifacts and multi-agent organizations). The main benefits of moving this step forward lie in the possibility of using other resources that are not limited by the use of reactive agents, such as the possibility to implement agent communications, agents' coalitions, and perfecting the tasks' attributes (or environment artifacts) to analyze the workers' behavior on crowdsourcing platforms.

## 7 Bibliography

Abar, S., Theodoropoulos, G. K., Lemarinier, P., & O'Hare, G. M. P. (2017). Agent Based Modelling and Simulation tools: A review of the state-of-art software. *Computer Science Review, 24*, 13–33. http://doi.org/10.1016/j.cosrev.2017.03.001

Aris, H., & Din, M. M. (2016). Crowdsourcing evolution: Towards a taxonomy of crowdsourcing initiatives. In *2016 IEEE International Conference on Pervasive Computing and Communication Workshops, PerCom Workshops 2016* (pp. 1–6). IEEE. http://doi.org/10.1109/PERCOMW.2016.7457122

Avegliano, P. B. (2008). *Simulação da formação de parcerias entre agentes baseadas no conceito de reputação* (Master's Dissertation). Universidade de São Paulo.

Buecheler, T., Lonigro, R., Füchslin, R., & Pfeifer, R. (2011). Modeling and Simulating Crowdsourcing as a Complex Biological System: Human Crowds Manifesting Collective Intelligence on the Internet. *ECAL 2011. The Eleventh European Conference on the Synthesis and Simulation of Living Systems*, 109–116. Retrieved from http://mitp-web2.mit.edu/sites/default/files/titles/alife/0262297140chap20.pdf

Cheng, J., Teevan, J., Iqbal, S. T., & Bernstein, M. S. (2015). Break It Down: A Comparison of Macro- and Microtasks. In *Proceedings of SIGCHI Conference on Human Factors in Computing (CHI'15)* (pp. 4061–4064). Seoul, Korea: ACM New York. http://doi.org/10.1145/2702123.2702146

Chittilappilly, A. I., Chen, L., & Amer-Yahia, S. (2016). A Survey of General-Purpose Crowdsourcing Techniques. *IEEE Transactions on Knowledge and Data Engineering, 28*(9), 2246–2266. http://doi.org/10.1109/TKDE.2016.2555805

Davidsson, P. (2000). Multi agent based simulation: Beyond social simulation. *Lecture Notes in Computer Science*. Boston, MA, USA: Springer. http://doi.org/10.1007/3-540-44561-7

Difallah, D. E., Catasta, M., Demartini, G., & Cudré-Mauroux, P. (2014). Scaling-up the Crowd: Micro-Task Pricing Schemes for Worker Retention and Latency Improvement. In *Proceeding of the 2nd AAAI Conf. on Human Comput. and Crowdsourcing (HCOMP)* (pp. 50–58). Pittsburgh, Pennsylvania, USA: AAAI Press. http://doi.org/10.13140/2.1.3692.8649

Difallah, D. E., Catasta, M., Demartini, G., Ipeirotis, P. G., & Cudré-Mauroux, P. (2015). The Dynamics of Micro-Task Crowdsourcing Categories and Subject Descriptors. *Proceedings of the 24th International Conference on World Wide Web*, 238–247. http://doi.org/10.1145/2736277.2741685

Doan, A., Ramakrishnan, R., & Halevy, A. Y. (2011). Crowdsourcing systems on the World-Wide Web. *Communications of the ACM, 54*(4), 86–96. http://doi.org/10.1145/1924421.1924442

Estellés-Arolas, E., & González-Ladrón-De-Guevara, F. (2012). Towards an integrated crowdsourcing definition. *Journal of Information Science, 38*(2), 189–200. http://doi.org/10.1177/0165551512437638

Gadiraju, U., & Dietze, S. (2017). Improving learning through achievement priming in crowdsourced information finding microtasks. In *Proceedings of the Seventh International Learning Analytics & Knowledge Conference* (pp. 105–114). New York, NY, USA: ACM. http://doi.org/10.1145/3027385.3027402

Hosseini, M., Shahri, A., Phalp, K., & Ali, R. (2015). Recommendations on adapting crowdsourcing to problem types. In *Proceedings - International Conference on Research Challenges in Information Science* (Vol. 2015–June, pp. 423–433). http://doi.org/10.1109/RCIS.2015.7128904

Howe, J. (2006). The Rise of Crowdsourcing. Retrieved March 25, 2019, from https://www.wired.com/2006/06/crowds/

Jiang, J., An, B., Jiang, Y., Lin, D., Bu, Z., Cao, J., & Hao, Z. (2018). Understanding Crowdsourcing Systems from a Multiagent Perspective and Approach. *ACM Transactions on Autonomous and Adaptive Systems, 13*(2), 1–32. http://doi.org/10.1145/3226028

Jiang, L., Wagner, C., & Nardi, B. (2015). Not Just in it for the Money: A Qualitative Investigation of Workers' Perceived Benefits of Micro-task Crowdsourcing. *Proceedings of the Annual Hawaii International Conference on System Sciences, 2015–March*, 773–782. http://doi.org/10.1109/HICSS.2015.98

Kavaliova, M., Virjee, F., Maehle, N., & Kleppe, I. A. (2016). Crowdsourcing innovation and product development: Gamification as a motivational driver. *Cogent Business and Management, 3*(1), 1–18. http://doi.org/10.1080/23311975.2015.1128132

Machado, L., Prikladnicki, R., Meneguzzi, F., de Souza, C. R. B., & Carmel, E. (2016). Task allocation for crowdsourcing using AI planning, 36–40. http://doi.org/10.1145/2897659.2897666

Marik, V., & McFarlane, D. (2005). Industrial Adoption of Agent-Based. *IEEE Intelligent Systems*, (February), 27–35. http://doi.org/10.1109/MIS.2005.11

Martins, T. C. M., Zambalde, A. L., & Bermejo, P. H. de S. (2019). Crowdsourcing aimed at value innovation. In *Proceedings of the 52nd Hawaii International Conference on System Sciences* (Vol. 6, pp. 2089–2098). https://doi.org/10.24251/HICSS.2019.254

Pilourdault, J., Amer-Yahia, S., Lee, D., & Roy, S. B. (2017). Motivation-Aware Task Assignment in Crowdsourcing. In *Proceedings of the 20th International Conference on Extending Database Technology (EDBT)* (pp. 246–257). Venice, Italy: Open Proceedings. http://doi.org/http://dx.doi.org/10.5441/002/edbt.2017.23

Scekic, O., Dorn, C., & Dustdar, S. (2013). Simulation-based modeling and evaluation of incentive schemes in crowdsourcing environments. *Lecture Notes in Computer Science (Including Subseries Lecture Notes in Artificial Intelligence and Lecture Notes in Bioinformatics), 8185 LNCS*, 167–184. http://doi.org/10.1007/978-3-642-41030-7_11

Tisue, S., & Wilensky, U. (2004). NetLogo: A simple environment for modeling complexity. *Proceedings of the International Conference on Complex Systems*, 1–10. Retrieved from http://citeseerx.ist.psu.edu/viewdoc/summary?doi=10.1.1.170.3719

Tunio, M. Z., Luo, H., Wang, C., Zhao, F., Shao, W., & Pathan, Z. H. (2018). Crowdsourcing software development: Task assignment using PDDL artificial intelligence planning. *Journal of Information Processing Systems, 14*(1), 129–139. http://doi.org/10.3745/JIPS.04.0055

Woodcock, J., Greenhill, A., Holmes, K., Graham, G., Cox, J., Oh, E. Y., & Masters, K. (2017). Crowdsourcing Citizen Science: Exploring Tensions Between Paid Professionals and Users. *Journal of Peer Production*, (10), 1–10.

Wooldridge, M. (2009). *An Introduction to MultiAgent Systems* (2nd ed.). Chichester, United Kingdom: John Wiley & Sons Ltd.

Zou, G., Gil, A., & Tharayil, M. (2014). An agent-based model for crowdsourcing systems. *Proceedings of the 2014 Winter Simulation Conference*, January, 407–418. http://doi.org/10.1109/WSC.2014.7019907
