output "router_id" {
  value = "%{if var.use_neutron == 1} ${var.router_id == null ? element(concat(openstack_networking_router_v2.k8s.*.id, [""]), 0) : var.router_id} %{else} %{endif}"
}

output "network_id" {
  value = element(concat(openstack_networking_network_v2.k8s.*.id, [""]),0)
}

output "network_id_2" {             //AGGIUNTA
  value = element(concat(openstack_networking_network_v2.k8s-2.*.id, [""]),0)
}
/*
output "network_id_3" {             //AGGIUNTA
  value = element(concat(openstack_networking_network_v2.k8s-3.*.id, [""]),0)
}
*/
output "router_internal_port_id" {
  value = element(concat(openstack_networking_router_interface_v2.k8s.*.id, [""]), 0)
}

output "router_internal_port_id_2" {  //AGGIUNTA
  value = element(concat(openstack_networking_router_interface_v2.k8s-2.*.id, [""]), 0)
}

output "subnet_id" {             
  value = element(concat(openstack_networking_subnet_v2.k8s.*.id, [""]), 0)
}

output "subnet_id_2" {              //AGGIUNTA
  value = element(concat(openstack_networking_subnet_v2.k8s-2.*.id, [""]), 0)
}
/*
output "subnet_id_3" {              //AGGIUNTA
  value = element(concat(openstack_networking_subnet_v2.k8s-3.*.id, [""]), 0)
}
*/