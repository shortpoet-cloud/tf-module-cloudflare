# Runs against a mock provider: no Cloudflare credentials or API calls.
mock_provider "cloudflare" {}

variables {
  account_id            = "0123456789abcdef0123456789abcdef"
  name                  = "test-database"
  primary_location_hint = "enam"
}

run "database_carries_its_inputs_and_id" {
  command = apply

  assert {
    condition     = cloudflare_d1_database.this.account_id == "0123456789abcdef0123456789abcdef"
    error_message = "account_id must reach the database."
  }

  assert {
    condition     = cloudflare_d1_database.this.name == "test-database"
    error_message = "name must reach the database."
  }

  assert {
    condition     = cloudflare_d1_database.this.primary_location_hint == "enam"
    error_message = "primary_location_hint must reach the database."
  }

  assert {
    condition     = output.database_id == cloudflare_d1_database.this.id
    error_message = "database_id must be the database's ID."
  }
}
