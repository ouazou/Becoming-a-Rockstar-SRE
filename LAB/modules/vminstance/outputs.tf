output "webserver_ip" {
  value = "${var.externalIp ==true ? google_compute_instance.vm.network_interface.0.access_config.0.nat_ip:""}"
}
