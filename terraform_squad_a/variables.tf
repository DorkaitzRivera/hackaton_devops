variable "project_id" {
  description = "The ID of the GCP project"
  type        = string
}

variable "region" {
  description = "The GCP region"
  type        = string
}

variable "frontend_image_name" {
  description = "The name of the frontend Docker image"
  type        = string
  default     = "frontend-image:latest"
}

variable "backend_service_url" {
  description = "The URL of the backend service"
  type        = string
  
}

variable "sa" {
  description = "Service Account email"
  type        = string
  
}