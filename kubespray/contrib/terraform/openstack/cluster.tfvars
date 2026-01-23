# your Kubernetes cluster name here
cluster_name = "proto-d"

# list of availability zones available in your OpenStack cluster
#az_list = ["nova"]

# SSH key to use for access to nodes
public_key_path = "~/.ssh/id_rsa.pub"

# image to use for bastion, masters, standalone etcd instances, and nodes
image = "Rocky Linux 9.4"

# user on the node (ex. core on Container Linux, ubuntu on Ubuntu, etc.)
ssh_user = "rocky"

# 0|1 bastion nodes
number_of_bastions = 0

#flavor_bastion = "fl.ada.xxs"

# standalone etcds
number_of_etcd = 0

# masters
number_of_k8s_masters = 0

number_of_k8s_masters_no_etcd = 0

number_of_k8s_masters_no_floating_ip = 0

number_of_k8s_masters_no_floating_ip_no_etcd = 0

use_access_ip = 0


#flavor_k8s_master = "fl.ada.s"
# sono 4 vcpu, 30GB di ram, 30GB di memoria secondaria, 

k8s_masters = {
   "d-master01" = {
     "az"          = "nova"
     "flavor"      = "7c0be49d-ff87-4199-ab54-9a8746acb87d"
     "floating_ip" = true
     "reserved_floating_ip" = ""
     "etcd" = true
     #"fixed_ip"    = "192.168.27.4"                       //AGGIUNTA
     #"fixed_ip_2"    = "192.168.28.4"                     //AGGIUNTA
     #"fixed_ip_3"    = "192.168.29.4"                     //AGGIUNTA
   }
}


# nodes
number_of_k8s_nodes = 0

number_of_k8s_nodes_no_floating_ip = 0

#flavor_k8s_node = "fl.ada.s"


k8s_nodes = {
   "d-compute01" = {
     "az"          = "nova"
     "flavor"      = "b18b4dbe-7a92-46d6-8245-3c653a9cb5ae"
     "floating_ip" = false
     #"reserved_floating_ip" = ""
     #"fixed_ip"    = "192.168.27.5"                       //AGGIUNTA
     #"fixed_ip_2"    = "192.168.28.5"                     //AGGIUNTA
     #"fixed_ip_3"    = "192.168.29.5"                     //AGGIUNTA
   },
   "d-compute02" = {
     "az"          = "nova"
     "flavor"      = "b18b4dbe-7a92-46d6-8245-3c653a9cb5ae"
     "floating_ip" = false
     #"reserved_floating_ip" = ""
     #"fixed_ip"    = "192.168.27.6"                       //AGGIUNTA
     #"fixed_ip_2"    = "192.168.28.6"                     //AGGIUNTA
     #"fixed_ip_3"    = "192.168.29.6"                     //AGGIUNTA  
   },
   "d-compute03" = {
     "az"          = "nova"
     "flavor"      = "b18b4dbe-7a92-46d6-8245-3c653a9cb5ae"
     "floating_ip" = false
     #"reserved_floating_ip" = ""
     #"fixed_ip"    = "192.168.27.7"                       //AGGIUNTA
     #"fixed_ip_2"    = "192.168.28.7"                     //AGGIUNTA
     #"fixed_ip_3"    = "192.168.29.7"                     //AGGIUNTA 
   }
}

k8s_nodes_2 = {
   "d-login01" = {
     "az"          = "nova"
     "flavor"      = "7c0be49d-ff87-4199-ab54-9a8746acb87d"
     "floating_ip" = false
     #"reserved_floating_ip" = ""
     #"fixed_ip"    = "192.168.28.8"
   }
}

# GlusterFS
# either 0 or more than one
#number_of_gfs_nodes_no_floating_ip = 0
#gfs_volume_size_in_gb = 150
# Container Linux does not support GlusterFS
#image_gfs = "<image name>"
# May be different from other nodes
#ssh_user_gfs = "ubuntu"
#flavor_gfs_node = "<UUID>"
#flavor_m_id=b18b4dbe-7a92-46d6-8245-3c653a9cb5ae
#flavor_s_id=7c0be49d-ff87-4199-ab54-9a8746acb87d

# networking
network_name = "D-Access"

network_name_2 = "D-Cluster"

#network_name_3 = ""

# Use a existing network with the name of network_name. Set to false to create a network with name of network_name. false by default
#use_existing_network = true

router_id = "" // uso router già creato (da inserire)

external_net = "" (da inserire)

#external_fixed_ip = 

subnet_cidr = "10.10.0.0/24"

subnet_cidr_2 = "10.10.1.0/24"

#subnet_cidr_3 = "10.10.2.0/24"

#floatingip_pool = "<pool>" 

#bastion_fips = ""

#bastion_allowed_remote_ips = [""]

master_allowed_ports = [{"protocol" = "tcp", "port_range_min" = 22, "port_range_max" = 22, "remote_ip_prefix" = "0.0.0.0/0"}] // Collegamento a workstation

master_allowed_ports_2 = [{"protocol" = "tcp", "port_range_min" = 6443, "port_range_max" = 6443, "remote_ip_prefix" = "0.0.0.0/0"},{"protocol" = "tcp", "port_range_min" = 80, "port_range_max" = 80, "remote_ip_prefix" = "0.0.0.0/0"},{"protocol" = "tcp", "port_range_min" = 443, "port_range_max" = 443, "remote_ip_prefix" = "0.0.0.0/0"}] // Kubernetes

#master_allowed_ports_3 = [{"protocol" = "udp", "port_range_min" = 8285, "port_range_max" = 8285, "remote_ip_prefix" = "0.0.0.0/0"}, {"protocol" = "udp", "port_range_min" = 8472, "port_range_max" = 8472, "remote_ip_prefix" = "0.0.0.0/0"}, {"protocol" = "tcp", "port_range_min" = 6443, "port_range_max" = 6443, "remote_ip_prefix" = "0.0.0.0/0"}, {"protocol" = "tcp", "port_range_min" = 2379 , "port_range_max" = 2380, "remote_ip_prefix" = "0.0.0.0/0"}]

worker_allowed_ports = [{"protocol" = "tcp", "port_range_min" = 22, "port_range_max" = 22, "remote_ip_prefix" = "0.0.0.0/0"}] // Collegamento a workstation

worker_allowed_ports_2 = [{"protocol" = "tcp", "port_range_min" = 30000, "port_range_max" = 32767, "remote_ip_prefix" = "0.0.0.0/0"}] // Kubernetes

#worker_allowed_ports_3 = [{"protocol" = "udp", "port_range_min" = 8285, "port_range_max" = 8285, "remote_ip_prefix" = "0.0.0.0/0"}, {"protocol" = "udp", "port_range_min" = 8472, "port_range_max" = 8472, "remote_ip_prefix" = "0.0.0.0/0"}, ] 

compute_allowed_ports = [{"protocol" = "tcp", "port_range_min" = 22, "port_range_max" = 22, "remote_ip_prefix" = "0.0.0.0/0"}]
#k8s_master_loadbalancer_enabled = true

#k8s_master_loadbalancer_public_ip = ...

# Force port security to be null. Some cloud providers do not allow to set port security.
# force_null_port_security = false
