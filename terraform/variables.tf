variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "ap-southeast-1"  # Singapore
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "app_name" {
  description = "Application name"
  type        = string
  default     = "hello-world"
}

variable "app_port" {
  description = "Port the application listens on"
  type        = number
  default     = 8080
}

variable "container_cpu" {
  description = "CPU units for the container (1024 = 1 vCPU)"
  type        = number
  default     = 256
}

variable "container_memory" {
  description = "Memory for the container in MB"
  type        = number
  default     = 512
}

variable "desired_count" {
  description = "Desired number of ECS tasks"
  type        = number
  default     = 2
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Availability zones to use (minimum 2 required for ALB)"
  type        = list(string)
  default     = ["ap-southeast-1a", "ap-southeast-1b"]
}

variable "container_image" {
  description = "Docker image to deploy (use Docker Hub public images to avoid ECR costs)"
  type        = string
  default     = "nginxdemos/hello:latest" # Simple demo image, replace with your own on Docker Hub
}

variable "health_check_path" {
  description = "Health check path"
  type        = string
  default     = "/health"
}

variable "log_retention_days" {
  description = "CloudWatch log retention in days"
  type        = number
  default     = 7
}

variable "github_org" {
  description = "GitHub organization or username (for CI/CD)"
  type        = string
  default     = "your-github-username"  # CHANGE THIS
}

variable "github_repo" {
  description = "GitHub repository name (for CI/CD)"
  type        = string
  default     = "exercise-test"  # CHANGE THIS
}
