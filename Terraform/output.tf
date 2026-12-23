output "jenkins_vm_ips" {
  value = module.jenkins_vms.vm_public_ips
}

output "acr_login_server" {
  value = module.acr.acr_login_server
}

output "aks_cluster_id" {
  value = module.aks.cluster_id
}
