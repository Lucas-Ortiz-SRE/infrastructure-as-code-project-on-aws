#########################################################
# GLOBAL VARIABLES
#########################################################

# inserir nome do projeto
project_name = ""

# Ambiente em que os recursos serão provisionados (development, staging, production)
environment = ""

# Região onde serão provisionados os recursos
region = ""

# Account ID que será provisionado os recursos
account_id = ""

#########################################################
# ECR REPOSITORY VARIABLES
#########################################################

# Valor para definir se a image tag é MUTABLE ou IMMUTABEL
image_tag_mutability = ""

# Valor para definir se haverá scan ou não no PUSH (true, false)
scan_on_push = true

# ID das contas onde o ECS irá consumir do repositório ECR (lista)
account_ids_list = ""