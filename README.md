# Clone.Robotics
An Clone Aı Exıı Hacky for LLm for Improving Proto Clone"s Arm bionic

<div align="center">

```
   ____ _     ___  _   _ _____   ____   ___  ____   ___ _____ ___ ____ ____
  / ___| |   / _ \| \ | | ____| |  _ \ / _ \| __ ) / _ \_   _|_ _/ ___/ ___|
 | |   | |  | | | |  \| |  _|   | |_) | | | |  _ \| | | || |  | | |   \___ \
 | |___| |__| |_| | |\  | |___  |  _ <| |_| | |_) | |_| || |  | | |___ ___) |
  \____|_____\___/|_| \_|_____| |_| \_\\___/|____/ \___/ |_| |___\____|____/
```

# 🦾 CLONE ROBOTICS 🦾
### ⚡ A Custom LLM That Teaches a Robotic Arm to Move Like It Means It ⚡

<img width="545" height="768" alt="817c9bec-d840-40ca-bafe-96ed40d5f8db" src="https://github.com/user-attachments/assets/a168dc94-5975-4076-ad70-ad43f35a5758" />


![Event](https://img.shields.io/badge/Event-Clone.Ai%20Robotics%20Event-blueviolet?style=for-the-badge&logo=probot)
![Venue](https://img.shields.io/badge/Venue-Chase%20Centre%2C%20USA-orange?style=for-the-badge&logo=googlemaps)
![Type](https://img.shields.io/badge/Type-Hackathon-red?style=for-the-badge&logo=devpost)
![Domain](https://img.shields.io/badge/Domain-Robotics%20%2B%20LLM-00d4ff?style=for-the-badge&logo=ros)
![Status](https://img.shields.io/badge/Status-Hacking%20Live-brightgreen?style=for-the-badge)

**🧠 Language → 🔧 Mechatronics → 🤖 Motion**

</div>

---

## 🌌 The Vision

```
        ┌─────────────┐
        │  "Pick up   │
        │  the cup    │        🧠 Custom LLM
        │  gently."   │   ───▶  understands intent,
        └─────────────┘         physics & joint limits
                                      │
                                      ▼
                         ⚙️ Motor commands, in real time
                                      │
                                      ▼
                                🦾 Fluent motion
```

Most robot arms follow scripts. **Ours listens.** 🎧

We're building a **custom large language model** purpose-trained for the mechatronics of the **Clone.Ai robotic arm**, so natural language turns into smooth, coordinated, hardware-aware movement. No stiff, jerky, hard-coded routines. Just **fluent** motion. 🌊

---

## 🦾 Meet the Arm

```
                      ___
                     /   \     ← 🤏 End effector / gripper
                    |  o  |
                     \___/
                       ║
                       ║       ← 💪 Forearm actuators
                   ╔═══╩═══╗
                   ║ JOINT ║   ← 🔩 Wrist joint
                   ╚═══╦═══╝
                       ║
                       ║       ← 💪 Upper arm
                       ║
                   ╔═══╩═══╗
                   ║ JOINT ║   ← 🔩 Elbow joint
                   ╚═══╦═══╝
                       ║
                  ┌────╨────┐
                  │  BASE   │  ← 🧱 Rotating base
                  └─────────┘
```
# Snap Shots

<img width="736" height="912" alt="b56e50ac-033a-4564-95db-28b44c74b53e" src="https://github.com/user-attachments/assets/ffbd1b06-b29a-429c-9f7b-0fb010a42a21" />



https://github.com/user-attachments/assets/602b39a6-8e28-4bdf-9d47-ff010fff2adb

# Clone Working Bionics With Our Custom LLm

<img width="1080" height="1080" alt="IMG-20261114-WA0009 jpg" src="https://github.com/user-attachments/assets/15d03425-4927-4342-9287-cf5051b0ecbe" />

<img width="1080" height="1080" alt="IMG-20261114-WA0007 jpg" src="https://github.com/user-attachments/assets/db6f7d2f-3f08-47d4-a728-c546f81faad4" />

<img width="1080" height="608" alt="IMG-20261114-WA0008 jpg" src="https://github.com/user-attachments/assets/d3f56a46-b29d-41cd-a856-a3d80537e848" />


https://github.com/user-attachments/assets/c877d14c-799a-4ceb-b6ea-41eeaf49b9f1


---

## 🧬 Architecture

```
 ┌──────────────┐     ┌──────────────────┐     ┌────────────────────┐
 │ 🗣️ Human     │────▶│ 🧠 Custom LLM    │────▶│ 🧩 Action Planner  │
 │  Instruction │     │ (Mechatronics-   │     │  (task → sub-steps)│
 └──────────────┘     │  aware)          │     └─────────┬──────────┘
                      └──────────────────┘               │
                                                         ▼
 ┌──────────────┐     ┌──────────────────┐     ┌────────────────────┐
 │ 🦾 Clone.Ai  │◀────│ ⚙️ Motor / Servo │◀────│ 📐 Kinematics &    │
 │  Robotic Arm │     │  Controller      │     │  Safety Layer      │
 └──────┬───────┘     └──────────────────┘     └────────────────────┘
        │
        └──── 📡 Sensor feedback loop ───▶ back into the LLM 🔁
```

# Our Working Prototype With Cluster LLm



https://github.com/user-attachments/assets/4b12c846-5f91-4316-bbec-a449a5d4baef

<img width="1080" height="1080" alt="IMG-20261114-WA0007 jpg" src="https://github.com/user-attachments/assets/2308cf1e-a17c-4742-bfe3-2bfcd8452685" /> 

<img width="1080" height="1080" alt="IMG-20261114-WA0009 jpg" src="https://github.com/user-attachments/assets/833efe9c-eaf6-4154-9133-4f1be15e1c39" /> 

<img width="580" height="795" alt="IMG-20261114-WA0006 jpg" src="https://github.com/user-attachments/assets/1fe8b0a6-9a9f-4ca4-ac14-cffbf42697fe" />




# Snap Of Human Test Case

<img width="480" height="360" alt="WhatsApp Image 2026-11-26 at 3 14 47 PM" src="https://github.com/user-attachments/assets/09abb3e7-903e-4f89-8fcf-81889f583f67" />




| Layer | Role | Emoji |
|-------|------|:-----:|
| **Language Understanding** | Parses intent from natural language | 🗣️ |
| **Custom LLM** | Mechatronics-tuned reasoning | 🧠 |
| **Action Planner** | Breaks tasks into motion primitives | 🧩 |
| **Kinematics + Safety** | Joint limits, collision checks | 📐 |
| **Controller** | Drives motors and actuators | ⚙️ |
| **Feedback Loop** | Sensors correct the next move | 📡 |

---

## ✨ Features

- 🧠 **Custom-trained LLM** tailored to arm mechatronics
- 🌊 **Fluent, smooth motion** instead of scripted, robotic movement
- 🗣️ **Natural language control**, just tell the arm what to do
- 🔁 **Closed-loop feedback** so the arm adapts as it moves
- 🛡️ **Safety-first layer** guarding joint limits and unsafe commands
- ⚡ **Built at hackathon speed**, ideas to hardware in hours

---

## 🧰 Tech Stack

![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)
![PyTorch](https://img.shields.io/badge/PyTorch-EE4C2C?style=flat-square&logo=pytorch&logoColor=white)
![Transformers](https://img.shields.io/badge/🤗%20Transformers-FFD21E?style=flat-square)
![ROS](https://img.shields.io/badge/ROS-22314E?style=flat-square&logo=ros&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=flat-square&logo=git&logoColor=white)

> 🔧 *Adjust badges to match the stack you actually ship.*

---

## 🚀 Getting Started

```bash
# 1️⃣ Clone the repo
git clone https://github.com/<your-org>/clone-robotics.git
cd clone-robotics

# 2️⃣ Create environment
python -m venv .venv && source .venv/bin/activate

# 3️⃣ Install dependencies
pip install -r requirements.txt

# 4️⃣ Run the demo 🦾
python main.py --prompt "Pick up the cup gently"
```

---

## 📁 Project Structure

```
clone-robotics/
├── 🧠 llm/            # Custom LLM training & inference
├── 🧩 planner/        # Task → motion primitives
├── 📐 kinematics/     # IK/FK, joint limits, safety
├── ⚙️ controller/     # Motor & servo interface
├── 📡 sensors/        # Feedback processing
├── 🧪 tests/          # Unit & integration tests
└── 📄 README.md       # You are here 👋
```

---

## 🎪 Event Details

| | |
|---|---|
| 🏆 **Event** | Clone.Ai Robotics Event |
| 📍 **Location** | Chase Centre, USA 🇺🇸 |
| 🤖 **Hardware** | Clone.Ai Robotic Arm |
| 🎯 **Goal** | Custom LLM for fluent arm mechatronics |

---

## 👥 Contributors

<div align="center">

| 🧑‍💻 Hacker | 🔗 GitHub |
|:---:|:---:|
| **ScallicanIlly** | [@ScallicanIlly](https://github.com/ScallicanIlly) |
| **Yeezyuss** | [@Yeezyuss](https://github.com/Yeezyuss) |
| **BrockmanD** | [@BrockmanD](https://github.com/BrockmanD) |

</div>

---

## 🗺️ Roadmap

- [x] 🎯 Define arm mechatronics requirements
- [ ] 🧠 Fine-tune custom LLM on arm control data
- [ ] 🔗 Connect LLM to motor controller
- [ ] 🌊 Smooth-motion optimization
- [ ] 🛡️ Safety layer hardening
- [ ] 🎬 Live demo at Chase Centre

---

## 🤝 Contributing

1. 🍴 Fork the repo
2. 🌿 Create a branch: `git checkout -b feature/cool-thing`
3. 💾 Commit: `git commit -m "Add cool thing"`
4. 📤 Push and open a Pull Request

---

<div align="center">

```
   ╔══════════════════════════════════════════╗
   ║  BUILT WITH ☕ + 💻 + 🤖 AT CHASE CENTRE  ║
   ╚══════════════════════════════════════════╝
```

### ⭐ Star this repo if you believe robots should understand us! ⭐

# Clone AscII MappingS

ROBOT ARM
             |
             |
        \    |    /
         \   |   /
          \  |  /
           \ | /
            \|/
             O
            / \
           /   \

+---------------------------+
| TABLE                     |
|                           |
|       ███                 |
|      ████   CUP           |
|            ( O )          |
|                           |
|              BOX         |
|             ████          |
+---------------------------+


WORLD:
ARM = (4,8)
CUP = (12,6)
BOX = (20,7)

CUP:
  position = (12,6)
  height = 8cm
  graspable = TRUE

BOX:
  position = (20,7)
  obstacle = TRUE

TARGET:
  (25,10)


  Goal: Pick up CUP

1. Move arm toward CUP
2. Avoid BOX
3. Lower gripper
4. Close fingers
5. Lift CUP
6. Move to TARGET
7. Release

AI BRAIN
                   │
             ┌─────┴─────┐
             │           │
        WORLD MODEL    MEMORY
             │
       ASCII / JSON
             │
        ACTION PLANNER
             │
        ┌────┴────┐
        │         │
     GRASP      MOTION
     PLAN       PLAN
        │         │
        └────┬────┘
             │
       ROBOT CONTROLLER
             │
       ┌─────┴─────┐
       │           │
    Simulation   Physical Arm


    1920 × 1080 RGB image
≈ 2 million pixels

...............A........
................|.......
.............../........
................/.......
.........C..............
................BOX.....


ASCII-Robot Brain

┌───────────────┐
                 │     CAMERA    │
                 └───────┬───────┘
                         ↓
                 ┌───────────────┐
                 │ COMPUTER      │
                 │ VISION        │
                 └───────┬───────┘
                         ↓
                 ┌───────────────┐
                 │ ASCII WORLD   │
                 │ REPRESENTATION│
                 └───────┬───────┘
                         ↓
                 ┌───────────────┐
                 │ ROBOT LLM     │
                 │               │
                 │ Understand    │
                 │ Plan          │
                 │ Reason        │
                 └───────┬───────┘
                         ↓
                 ┌───────────────┐
                 │ MOTION PLANNER│
                 └───────┬───────┘
                         ↓
                 ┌───────────────┐
                 │ PYBULLET /    │
                 │ MUJOCO        │
                 └───────────────┘



    ## 🔗 Quick Links

| Platform | Description | Link |
|----------|-------------|------|
| **Website** | Project homepage and media | [openarm.dev](https://openarm.dev) |
| **Documentation** | Complete technical guides | [docs.openarm.dev](https://docs.openarm.dev) |
| **Discord** | Community discussions | [Join Discord](https://discord.gg/FsZaZ4z3We) |
| **Contact** | Direct communication | [openarm@enactic.ai](mailto:openarm@enactic.ai) |

## 📁 Repositories

Arm support: ◯ supported · △ adaptation and test needed · ◌ work in progress - incompatible

### Core

| Repository | Documentation | License | 1.0 | 2.0 | Description |
|------------|---------------|---------|:---:|:---:|-------------|
| **[openarm_hardware](https://github.com/enactic/openarm_hardware)** | [Docs](https://docs.openarm.dev/hardware) | [CERN-OHL-S-2.0](https://github.com/enactic/openarm_hardware/blob/main/LICENSE.txt) | ◯ | ◯ | CAD, STL and BOM for OpenArm, Cell and KER |
| **[openarm_description](https://github.com/enactic/openarm_description)** | [Docs](https://docs.openarm.dev/api-reference/description) | [Apache-2.0](https://github.com/enactic/openarm_description/blob/main/LICENSE.txt) | ◯ | ◯ | URDF/xacro robot description |
| **[openarm_can](https://github.com/enactic/openarm_can)** | [Docs](https://docs.openarm.dev/api-reference/can/) | [Apache-2.0](https://github.com/enactic/openarm_can/blob/main/LICENSE.txt) | ◯ | ◯ | CAN motor control library and CLI |
| **[openarm_ros2](https://github.com/enactic/openarm_ros2)** | [Docs](https://docs.openarm.dev/api-reference/ros2/install) | [Apache-2.0](https://github.com/enactic/openarm_ros2/blob/main/LICENSE) | ◯ | ◯ | ros2_control and MoveIt packages |
| **[openarm_mujoco](https://github.com/enactic/openarm_mujoco)** | [Docs](https://docs.openarm.dev/simulation/mujoco) | [Apache-2.0](https://github.com/enactic/openarm_mujoco/blob/master/LICENSE) | ◯ | ◯ | MuJoCo models, including the Cell scene |
| **[openarm_isaac_lab](https://github.com/enactic/openarm_isaac_lab)** | [Docs](https://docs.openarm.dev/simulation/isaac-lab) | [Apache-2.0](https://github.com/enactic/openarm_isaac_lab/blob/main/LICENSE.txt) | ◯ | ◌ | Isaac Lab environments and RL tasks |
| **[openarm_dataset](https://github.com/enactic/openarm_dataset)** | [Docs](https://docs.openarm.dev/dataset/) | [Apache-2.0](https://github.com/enactic/openarm_dataset/blob/main/LICENSE.txt) | ◯ | ◯ | Dataset format, Python API, LeRobot conversion |
| **[openarm_teleop](https://github.com/enactic/openarm_teleop)** | [Docs](https://docs.openarm.dev/teleop/) | [Apache-2.0](https://github.com/enactic/openarm_teleop/blob/main/LICENSE.txt) | ◯ | △ | Leader-follower teleoperation (1.0); for 2.0 see dora-rs below |

### dora-rs: teleoperation, data collection, inference

The [tutorial](https://docs.openarm.dev/tutorial/setup) runs on [dora-rs](https://dora-rs.ai/). Each `dora-openarm-*` repository is one node; a dataflow YAML wires nodes together and `dora run` starts the application. Swap nodes to go between real arms and MuJoCo, or between KER and VR. `openarm_ros2` is an independent stack on `openarm_can`; `dora-openarm-ros2` bridges the two.

| Repository | Documentation | License | 1.0 | 2.0 | Description |
|------------|---------------|---------|:---:|:---:|-------------|
| **[dora-openarm-data-collection](https://github.com/enactic/dora-openarm-data-collection)** | [Tutorial](https://docs.openarm.dev/tutorial/data-collection-webxr) | [Apache-2.0](https://github.com/enactic/dora-openarm-data-collection/blob/main/LICENSE) | △ | ◯ | Dataflows: KER / VR / WebXR, real or MuJoCo |
| **[dora-openarm-evaluation](https://github.com/enactic/dora-openarm-evaluation)** | [Tutorial](https://docs.openarm.dev/tutorial/inference) | [Apache-2.0](https://github.com/enactic/dora-openarm-evaluation/blob/main/LICENSE) | △ | ◯ | Dataflows: policy inference and evaluation |
| **[dora-openarm-\*](https://github.com/orgs/enactic/repositories?q=dora-openarm)** | [Docs](https://docs.openarm.dev/api-reference/dora) | Apache-2.0 | △ | ◯ | Nodes: arm, KER, VR, WebXR, kinematics, MuJoCo, observer, ROS 2, ... |

### OpenArm KER

A motorless leader arm with the same kinematics as OpenArm 2.0, used in the [KER tutorial](https://docs.openarm.dev/tutorial/data-collection-ker). CAD is in `openarm_hardware`.

| Repository | Documentation | License | 1.0 | 2.0 | Description |
|------------|---------------|---------|:---:|:---:|-------------|
| **[openarm_ker](https://github.com/enactic/openarm_ker)** | [Docs](https://docs.openarm.dev/hardware/openarm-ker/general) | [Apache-2.0](https://github.com/enactic/openarm_ker/blob/main/LICENSE.txt) | – | ◯ | PC-side library and CLI |
| **[openarm_ker_firmware](https://github.com/enactic/openarm_ker_firmware)** | [Docs](https://docs.openarm.dev/hardware/openarm-ker/encoder-module) | [Apache-2.0](https://github.com/enactic/openarm_ker_firmware/blob/main/LICENSE.txt) | – | ◯ | Encoder and M5 display firmware |

## 📄 Code of Conduct

All participation in the OpenArm project is governed by our [Code of Conduct](CODE_OF_CONDUCT.md).             




**Made with ❤️ by ScallicanIlly • Yeezyuss • BrockmanD**

</div>
