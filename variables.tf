variable "cloudwatch_otel_enrichments" {
  description = <<EOT
Map of cloudwatch_otel_enrichments, attributes below
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    region = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}

