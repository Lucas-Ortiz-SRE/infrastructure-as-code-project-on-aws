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

variable "region" {
  description = "Região do Cliente"
  type        = string
}

variable "account_id" {
  description = "account id que será utilizado o terraform"
  type = string
}

#########################################################
# ECR REPOSITORY VARIABLES
#########################################################

variable "image_tag_mutability" {
  description = "Valor para definir se a tag da imagem é mutável ou imutável, valores disponíveis (MUTABLE or IMMUTABLE)"
  type = string

  validation {
    condition = contains(["MUTABLE", "IMMUTABLE"], var.image_tag_mutability)
    error_message = "Image tag mutability deve conter apenas MUTABLE OU IMMUTABLE"
  }
}

variable "scan_on_push" {
  description = "Variavel para definir se haverá scan ou não no PUSH de imagem"
  type = bool
}

variable "account_ids_list" {
  description = "Id das contas onde o ECS vai consumir do repositório ECR"
  type        = list(string)
}