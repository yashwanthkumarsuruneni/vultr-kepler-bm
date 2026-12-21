variable "region" {
  description = "Vultr region ID with available bare-metal stock (e.g. ewr, ord, dfw, ams)."
  type        = string
  default     = "ewr"
}

variable "plan" {
  description = "Vultr bare-metal plan ID (cheapest is typically vbm-4c-32gb)."
  type        = string
  default     = "vbm-4c-32gb"
}

variable "os_name" {
  description = "Operating system display name from Vultr /v2/os API."
  type        = string
  default     = "Ubuntu 24.04 LTS x64"
}

variable "hostname" {
  description = "Hostname and label for the bare-metal server."
  type        = string
  default     = "kepler-bm-dev"
}

variable "ssh_public_key_path" {
  description = "Path to your SSH public key (ignored when existing_ssh_key_id is set)."
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "existing_ssh_key_id" {
  description = "Optional existing Vultr SSH key ID; if empty, a new key is uploaded from ssh_public_key_path."
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags applied to the Vultr bare-metal server."
  type        = list(string)
  default     = ["kepler", "ephemeral-dev"]
}
