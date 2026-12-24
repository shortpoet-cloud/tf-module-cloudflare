output "database_id" {
  description = "The database's ID, which a Worker's D1 binding names."
  value       = cloudflare_d1_database.this.id
}
