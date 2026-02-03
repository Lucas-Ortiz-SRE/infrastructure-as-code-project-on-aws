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

#########################################################
# VPC VARIABLES
#########################################################

variable "cidr_block" {
  description = "Valor do CIDR da VPC"
  type = string
}

variable "enable_dns_support" {
  description = "Habilitar o dns support"
  type = bool

  validation {
    condition = contains([true, false], var.enable_dns_support)
    error_message = "enable_dns_support deve conter os valores true ou false"
  }
}

variable "enable_dns_hostnames" {
  description = "Habilitar o dns hostnames"
  type = bool

  validation {
    condition = contains([true, false], var.enable_dns_hostnames)
    error_message = "enable_dns_hostnames deve conter os valores true ou false"
  }
}

variable "assign_generated_ipv6_cidr_block" {
  description = "Habilitar o IPV6 CIDR"
  type = bool

  validation {
    condition = contains([true, false], var.assign_generated_ipv6_cidr_block)
    error_message = "assign_generated_ipv6_cidr_block deve conter os valores true ou false"
  }
}