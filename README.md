# 🐍 Conda (Miniconda) Installation on Linux

This repository provides a **fully automated shell script** to install and configure **Miniconda (Conda)** on Linux systems.

It is designed to be:
- ✅ Reproducible
- ✅ Safe to rerun
- ✅ GitHub / CI friendly
- ✅ Suitable for AI, Embedded, Robotics, and General Python development

---

## 📌 What This Script Does

✔ Detects system architecture (x86_64 / ARM64)  
✔ Downloads the correct Miniconda installer  
✔ Installs Miniconda silently  
✔ Initializes Conda for new terminals  
✔ Fixes common “conda not found” issues  
✔ Disables base auto-activation (recommended)  
✔ Activates Conda inside the script for verification  

---

## 📁 Repository Structure

```text
.
├── install_conda.sh
└── README.md
```

---

## 🧠 What Is Conda?

Conda is an environment and package manager that allows you to:
- Manage multiple Python versions
- Isolate dependencies
- Easily install AI / ML / scientific packages
- Avoid system Python conflicts

We use **Miniconda**, a lightweight version of Anaconda.

---

## 🖥️ Supported Systems

- Linux (Ubuntu, Debian, Arch, Fedora, etc.)
- Architectures:
  - `x86_64` (PC / Laptop)
  - `aarch64` (Raspberry Pi / ARM boards)

---

## 🚀 Installation Steps

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/<your-username>/<your-repo>.git
cd <your-repo>
```

---

### 2️⃣ Make the Script Executable

```bash
chmod +x install_conda.sh
```

---

### 3️⃣ Run the Installer

```bash
./install_conda.sh
```

---

## 🔄 After Installation (IMPORTANT)

Open a **new terminal**  
or run:

```bash
source ~/.bashrc
```

---

## ⚡ Activating Conda

```bash
conda activate base
```

Deactivate:
```bash
conda deactivate
```

---

## 🧪 Create a New Environment

```bash
conda create -n myenv python=3.11
conda activate myenv
```

---

## ⚙️ Configuration Notes

Disable base auto-activation:
```bash
conda config --set auto_activate false
```

---

## 🛠️ Common Issues

### `conda: command not found`
```bash
source ~/.bashrc
```

---

### Conda not active in new terminal
```bash
~/miniconda3/bin/conda init bash
source ~/.bashrc
```

---

## 🧼 Uninstall

```bash
rm -rf ~/miniconda3
sed -i '/conda initialize/,/<<< conda initialize <<</d' ~/.bashrc
```

---

## 📜 License

MIT License
