variable "namespace"             { type = string default = "argocd" }
variable "release_name"          { type = string default = "argo-cd" }
variable "chart_version"         { type = string default = "7.6.12" }
variable "values_yaml_overrides" { type = string }

# список додатків, які треба створити (через локальний чарт)
variable "applications" {
  type = list(object({
    name           = string
    namespace      = string
    kind           = string          # "git" або "helm"
    repoURL        = string
    targetRevision = optional(string, "main")
    chartPath      = optional(string)         # для kind=git
    chart          = optional(string)         # для kind=helm
    chartVersion   = optional(string)         # для kind=helm
    autoSync       = optional(bool, true)
    valueOverrides = optional(map(string), {})# .spec.source.helm.parameters
  }))
}
