data "beget_software" "ubuntu" {
	slug = "ubuntu-24-04"
}

resource "beget_ssh_key" "main" {
	name = "devops-lab-main-key"
	public_key = file(var.ssh_public_key_path)
}

resource "beget_compute_instance" "app" {
	name = var.server_name
	description = "FastAPI app server created by Terraform"
	hostname = var.hostname
	region = var.region

	configuration = {
		cpu = var.cpu
		ram_mb = var.ram_mb
		disk_mb = var.disk_mb
		cpu_class = var.cpu_class
	}

	image = {
		software = {
			id = data.beget_software.ubuntu.id
		}
	}

	access = {
		ssh_keys = [beget_ssh_key.main.id]
	}
}
