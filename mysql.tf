resource "helm_release" "mysql" {
  name             = "mysql"
  repository       = "https://charts.bitnami.com/bitnami"
  chart            = "mysql"
  namespace        = "default"
  create_namespace = false

  depends_on = [
    google_container_node_pool.primary_nodes
  ]

  values = [
    <<-EOT
    architecture: replication
    primary:
      persistence:
        enabled: true
        size: 8Gi
    secondary:
      replicaCount: 2
      persistence:
        enabled: true
        size: 8Gi
    global:
      security:
        allowInsecureImages: True
    image:
      registry: docker.io
      tag: "latest"
      repository: bitnamilegacy/mysql
    EOT
  ]
}
