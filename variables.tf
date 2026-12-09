variable "ec2_default_credit_specifications" {
  description = <<EOT
Map of ec2_default_credit_specifications, attributes below
Required:
    - cpu_credits
    - instance_family
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - update (optional)
EOT

  type = map(object({
    cpu_credits     = string
    instance_family = string
    region          = optional(string)
    timeouts = optional(object({
      create = optional(string)
      update = optional(string)
    }))
  }))
}

