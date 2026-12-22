output "manifest_path" {
  description = "Path to the generated host manifest file"
  value       = local_file.host_manifest.filename
}
