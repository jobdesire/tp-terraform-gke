resource "helm_release" "mysql" {
  name       = "mysql"
  repository = "oci://registry-1.docker.io/bitnamicharts"
  chart      = "mysql"
  version    = "14.0.3"
  namespace  = "default"
  wait       = true
  timeout    = 300

  values = [
    <<-EOT
    architecture: replication
    primary:
      persistence:
        enabled: true
        size: 8Gi
    secondary:
      replicaCount: 1
      persistence:
        enabled: true
        size: 8Gi
    global:
      security:
        allowInsecureImages: true
    image:
      registry: docker.io
      tag: "latest"
      repository: bitnamilegacy/mysql
    EOT
  ]
}
