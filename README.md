# DevOps Fresher Assessment (o2h)

This repository contains the complete deliverables for the **o2h DevOps Engineer Fresher Assessment**. It includes a containerized Node.js Express application, Linux administration command documentation, a automated backup script, a CI/CD GitHub Actions workflow design, troubleshooting solutions, and answers to follow-up interview questions.

---

## Repository Structure

```
o2h-devops-assessment/
├── .github/
│   └── workflows/
│       └── workflow.yml        # GitHub Actions CI/CD workflow
├── README.md                   # Main documentation & QA (this file)
├── Dockerfile                  # Container definition for the Node.js application
├── Linux_Commands.md           # Answers for Linux administration task
├── script.sh                   # Bonus task backup bash script
├── index.js                    # Node.js application logic
├── package.json                # npm package configuration and scripts
├── workflow.yml                # CI/CD workflow copy (for submission rubric)
└── screenshots/                # Running container screenshots placeholder
```

---

## Getting Started

### 1. Run the Node.js Application Locally
Ensure you have [Node.js](https://nodejs.org/) installed:
```bash
# Install Express and dependency
npm install

# Start the application
npm start
```
The server will start on [http://localhost:3000](http://localhost:3000).

### 2. Containerize and Run with Docker
If you have [Docker](https://www.docker.com/) installed:
```bash
# Build the Docker image
docker build -t o2h-app .

# Run the container (mapping port 3000)
docker run -p 3000:3000 o2h-app
```
Access the running container at [http://localhost:3000](http://localhost:3000).

### 3. Run the Backup Script
To run the backup script:
```bash
# Grant execution permissions
chmod +x script.sh

# Run the script
./script.sh
```

---

## Task 1: Git Branching & Merging Steps

Here is the exact sequence of Git commands executed during the repository configuration:

1. **Initialize Git Repository**:
   ```bash
   git init
   ```
2. **Add Project Files and Initial Commit on main**:
   ```bash
   git add .
   git commit -m "feat: initial commit of o2h node app, dockerfile, workflow, and documents"
   ```
3. **Create and Switch to Feature Branch**:
   ```bash
   git checkout -b feature/homepage
   ```
4. **Make changes to README.md**:
   *(Edited README.md to add details)*
5. **Commit the Change on Feature Branch**:
   ```bash
   git add README.md
   git commit -m "docs: update README with project walkthrough and details"
   ```
6. **Merge the Feature Branch into main**:
   ```bash
   git checkout main
   git merge feature/homepage
   ```
7. **Push to Remote GitHub Repository**:
   ```bash
   git remote add origin <your-github-repo-url>
   git branch -M main
   git push -u origin main
   ```

---

## Task 5: Troubleshooting Scenario Answers

### Scenario 1: Docker container exits immediately after startup
#### 1. Possible Reasons
- **No Foreground Process**: Containers need an active, blocking foreground process (PID 1) to stay alive. If the command runs in the background or exits (e.g., launching a background daemon like `service apache2 start` without a blocking loop), the container terminates immediately.
- **Application Startup Failure / Crash**: The application crashed during startup due to code syntax errors, missing environment variables, port conflicts, database connection failures, or permission errors.
- **Invalid Entrypoint/CMD**: The command specified in `CMD` or `ENTRYPOINT` points to a file that does not exist or lacks run privileges.

#### 2. Debugging Steps
1. **Check Exit Status and Container ID**:
   ```bash
   docker ps -a
   ```
   *Look for the exited container's status code (e.g., `Exited (1)`).*
2. **Inspect Logs**:
   ```bash
   docker logs <container_id>
   ```
   *Review the stderr/stdout to find stack traces or error messages.*
3. **Run Interactively with Shell Override**:
   ```bash
   docker run -it <image_name> sh
   ```
   *Override the command to step inside the container and run the app manually (`node index.js`) to troubleshoot configurations.*
4. **Inspect Container Details**:
   ```bash
   docker inspect <container_id>
   ```
   *Check parameters, network settings, and volume mounts.*

---

### Scenario 2: Application works locally but not on server
#### 1. What to Check
- **Port Exposure & Firewalls**: Is port `3000` open in the server's local firewall (e.g. `ufw`, `iptables`) and security groups (e.g., AWS Security Group / VPC ACL)?
- **Environment Variables**: Are the production secrets/configs correctly injected on the server?
- **Host Binding**: Does the app listen to `0.0.0.0` (all interfaces) rather than only `127.0.0.1` (localhost)?
- **Server Resources**: Is the server running out of memory (OOM killer) or CPU?

#### 2. How to Identify the Issue
1. **Verify if App is Running**:
   Run `curl -v http://localhost:3000` inside the server. If it responds, the app is running locally on the server but blocked by external networks.
2. **Check Port Listeners**:
   ```bash
   netstat -tuln | grep 3000
   # or
   ss -tuln
   ```
   Ensure the service is bound to `0.0.0.0:3000` or `:::3000`, not `127.0.0.1:3000`.
3. **Analyze Application Logs**:
   View PM2, systemd (`journalctl -u my-app -f`), or Docker logs depending on how the application was deployed.
4. **Perform a Network Trace / Telnet test**:
   From a local machine, run `telnet <server_ip> 3000` or `nc -zv <server_ip> 3000` to verify connectivity across the internet.

---

## Interview Follow-up Q&A

### 1. Difference between Docker Image and Container?
- **Docker Image**: A read-only, immutable template containing the application code, runtime environment, libraries, and configurations. It acts as a blueprint.
- **Docker Container**: A runnable, isolated instance of a Docker image. It has a read-write layer on top of the image layers, representing the running process.

### 2. What is CI/CD?
- **CI (Continuous Integration)**: The practice of automating the integration of code changes from multiple contributors into a shared repository, running automatic builds, linters, and test suites to detect integration bugs early.
- **CD (Continuous Delivery / Deployment)**:
  - **Delivery**: Automatically packages the code and deploys it to staging, leaving the production release to a manual approval step.
  - **Deployment**: Automates the entire process, pushing code straight to production environments once it passes all tests.

### 3. What happens during `docker build`?
When you run `docker build`:
1. The **Docker client** sends the build context (files in the folder) to the **Docker daemon**.
2. The daemon processes instructions in the `Dockerfile` sequentially.
3. For each instruction, the daemon spins up a temporary container, executes the step, saves a read-only filesystem layer, commits the changes, and destroys the temporary container.
4. **Caching** is utilized: if an instruction and the preceding files haven't changed, the daemon reuses the cached layer to speed up the build.
5. The final output is a tagged image containing all computed layers.

### 4. Explain Git branching strategy.
A branching strategy defines rules for how development teams organize branches to parallelize work and maintain a stable main line:
- **Git Flow**: Uses a `main` branch (for production-ready code), a `develop` branch (for integration of features), `feature/*` branches (for development of new tasks), `release/*` branches (for preparing new releases), and `hotfix/*` branches (for fast production patches).
- **GitHub Flow**: A simpler flow using `main` for production, short-lived `feature/*` branches for changes, and Pull Requests to merge feature branches back to `main`.
- **Trunk-Based Development**: Developers merge small, frequent commits into a single central branch (`trunk` or `main`) to prevent merge conflicts and release frequently.

### 5. Difference between `CMD` and `ENTRYPOINT`?
- **ENTRYPOINT**: Configures the container to run as a specific executable. It defines the command that will *always* run when the container starts and cannot be easily overridden during `docker run` unless `--entrypoint` is explicitly specified.
- **CMD**: Defines the default command or arguments. If `ENTRYPOINT` is defined, `CMD` acts as default arguments passed to `ENTRYPOINT`. If no `ENTRYPOINT` is set, `CMD` is the command executed. `CMD` is easily overridden by passing arguments at the end of `docker run`.

### 6. What is Infrastructure as Code (IaC)?
IaC is the practice of managing and provisioning IT infrastructure (servers, load balancers, networks, databases) using machine-readable configuration files or code definitions instead of manual interactive tools. Examples include **Terraform**, **Ansible**, **CloudFormation**, and **Pulumi**. It ensures consistency, reproducibility, version control, and speed.

### 7. How does GitHub Actions work?
GitHub Actions is an event-driven automation platform built directly into GitHub:
1. **Event**: Triggers a workflow (e.g. `push`, `pull_request`, or a cron schedule).
2. **Workflow**: Defined in a YAML file under `.github/workflows/`. It contains one or more Jobs.
3. **Job**: Runs on a Runner (a GitHub-hosted VM or self-hosted server running Linux, macOS, or Windows). Jobs run steps in parallel or sequentially.
4. **Step**: Represents a specific task (running shell commands or using pre-configured Actions from the GitHub Marketplace).

### 8. What would you automate first in a software project?
1. **Compilation and Syntax Checks (Linting/Formatting)**: Ensures that code adheres to standards and doesn't break basic compilation.
2. **Automated Unit Tests**: Catches regression bugs as early as possible before merging code.
3. **Build Artifact Creation / Containerization**: Ensures that a deployable package (e.g., Docker image or zip) is built in a clean, consistent environment.
4. **Deployment to Staging**: Automatically updates a testing environment so QA or developers can review the changes.

## Feature: Homepage
- Modern web portal design is configured and documented in the repository.
