terraform {
  required_version = ">= 1.5.0"
}


locals {
  # JSON payload (as a string)
  payload = jsonencode({
    first_name        = "Brandon"
    last_name         = "Chang"
    email             = "instruqt+1908654@illumio.com"
    company_name      = "Illumio Test TD1"
    domain            = "console.illum.io"
    preferred_region  = "amer"
    country_code      = "US"
    pce_fqdn          = "poc4.illum.io"
    store_rbac        = true
    optional_features = ["magiclinks_enabled"]
    settings = {
      auth = {
        passkeys = {
          enabled = true
        }
        passwords = {
          enabled = true
        }
      }
    }
    licenses = {
      insights = {
        type               = "PAID"
        start              = "2025-07-15T00:00:00Z"
        end                = "2026-07-31T23:59:59Z"
        name               = "Illumio Insights Free Trial"
        planName           = "Insights Trial Plan"
        workloadsLicensed  = 1
      }
    }
    generateApiKey    = true
  })
}

resource "local_file" "payload_file" {
  filename = "${path.module}/payload.json"
  content  = local.payload
}


resource "null_resource" "curl_post" {
  # Create a temporary directory for output
  provisioner "local-exec" {
    command = <<EOT
curl -s -X POST "${var.url}" \
  -H "Authorization: ${var.api_token}" \
  -H "Content-Type: application/json" \
  -d @${local_file.payload_file.filename} \
  -o "${var.output_file}" \
  -w "\\nHTTP_STATUS:%%{http_code}\\n"
EOT
  }
}

data "local_file" "responsejson" {
  filename = var.output_file
  depends_on = [null_resource.curl_post]
}

locals {
  response = try(jsondecode(data.local_file.responsejson.content), {})
}
