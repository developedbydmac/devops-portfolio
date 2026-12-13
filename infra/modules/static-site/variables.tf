variable "domain_name" {
  type        = string
  description = "Apex domain, for example developedbydmac.com"
}

variable "hosted_zone_id" {
  type        = string
  description = "Route 53 hosted zone ID for the domain"
}

variable "bucket_name" {
  type = string
}
