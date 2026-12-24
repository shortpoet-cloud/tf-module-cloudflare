# Cloudflare fixes the account, name and location when it creates a database:
# changing one replaces the database, and its data and ID are lost.
resource "cloudflare_d1_database" "this" {
  account_id            = var.account_id
  name                  = var.name
  primary_location_hint = var.primary_location_hint
  # Stated because provider versions up to 5.30.0 plan an update on every run without it.
  read_replication = { mode = "disabled" }

  lifecycle {
    prevent_destroy = true
  }
}
