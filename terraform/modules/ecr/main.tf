resource "aws_ecr_repository" "api_ecr" {
  name = var.ecr_name
  image_scanning_configuration {
    scan_on_push = true  # イメージpush時にスキャン
  }
  force_delete = true
  image_tag_mutability = "MUTABLE"  # タグ変更可否 (MUTABLE または IMMUTABLE)
}