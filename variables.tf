variable "beget_api_token" {
	description = "Beget API token"
	type = string
	sensitive = true
}

variable "region" {
	description = "Beget region"
	type = string
	default = "ru1"
}

variable "server_name" {
	description = "VPS name in Beget"
	type = string
	default = "devops-lab-prod"
}

variable "hostname" {
	description = "Hostname inside OS"
	type = string
	default = "devops-lab-prod"
}

variable "ssh_public_key_path" {
	description = "Path to local public SSH key"
	type = string
}

variable "cpu" {
	type = number
	default = 2
}

variable "ram_mb" {
	type = number
	default = 2048
}

variable "disk_mb" {
	type = number
	default = 20480
}

variable "cpu_class" {
	type = string
	default = "normal_cpu"
}

