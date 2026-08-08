resource "google_spanner_instance" "this" {
  name         = var.instance_name
  project      = var.project_id
  config       = var.instance_config
  display_name = "${var.environment}-${var.instance_name}"

  # Use either node_count OR processing_units
  dynamic "processing_units" {
    for_each = var.processing_units != null ? [1] : []
    content  = var.processing_units
  }

  dynamic "node_count" {
    for_each = var.processing_units == null ? [1] : []
    content  = var.node_count
  }

  labels = var.labels
}

resource "google_spanner_database" "this" {
  name     = var.database_name
  project  = var.project_id
  instance = google_spanner_instance.this.name

  ddl = var.ddl_statements

  dynamic "encryption_config" {
    for_each = var.kms_key != null ? [1] : []
    content {
      kms_key_name = var.kms_key
    }
  }
}

# Optional IAM bindings
resource "google_spanner_database_iam_member" "this" {
  for_each = {
    for idx, member in var.iam_members :
    idx => member
  }

  project  = var.project_id
  instance = google_spanner_instance.this.name
  database = google_spanner_database.this.name

  role   = each.value.role
  member = each.value.member
}
