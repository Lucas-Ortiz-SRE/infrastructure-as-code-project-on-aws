module "ecr_repository" {
  source = "./modules/ecr-repository"

  image_tag_mutability = var.image_tag_mutability
  scan_on_push = var.scan_on_push
  project_name = var.project_name
  environment = var.environment
  account_ids_list = var.account_ids_list
}