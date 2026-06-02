resource "aws_secretsmanager_secret" "secrets" {
  for_each = var.secret_names

  name        = "${var.project}/${var.environment}/backend/${each.key}"
  description = "Midas ${var.environment} backend secret: ${each.key}"
  tags        = var.tags
}
