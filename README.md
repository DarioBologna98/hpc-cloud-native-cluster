# Cloud-Native HPC Infrastructure: Kubernetes on Adacloud

Questo repository contiene il codice sviluppato per la tesi di Laurea Magistrale in Ingegneria Informatica. 
L'obiettivo del progetto è l'automazione del deployment di un cluster Kubernetes sfruttando l'infrastruttura OpenStack di **Adacloud (Cineca)**.

## Architettura del Sistema

Il progetto segue un approccio **Infrastructure-as-Code (IaC)** diviso in tre fasi logiche:

1.  **Provisioning (Terraform):** Definizione e creazione delle risorse virtuali (Compute, Network, Storage) su Adacloud.
2.  **Configuration Management (Ansible):** Installazione del runtime di Kubernetes, dei componenti di networking (Flannel) e gestione dei pacchetti (Helm).
3.  **Personalizzazione del cluster (Helm/K8s Manifest):** Creazione delle risorse all'interno di Kubernetes per il completamento e l'arricchimento del cluster


## Struttura del Repository

* `kubespray/contrib/terraform/openstack/`: Script per la creazione delle istanze dell'infrastruttura su Openstack.
* `kubespray/inventory/d-proto/group_vars/`: Configurazione del deploy K8s.
* `config_progetto_tesi/`: Script per la personalizzazione dei plugin del cluster K8s.

## Guida al Deployment

### 1. Prerequisiti
* Terraform (v0.12+)
* Ansible (v2.17.3)
* Disporre di credenziali per un progetto su OpenStack, oltre all'avere a disposizione una immagine Glance, almeno un floating IP e una quota compute adeguata.
* Coppia di chiavi ssh

### 2. Installazione e Configurazione
I dettagli tecnici sono descritti approfonditamente nell'elaborato della tesi, al capitolo relativo all'implementazione
