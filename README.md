
# Infrastructure & DevOps Internship Assessment

**Author:** Anusree P B  
**Qualification:** M.Sc. Applied Data Science  
**Assessment:** PayTabs Internship Assessment 
**Date:** December 3, 2026

---

## Project Overview

This project demonstrates the setup, configuration, security, monitoring and maintenance of a Linux-based server environment.

The assessment focuses on practical infrastructure and DevOps concepts, including Linux server administration, secure remote access, Nginx web hosting, system monitoring, troubleshooting, shell scripting and containerized application deployment.

The implementation is organized into seven sections, with supporting commands, configuration files, scripts, documentation and screenshots.

## Project Objectives

- Set up and configure a Linux server environment.
- Implement server hardening and secure access controls.
- Deploy and configure an Nginx web server.
- Monitor system resources and service availability.
- Identify and troubleshoot infrastructure issues.
- Automate server health checks using Bash scripting.
- Deploy a containerized web application using Docker.

## Technologies Used

| Technology | Purpose |
|---|---|
| Ubuntu Linux | Server operating system |
| VirtualBox | Virtualized infrastructure |
| OpenSSH | Secure remote access |
| UFW | Firewall configuration |
| Nginx | Web server and application hosting |
| Node Exporter | System metrics collection |
| Prometheus | Infrastructure monitoring |
| Grafana | Monitoring dashboards |
| Bash | Health-check automation |
| Docker | Containerized application deployment |
| Git & GitHub | Version control and documentation |

## Infrastructure Architecture

```mermaid
flowchart TD
    A[Client / Administrator] --> B[Ubuntu Linux Server]
    B --> C[SSH Access]
    B --> D[UFW Firewall]
    B --> E[Nginx Web Server]
    B --> F[Node Exporter]
    F --> G[Prometheus]
    G --> H[Grafana Dashboard]
    B --> I[Health Check Script]
    B --> J[Docker Container]
    J --> K[Containerized Nginx]
```

## Repository Structure

```text
infra-devops-assessment/
│
├── 01-hardening/
├── 02-nginx/
├── 03-monitoring/
├── 04-troubleshooting/
├── 05-automation/
├── 06-docs/
├── 07-docker/
└── README.md
```

## Assessment Summary

| No. | Requirement | Documentation | Status |
|---|---|---|---|
| 1 | Linux Server Setup & Hardening | [View Details](01-hardening/commands.md) | Completed |
| 2 | Nginx Web Hosting | [View Details](02-nginx/commands.md) | Completed |
| 3 | Monitoring & Alerting | [View Details](03-monitoring/commands.md) | Completed |
| 4 | Infrastructure Troubleshooting | [View Details](04-troubleshooting/troubleshooting.md) | Completed |
| 5 | Health-Check Automation | [View Script](05-automation/healthcheck.sh) | Completed |
| 6 | Infrastructure Documentation | [View Documentation](06-docs/documentation.md) | Completed |
| 7 | Docker Deployment | [View Details](07-docker/docker.md) | Completed |

## Implementation Details

### 1. Linux Server Setup & Hardening

The Linux server was configured with security measures to restrict unauthorized access and improve system protection.

Key implementations:

- Creation of administrative and application users.
- Administrative privileges through sudo.
- SSH key-based authentication.
- Root SSH login restrictions.
- Password security policies.
- UFW firewall configuration.
- Restricted incoming network access.

### 2. Nginx Web Hosting

Nginx was installed and configured to host a custom web page.

This section covers:

- Nginx installation and configuration.
- Static website deployment.
- Web server accessibility.
- Access and error log management.
- Service status and connectivity checks.

### 3. Infrastructure Monitoring

Node Exporter, Prometheus and Grafana were used to establish a monitoring environment for observing server performance and resource utilization.

The monitoring setup covers:

- CPU utilization.
- Memory utilization.
- Disk usage.
- Network activity.
- System uptime.
- Service availability.

Grafana dashboards provide a visual representation of infrastructure metrics.

### 4. Infrastructure Troubleshooting

This section documents the approach used to investigate and resolve web server accessibility issues.

The troubleshooting process includes:

- Identifying the reported issue.
- Checking service availability.
- Reviewing network and firewall configurations.
- Examining relevant logs.
- Identifying the root cause.
- Applying corrective measures.

### 5. Health-Check Automation

A Bash script named `healthcheck.sh` was created to simplify routine server health checks.

The script reports:

- Server hostname.
- System uptime.
- CPU utilization.
- Memory usage.
- Disk utilization.
- Top five memory-consuming processes.
- Nginx service status.

### 6. Infrastructure Documentation

Detailed documentation is provided to explain the infrastructure setup, configuration, security measures, monitoring approach and troubleshooting procedures.

The documentation also serves as a reference for reproducing the environment.

### 7. Docker Deployment

Docker was used to demonstrate containerized Nginx deployment.

This section covers:

- Docker installation.
- Docker image management.
- Container creation and execution.
- Port mapping.
- Container logs.
- Container restart policies.

## Prerequisites

The following are required to reproduce the assessment environment:

- Ubuntu Linux environment.
- Administrative or sudo access.
- Internet connectivity.
- Terminal access.
- Git.
- VirtualBox or an equivalent virtualization platform, if using a virtual machine.

## Setup Instructions

Clone the repository:

```bash
git clone https://github.com/anusreepradeep0304-ship-it/infra-devops-assessment.git
```

Navigate to the project directory:

```bash
cd infra-devops-assessment
```

Follow the implementation instructions provided in each assessment folder.

The individual sections contain the relevant commands, configuration files and supporting evidence, where applicable.

## Running the Health-Check Script

Navigate to the automation directory:

```bash
cd 05-automation
```

Grant execution permission:

```bash
chmod +x healthcheck.sh
```

Run the script:

```bash
./healthcheck.sh
```

The script displays the current system health information directly in the terminal.

## Example Validation Commands

Check Nginx service status:

```bash
sudo systemctl status nginx
```

Check firewall configuration:

```bash
sudo ufw status verbose
```

Test web server accessibility:

```bash
curl http://localhost
```

Check running Docker containers:

```bash
sudo docker ps
```

Test the Dockerized Nginx deployment:

```bash
curl http://localhost:8080
```

## Security Considerations

The project incorporates several basic infrastructure security practices:

- Controlled administrative access.
- SSH key-based authentication.
- Restricted root access.
- Password security policies.
- Firewall-based network access control.
- Monitoring service access restrictions.
- Separation of application and administrative users.

The environment is intended for assessment and demonstration purposes. Additional security controls and validation would be required for a production deployment.

## Testing and Validation

Supporting screenshots and command outputs are included in the respective assessment folders.

These provide evidence of the infrastructure setup, service configuration, monitoring environment and container deployment.

Refer to the individual assessment documentation for detailed validation commands and available results.

## Key Learning Outcomes

Working on this assessment helped me develop a practical understanding of:

- Linux system administration.
- Server security and access management.
- Web server deployment and configuration.
- Infrastructure monitoring and observability.
- Systematic troubleshooting.
- Shell scripting and task automation.
- Docker and containerized deployments.
- Technical documentation and version control.

## Conclusion

This assessment brings together essential infrastructure and DevOps concepts in a single Linux-based environment.

It provided an opportunity to understand how server administration, security, monitoring, automation and containerization work together to support application deployment and infrastructure maintenance.

---

## Author

**Anusree P B**  
M.Sc. Applied Data Science

Developed as part of the PayTabs Internship Hiring Assessment.
