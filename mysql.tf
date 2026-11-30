resource "helm_release" "mysql" {
  name       = "mysql"
  namespace  = "default"
  repository = "oci://registry-1.docker.io/bitnamicharts"
  chart      = "mysql"
  wait       = true
  timeout    = 300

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
          allowInsecureImages: true
      image:
        registry: docker.io
        tag: "latest"
        repository: bitnamilegacy/mysql
    EOT
  ]
}
