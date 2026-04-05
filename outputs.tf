output "server_id" {
	value = beget_compute_instance.app.id
}

output "server_ip" {
	value = beget_compute_instance.app.ip_address
}

output "server_status" {
	value = beget_compute_instance.app.status
}
