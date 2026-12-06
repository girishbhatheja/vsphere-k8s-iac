.PHONY: init plan apply configure destroy lint

init:        ## Download providers and Ansible collections
	cd terraform && terraform init
	ansible-galaxy collection install -r ansible/requirements.yml

plan:        ## Show what Terraform will change in vSphere
	cd terraform && terraform plan

apply:       ## Create the VMs and generate the Ansible inventory
	cd terraform && terraform apply

configure:   ## Harden the VMs and build the Kubernetes cluster
	cd ansible && ansible-playbook site.yml

destroy:     ## Delete all VMs
	cd terraform && terraform destroy

lint:
	cd terraform && terraform fmt -check -recursive && terraform validate
	cd ansible && ansible-lint site.yml
