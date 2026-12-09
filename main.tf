resource "aws_cloudwatch_otel_enrichment" "cloudwatch_otel_enrichments" {
  for_each = var.cloudwatch_otel_enrichments

  region = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
    }
  }
}

