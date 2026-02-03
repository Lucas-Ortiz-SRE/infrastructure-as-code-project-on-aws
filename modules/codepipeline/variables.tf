#########################################################
# GLOBAL VARIABLES
#########################################################

variable "project_name" {
  description = "nome do projeto"
  type = string
}

variable "environment" {
  description = "Tag onde estará o recurso provisionado, valores disponíveis (production, development, staging)"
  type = string

  validation {
    condition     = contains(["development", "staging", "production"], var.environment)
    error_message = "Environment deve conter apenas development, staging, ou production."
  }
}