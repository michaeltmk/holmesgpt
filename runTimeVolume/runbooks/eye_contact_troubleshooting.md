# Eye Contact Application Troubleshooting

## Architecture

### Overview
The Eye Contact application is deployed on AWS ECS (Elastic Container Service) in the **ap-southeast-1** region using a serverless Fargate architecture. The application consists of 3 microservices running in a single ECS cluster with blue/green deployment capabilities.

### ECS Cluster Configuration
- **Cluster Name**: `Cluster-ci-cd-env`
- **Region**: ap-southeast-1 (Singapore)
- **Launch Type**: AWS Fargate (serverless)
- **Deployment Controller**: AWS CodeDeploy (Blue/Green deployments)

### Services

#### 1. Client Service
- **Service Name**: `Service-ci-cd-env-client`
- **Container**: `Container-client` (Port 80)
- **Task Definition**: `task-definition-ci-cd-env-client`
- **Load Balancer**: Connected to target group `tg-ci-cd-env-c-b`
- **Network**: 
  - Subnets: `subnet-07ee31d2c9e240992`, `subnet-0948df83826604119`
  - Security Group: `sg-0256b934bc8c4d6e5`
  - Public IP: Disabled (private subnets)
- **Typical State**: 1 task running

#### 2. AI Server Service
- **Service Name**: `Service-ci-cd-env-ai-server`
- **Container**: `Container-ai-server` (Port 80)
- **Task Definition**: `task-definition-ci-cd-env-ai-server`
- **Load Balancer**: Connected to target group `tg-ci-cd-env-ai-s-b`
- **Network**: 
  - Subnets: `subnet-0b425c00786e2cf12`, `subnet-0f34ca47e26960e8c`
  - Security Group: `sg-00e801b51231daa0c`
  - Public IP: Disabled (private subnets)
- **Typical State**: Scaled to 0 (on-demand scaling)

#### 3. Backend Server Service
- **Service Name**: `Service-ci-cd-env-server`
- **Container**: `Container-server` (Port 80)
- **Task Definition**: `task-definition-ci-cd-env-server`
- **Load Balancer**: Connected to target group `tg-ci-cd-env-s-g`
- **Network**: 
  - Subnets: `subnet-0b425c00786e2cf12`, `subnet-0f34ca47e26960e8c`
  - Security Group: `sg-0268244f93167488c`
  - Public IP: Disabled (private subnets)
- **Typical State**: 1 task running

### Key Architectural Features
- **High Availability**: Services are deployed across multiple availability zones via subnet configuration
- **Blue/Green Deployments**: All services use CodeDeploy for zero-downtime deployments
- **Load Balancing**: Application Load Balancer distributes traffic to healthy tasks
- **Serverless**: Fargate eliminates the need to manage EC2 instances
- **Private Networking**: All containers run in private subnets without public IPs

## Goal
Your primary goal is to diagnose and troubleshoot issues in the eye contact application by following the workflow below.

* Use aws_api tools to gather information about the application state.
* Clearly present key findings from tool outputs in your analysis.
* Follow the troubleshooting workflow step-by-step rather than providing general advice.

## Workflow

1. **Check Application Health**
   * Verify that the application tasks are running (Please use aws_api tool AWS ECS, ap-southeast-1)
   * Check for restarts or crashes
   * Review resource usage (CPU, memory)

2. **Examine Application Logs**
   * Retrieve recent logs from the application tasks (AWS cloudwatch, ap-southeast-1)
   * Look for error messages or warnings
   * Check for stack traces or exception messages

3. **Verify Dependencies**
   * Check if dependent services are accessible
   * Check external API endpoints if applicable

4. **Review Configuration**
   * Validate environment variables
   * Check mounted ConfigMaps and Secrets
   * Verify service discovery settings

## Synthesize Findings

Based on the outputs from the above steps, describe the issue clearly. For example:
* "Application ECS tasks returns status 500 due to failed database connection. Connection string is missing from environment variables."
* "High memory usage detected (95% of limit). Application logs show memory leak in background processing task."

## Recommended Remediation Steps

* **For configuration issues**: Review and update ConfigMaps/Secrets with correct values
* **For resource issues**: Adjust resource limits or scale the application
* **For dependency issues**: Ensure dependent services are running and accessible
* **For code issues**: Review application logs and fix bugs in the application code

Refer to your organization's internal documentation for specific deployment and configuration procedures.
