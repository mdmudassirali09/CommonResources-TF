data "azuread_application" "deployment" {
  count        = (!(var.selector.apps == "Yes") && var.selector.spn == "Yes") ? 1 : 0
  display_name = "${var.rg_name}-deployment-app"
}
# Get DevOps Project Data
data "azuredevops_project" "project" {
  count = var.selector.spn == "Yes" ? 1 : 0
  name  = var.project
}
# Get Subscription Data
data "azurerm_subscription" "current" {
  count = var.selector.spn == "Yes" ? 1 : 0
}
# Create DevOps Service Connection
resource "azuredevops_serviceendpoint_azurerm" "spn" {
  count                                  = var.selector.spn == "Yes" ? 1 : 0
  project_id                             = data.azuredevops_project.project[0].id
  service_endpoint_name                  = "${var.rg_name}-SPN"
  service_endpoint_authentication_scheme = "WorkloadIdentityFederation"
  credentials {
    serviceprincipalid = try(azuread_application.deployment[0].client_id, data.azuread_application.deployment[0].client_id)
  }
  azurerm_spn_tenantid      = data.azurerm_subscription.current[0].tenant_id
  azurerm_subscription_id   = data.azurerm_subscription.current[0].subscription_id
  azurerm_subscription_name = data.azurerm_subscription.current[0].display_name
}
# Authorize DevOps Service Connection to All Pipelines
resource "azuredevops_pipeline_authorization" "spn" {
  count       = var.selector.spn == "Yes" ? 1 : 0
  type        = "endpoint"
  project_id  = data.azuredevops_project.project[0].id
  resource_id = azuredevops_serviceendpoint_azurerm.spn[0].id
}
# Create Federated Credential for Deployment App
resource "azuread_application_federated_identity_credential" "spn" {
  count          = var.selector.spn == "Yes" ? 1 : 0
  application_id = azuread_application.deployment[0].id
  display_name   = var.rg_name
  description    = "Deployments for ${var.rg_name}"
  audiences      = ["api://AzureADTokenExchange"]
  issuer         = azuredevops_serviceendpoint_azurerm.spn[0].workload_identity_federation_issuer
  subject        = azuredevops_serviceendpoint_azurerm.spn[0].workload_identity_federation_subject
}