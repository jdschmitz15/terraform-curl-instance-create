# Define the variable for the token
variable "api_token" {
  description = "Bearer token used for Authorization header"
  type        = string
  sensitive   = true
}


variable "output_file" {
  description = "Curl output file from API call"
  type        = string
  sensitive   = true
  default     = "./response.json"
}

variable "url" {
  description = "url used for API call"
  type        = string
  sensitive   = true
  default     = "https://census.console.illum.io/api/signup"
}
