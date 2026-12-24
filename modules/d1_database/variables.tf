variable "account_id" {
  description = "The ID of the account the database belongs to."
  type        = string

  validation {
    condition     = can(regex("^[0-9a-f]{32}$", var.account_id))
    error_message = "account_id must be a Cloudflare account ID: 32 lowercase hexadecimal characters."
  }
}

variable "name" {
  description = "The database's name, unique in the account."
  type        = string
}

variable "primary_location_hint" {
  description = "The region the database is created in: wnam, enam, weur, eeur, apac or oc."
  type        = string
}
