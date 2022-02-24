resource "google_project_iam_binding" "project" {
  project = var.project_id
  role    = var.iam_binding.role
  members = var.iam_binding.members
}