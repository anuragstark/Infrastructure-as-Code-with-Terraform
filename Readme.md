# Terraform Docker Infrastructure Guide

## Prerequisites
- Terraform installed (https://www.terraform.io/downloads)
- Docker installed and running
- Terminal/Command Prompt access

## Project Structure
```
terraform-docker/
├── main.tf
└── README.md (this file)
```

## Step-by-Step Execution

### 1. Initialize Terraform
```bash
terraform init
```
**Expected Output:**
```
Initializing the backend...
Initializing provider plugins...
- Finding kreuzwerker/docker versions matching "~> 3.0.1"...
- Installing kreuzwerker/docker v3.0.2...
- Installed kreuzwerker/docker v3.0.2 (signed by a HashiCorp partner)

Terraform has been successfully initialized!
```

### 2. Validate Configuration
```bash
terraform validate
```
**Expected Output:**
```
Success! The configuration is valid.
```

### 3. Plan the Infrastructure
```bash
terraform plan
```
**Expected Output:**
```
Terraform used the selected providers to generate the following execution plan:

# docker_container.nginx will be created
+ resource "docker_container" "nginx" {
    + attach                                      = false
    + bridge                                      = (known after apply)
    + command                                     = (known after apply)
    + container_logs                              = (known after apply)
    + container_read_refresh_timeout_milliseconds = 15000
    + entrypoint                                  = (known after apply)
    + env                                         = [
        + "NGINX_HOST=localhost",
        + "NGINX_PORT=80",
      ]
    + exit_code                                   = (known after apply)
    + hostname                                    = (known after apply)
    + id                                          = (known after apply)
    + image                                       = (known after apply)
    + init                                        = (known after apply)
    + ipc_mode                                    = (known after apply)
    + log_driver                                  = (known after apply)
    + logs                                        = false
    + must_run                                    = true
    + name                                        = "tutorial"
    + network_data                                = (known after apply)
    + read_only                                   = false
    + remove_volumes                              = true
    + restart                                     = "unless-stopped"
    + rm                                          = false
    + runtime                                     = (known after apply)
    + security_opts                               = (known after apply)
    + shm_size                                    = (known after apply)
    + start                                       = true
    + stdin_open                                  = false
    + stop_signal                                 = (known after apply)
    + stop_timeout                                = (known after apply)
    + tty                                         = false
    + wait                                        = false
    + wait_timeout                                = 60

    + labels {
        + label = "environment"
        + value = "development"
      }

    + ports {
        + external = 8000
        + internal = 80
        + ip       = "0.0.0.0"
        + protocol = "tcp"
      }
  }

# docker_image.nginx will be created
+ resource "docker_image" "nginx" {
    + id           = (known after apply)
    + image_id     = (known after apply)
    + keep_locally = false
    + name         = "nginx:latest"
    + repo_digest  = (known after apply)
  }

Plan: 2 to add, 0 to change, 0 to destroy.

Changes to Outputs:
+ container_id   = (known after apply)
+ container_name = "tutorial"
+ external_port  = 8000
```

### 4. Apply the Configuration
```bash
terraform apply
```
When prompted, type `yes` to confirm.

**Expected Output:**
```
docker_image.nginx: Creating...
docker_image.nginx: Creation complete after 30s [id=sha256:...]
docker_container.nginx: Creating...
docker_container.nginx: Creation complete after 2s [id=...]

Apply complete! Resources: 2 added, 0 changed, 0 destroyed.

Outputs:

container_id = "abcdef123456..."
container_name = "tutorial"
external_port = 8000
```

### 5. Check Terraform State
```bash
# Show current state
terraform state list

# Show detailed state of specific resource
terraform state show docker_container.nginx

# Show all resources in state
terraform show
```

**Expected Output for `terraform state list`:**
```
docker_container.nginx
docker_image.nginx
```

### 6. Verify Container is Running
```bash
# Check Docker containers
docker ps

# Test the nginx server
curl http://localhost:8000
```

### 7. Check State Commands
```bash
# List all resources in state
terraform state list

# Show specific resource details
terraform state show docker_container.nginx

# Pull state from remote (if using remote state)
terraform state pull

# Show current state in human-readable format
terraform show
```

### 8. Modify Infrastructure (Optional)
To test updates, you can modify the `main.tf` file (e.g., change the external port) and run:
```bash
terraform plan
terraform apply
```

### 9. Destroy Infrastructure
```bash
terraform destroy
```
When prompted, type `yes` to confirm.

**Expected Output:**
```
docker_container.nginx: Destroying... [id=...]
docker_container.nginx: Destruction complete after 1s
docker_image.nginx: Destroying... [id=sha256:...]
docker_image.nginx: Destruction complete after 1s

Destroy complete! Resources: 2 destroyed.
```

## Troubleshooting

### Common Issues:

1. **Docker not running:**
   ```
   Error: Cannot connect to the Docker daemon
   ```
   Solution: Start Docker service

2. **Port already in use:**
   ```
   Error: port is already allocated
   ```
   Solution: Change the external port in main.tf or stop the conflicting service

3. **Permission denied:**
   ```
   Error: permission denied while trying to connect to Docker daemon
   ```
   Solution: Add user to docker group or run with sudo (Linux/Mac)

### Useful Commands:

```bash
# Format terraform files
terraform fmt

# Validate syntax
terraform validate

# Show current state
terraform state list

# Import existing resources
terraform import docker_container.nginx <container_id>

# Refresh state
terraform refresh

# Get provider documentation
terraform providers
```

## File Locations
- State file: `terraform.tfstate`
- Backup state: `terraform.tfstate.backup`
- Provider plugins: `.terraform/providers/`

## Security Best Practices
- Never commit `.tfstate` files to version control
- Use remote state for production environments
- Use `.gitignore` to exclude sensitive files:
```
# .gitignore
*.tfstate
*.tfstate.*
.terraform/
.terraform.lock.hcl
```