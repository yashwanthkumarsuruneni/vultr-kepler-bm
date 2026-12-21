# Ephemeral Vultr Bare Metal for Kepler Testing

Terraform configuration to spin up an hourly-billed Vultr Bare Metal Ubuntu server with Go, Docker, `powercap-utils`, and `sustainable-computing-io/kepler` for Intel RAPL testing, and destroy it cleanly when finished.

---

## Prerequisites

1. **Terraform** (`>= 1.5.0`), **jq**, and **curl** installed locally.
2. **Vultr API key** exported in your shell:
   ```bash
   export VULTR_API_KEY="your-vultr-api-key"
   ```
3. **SSH public key** at `~/.ssh/id_ed25519.pub` (or configure `ssh_public_key_path` / `existing_ssh_key_id` in `terraform.tfvars`).

### Optional: Check Available Bare-Metal Stock & Regions

Vultr bare-metal inventory varies by location. Check which regions currently have `vbm-4c-32gb` (or another plan) in stock:

```bash
make plans
```

If you want a different region, plan, or SSH key, create a `terraform.tfvars` file (git-ignored):

```hcl
region              = "ewr"
plan                = "vbm-4c-32gb"
ssh_public_key_path = "~/.ssh/id_ed25519.pub"
# existing_ssh_key_id = "your-vultr-ssh-key-id" # Use this if your key is already uploaded to Vultr
```

---

## 1. Bring Up the Bare Metal Server

### Option A: Using `make`

```bash
make up
```

### Option B: Using `terraform` directly

```bash
terraform init
terraform apply
```

Type `yes` when prompted.

> **Note:** Physical bare-metal provisioning takes a few minutes. After `terraform apply` finishes, `cloud-init` will continue installing Go, Docker, `powercap-utils`, and cloning Kepler in the background.

### Verify Setup & Intel RAPL

Wait for `cloud-init` to complete and confirm `/sys/class/powercap/intel-rapl/` is present:

```bash
make rapl-check
```

Or run directly:

```bash
ssh root@$(terraform output -raw main_ip) 'cloud-init status --wait && ls -la /sys/class/powercap/intel-rapl/ && powercap-info -p intel-rapl'
```

### Connect & Run Kepler

```bash
make ssh
# Inside the server:
cd /root/kepler
make build
```

---

## 2. Destroy the Bare Metal Server (Stop Billing)

When your test session is over, destroy all provisioned resources:

### Option A: Using `make`

```bash
make down
```

### Option B: Using `terraform` directly

```bash
terraform destroy
```

Type `yes` when prompted, and wait for Terraform to report `Destroy complete!`.

> **Important Billing Warning:** Shutting down or powering off Linux inside the server does **not** stop Vultr bare-metal hourly billing. You must run `make down` / `terraform destroy` (and you can double-check in the Vultr portal that no bare-metal instance remains active).
