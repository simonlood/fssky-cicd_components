# variable "resource_names" {
#   description = "Map including resource names"
#   type        = map(any)
# }
variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}
variable "apim_name" {
  description = "Azure name for the APIM instance"
  type        = string
}
variable "keyvault_uri" {
  description = "Url of the key vault used with named values"
  type        = string
  default     = "named values need key vault url"
}
variable "api_name" {
  description = "Azure name for the APIM API"
  type        = string
}
variable "api_revision" {
  description = "API revision number"
  type        = string
  default     = "1"
}
variable "api_version" {
  description = "API version"
  type        = string
  default     = "v1"
}
variable "api_display_name" {
  description = "API display name"
  type        = string
}
variable "api_path" {
  description = "API path, if it needs to be different than api_display_name (if no api_path is defined, then api_display_name is used for path)"
  type        = string
  default     = ""
}
variable "api_description" {
  description = "API description"
  type        = string
  default     = ""
}
variable "api_protocols" {
  description = "API protocols"
  type        = list(string)
  default     = ["https"]
}
variable "api_service_url" {
  description = "API service url"
  type        = string
}
variable "named_values" {
  description = "Map of named value name - key_vault_secret_name pairs"
  type        = map(string)
  default     = {}
}
variable "api_tags" {
  description = "API tags"
  type        = list(string)
}
variable "api_product_ids" {
  description = "List of products which the api is linked to"
  type        = set(string)
}
variable "api_type" {
  description = "Full path to the OpenAPI definition file"
  type        = number // 1=http, 2=soap
  default     = 1
}
variable "api_definition_filepath" {
  description = "Full path to the OpenAPI definition file"
  default     = ""
  type        = string
}
variable "api_policy_filepath" {
  description = "Full path to the API policy xml file"
  type        = string
  default     = ""
}
variable "api_version_set_id" {
  description = "Id of the original API version set, if creating a new version for an exiting API"
  type        = list(string)
  default     = []
}
variable "api_policy_parameters" {
  description = "Api policy template parameters"
  type        = map(string)
  default     = {}
}

variable "api_subscription_required" {
  description = "Api needs subscription"
  type        = bool
  default     = true
}
variable "default_policy_allowed_app_roles" {
  description = "Allowed App Roles for calling api (standard policy oauth2 claim validation)"
  type        = list(string)
  default     = []
}

variable "default_policy_allowed_audience" {
  description = "Api management app reg id or audience that's validated by standard policy"
  type        = string
  default     = ""
}

variable "default_policy_backend_audience" {
  description = "OAuth2 audience for backend authentication (mutually exclusive with default_policy_backend_full_scope)"
  type        = string
  default     = ""
}

variable "default_policy_backend_full_scope" {
  description = "Full OAuth2 scope for backend authentication (mutually exclusive with default_policy_backend_audience)"
  type        = string
  default     = ""
}

variable "default_policy_bypass_jwt_validation" {
  description = "Bypass OAuth2 validation"
  type        = bool
  default     = false
}

variable "default_policy_bypass_backend_oauth2" {
  description = "Bypass OAuth2 backend authentication"
  type        = bool
  default     = false
}

variable "default_policy_bypass_default_policy" {
  description = "Bypass defaul api policy"
  type        = bool
  default     = false
}

variable "public_api" {
  description = "Allow calls from ext app gw"
  type        = bool
  default     = false
}

variable "allow_from_appgw_aux_listener" {
  description = "Allow calls from aux ext app gw"
  type        = bool
  default     = false
}

variable "default_policy_inbound_policy" {
  description = "Additional inbound policy"
  type        = string
  default     = ""
}

variable "default_policy_backend_policy" {
  description = "Additional backend policy"
  type        = string
  default     = ""
}

variable "default_policy_outbound_policy" {
  description = "Additional outbound policy"
  type        = string
  default     = ""
}

variable "default_policy_backend_auth_policy" {
  description = "When default_policy_bypass_backend_oauth2 this sets overriding outbound auth policy"
  type        = string
  default     = ""
}

variable "default_policy_inbound_auth_policy" {
  description = "When default_policy_bypass_backend_oauth2 this sets overriding inbound auth policy"
  type        = string
  default     = ""
}

variable "api_openapi_format" {
  description = "Format of the OpenAPI specification for the API"
  type        = string
  default     = "openapi+json"
}
