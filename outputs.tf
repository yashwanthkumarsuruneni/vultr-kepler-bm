output "server_id" {
  description = "Vultr bare-metal server ID."
  value       = vultr_bare_metal_server.kepler.id
}

output "main_ip" {
  description = "Public IPv4 address of the bare-metal server."
  value       = vultr_bare_metal_server.kepler.main_ip
}

output "ssh_command" {
  description = "SSH command to connect to the server."
  value       = "ssh root@${vultr_bare_metal_server.kepler.main_ip}"
}

output "verify_rapl_command" {
  description = "Command to check Intel RAPL sysfs counters and cloud-init status."
  value       = "ssh root@${vultr_bare_metal_server.kepler.main_ip} 'cloud-init status --wait && ls -la /sys/class/powercap/intel-rapl/ && powercap-info -p intel-rapl'"
}
