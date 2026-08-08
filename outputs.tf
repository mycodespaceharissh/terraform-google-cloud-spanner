output "instance_name" {
  value       = google_spanner_instance.this.name
  description = "Spanner instance name"
}

output "database_name" {
  value       = google_spanner_database.this.name
  description = "Spanner database name"
}

output "instance_id" {
  value = google_spanner_instance.this.id
}

output "database_id" {
  value = google_spanner_database.this.id
}
