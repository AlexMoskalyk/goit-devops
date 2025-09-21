resource "kubernetes_namespace" "ns" {
  metadata { name = var.namespace }
}

resource "helm_release" "argo_cd" {
  name       = var.release_name
  namespace  = var.namespace
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  version    = var.chart_version
  values     = [ var.values_yaml_overrides ]
  depends_on = [kubernetes_namespace.ns]
}

resource "helm_release" "apps" {
  name      = "apps"
  namespace = var.namespace
  chart     = "${path.module}/charts"

  values = [
    yamlencode({
      applications = var.applications
    })
  ]

  depends_on = [helm_release.argo_cd]
}
