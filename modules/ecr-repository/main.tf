#########################################################
# ECR REPOSITORY
#########################################################

resource "aws_ecr_repository" "ecr_repository" {
  name                 = "${var.project_name}-${var.environment}-repository"
  image_tag_mutability = var.image_tag_mutability

  image_scanning_configuration {
    scan_on_push = var.scan_on_push
  }
}

#########################################################
# ECR LIFECYCLE RULE
#########################################################
resource "aws_ecr_repository_policy" "ecr_attach_policy" {
  repository = aws_ecr_repository.ecr_repository.name
  policy     = data.aws_iam_policy_document.ecr_repo_policy.json
}