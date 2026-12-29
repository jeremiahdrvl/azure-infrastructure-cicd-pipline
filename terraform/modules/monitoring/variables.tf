variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "resource_group_id" {
  description = "Resource ID of the monitored resource group"
  type        = string
}

variable "alert_email" {
  description = "Email address receiving Azure Monitor alerts"
  type        = string
}