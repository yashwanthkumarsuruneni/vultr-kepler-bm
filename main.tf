data "vultr_os" "selected" {
  filter {
    name   = "name"
    values = [var.os_name]
  }
}

resource "vultr_ssh_key" "this" {
  count = var.existing_ssh_key_id == "" ? 1 : 0

  name    = "${var.hostname}-key"
  ssh_key = trimspace(file(pathexpand(var.ssh_public_key_path)))
}

resource "vultr_bare_metal_server" "kepler" {
  plan             = var.plan
  region           = var.region
  os_id            = data.vultr_os.selected.id
  ssh_key_ids      = var.existing_ssh_key_id != "" ? [var.existing_ssh_key_id] : [vultr_ssh_key.this[0].id]
  label            = var.hostname
  hostname         = var.hostname
  tags             = var.tags
  enable_ipv6      = true
  activation_email = false
  user_data        = file("${path.module}/cloud-init.yaml")
}
