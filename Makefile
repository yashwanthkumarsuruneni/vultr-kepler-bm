.PHONY: init plans os-list up down status ssh rapl-check

init:
	terraform init

plans:
	@curl -s https://api.vultr.com/v2/plans-metal | jq '.plans[] | {id, vcpu_count, ram, disk, monthly_cost, hourly_cost, locations}'

os-list:
	@curl -s https://api.vultr.com/v2/os | jq '.os[] | select(.name | test("Ubuntu")) | {id, name, arch}'

up:
	terraform init -upgrade=false
	terraform apply

down:
	terraform destroy

status:
	terraform output

ssh:
	ssh root@$$(terraform output -raw main_ip)

rapl-check:
	ssh root@$$(terraform output -raw main_ip) 'cloud-init status --wait && ls -la /sys/class/powercap/intel-rapl/ && powercap-info -p intel-rapl'
