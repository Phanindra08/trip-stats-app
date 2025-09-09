# 🚖 Trip Stats App

Welcome to the **Trip Stats App**!  
This project demonstrates a simple **two-container Docker stack**:  
- A **PostgreSQL database** preloaded with trip data with the help of [init.sql](./db/init.sql) file which is copied into the `docker-entrypoint-initdb.d` folder.  
- A **Python application** that connects to the database, runs queries, and computes statistics for the trip.  

## 🔧 Prerequisites

Before you start, make sure you have the appropriate tools installed on your system:

| 🛠 Tools            | 🔢 Version | 🔗 Link                                                                      |
|---------------------|------------|------------------------------------------------------------------------------|
| ☕ **Docker Desktop**          | `Latest`       | [DockerDesktop Download](https://docs.docker.com/desktop/#next-steps) |
| 🛠 **Chocolatey** | `Latest`   | Only if using Windows System                        |
| ** VS Code **     | `Latest`   | [VS Code Download](https://code.visualstudio.com/download) |
| ** Git **         | `Latest`   | [GIT Download](https://git-scm.com/downloads) | 

👉 Ensure port **5432** (Postgres default) is free before running the stack.

**🛠 Installing Chocolatey for Windows:** <br> <br>
Chocolatey is a package manager for Windows OS. It can be used to install the required softwares such as **make**, **VS Code** etc. 
Execute the below commands in **PowerShell** (as Administrator):
```sh
Get-ExecutionPolicy
```
If the above command shows Restricted then Execute the command: 
```sh
Set-ExecutionPolicy Bypass -Scope Process -Force
```
Now installing Chocolatey:
```sh
Set-ExecutionPolicy Bypass -Scope Process -Force; `
[System.Net.ServicePointManager]::SecurityProtocol = `
[System.Net.ServicePointManager]::SecurityProtocol -bor 3072; `
iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
```
Verify the installation of the software: 
```sh
choco -v
```

### ⚙️Installing Make
```sh
choco install make -y
```
Verify installation: 
```sh
make --version
```
---

## ⚙️ Running the Program

### Option 1: Using Make

```sh
make all 
```
The above helps in:

1. Stop any containers running.
2. Remove and create the `out\` folder.
3. Ensures we start with a fresh database.
3. Build the images if not present and start the containers.

### Option 2: Using Docker Compose

```sh
docker compose up --build
```

## Example Output:

The python code prints JSON output in the console:

```json
{
    "total_trips": 18,
    "avg_fare_by_city": [
        {"city": "Las Vegas", "avg_fare": 26.0},
        {"city": "Tallahassee", "avg_fare": 15.5},
        {"city": "Raleigh", "avg_fare": 12.75}
    ],
    "top_by_minutes": [
        {"city": "Los Angeles", "minutes": 28, "fare": 45.0},
        {"city": "Washington DC", "minutes": 30, "fare": 35.0},
        {"city": "Las Vegas", "minutes": 16,"fare": 32.0}
    ]
}
```

The JSON output is also saved in the [summary.json](./out/summary.json) file. 

## 🔧Troubleshooting

- **Error: `failed to read the dockerfile`**  
  → Ensure `db/Dockerfile` and `Dockerfile` in the root folder exists.  

- **App says "Waiting for database..."**  
  → The App retries connection once the DB is healthy.  

- **Port conflict on 5432**  
  → Map the DB to a different host port in `compose.yml` file.  

- **No `summary.json` generated**  
  → Ensure `out/` folder exists.

## 📝 Reflection and Improvements

**I have learned:**
- How to use POSTGRE image and containerize it.
- How to create an image from the code written and containerize it.
- How the multiple containers in the docker communicate with each other

**Improvements:**
- Introducing logging in the code and handling error handling in a better way.
- By using Single Responsibility principle in the code, we can create one function for each of the functionalities.
- By writing the default DB values and queries in the environment variables and retrieving those value using the environment variables in the code.