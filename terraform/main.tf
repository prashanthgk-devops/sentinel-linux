resource "local_file" "host_manifest" {
  filename = "${path.module}/generated-host-manifest.txt"
  content  = <<-EOT
    project = sentinel-linux
    environment = ${var.environment}
    owner = ${var.host_owner}
  EOT
}
