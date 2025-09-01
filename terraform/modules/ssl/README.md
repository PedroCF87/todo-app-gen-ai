# SSL Module for Terraform

This module manages SSL/TLS certificates for secure communication in your Google Cloud Platform environment. It allows you to provision and manage certificates that can be used with your applications to ensure encrypted traffic.

## Usage

To use this module, include it in your Terraform configuration as follows:

```hcl
module "ssl" {
  source     = "../modules/ssl"
  certificate_name = "your-certificate-name"
  domain_name      = "your-domain.com"
  private_key      = file("path/to/your/private.key")
  certificate      = file("path/to/your/certificate.crt")
  chain_certificate = file("path/to/your/chain.crt")
}
```

## Input Variables

| Variable              | Description                                           | Type   | Default | Required |
|----------------------|-------------------------------------------------------|--------|---------|----------|
| `certificate_name`   | The name of the SSL certificate.                      | string | n/a     | yes      |
| `domain_name`        | The domain name for the SSL certificate.             | string | n/a     | yes      |
| `private_key`        | The private key for the SSL certificate.             | string | n/a     | yes      |
| `certificate`        | The SSL certificate file content.                     | string | n/a     | yes      |
| `chain_certificate`  | The chain certificate file content (if applicable).  | string | ""      | no       |

## Outputs

| Output                | Description                                           |
|----------------------|-------------------------------------------------------|
| `certificate_id`     | The ID of the created SSL certificate.                |
| `certificate_name`   | The name of the SSL certificate.                      |
| `domain_name`        | The domain name associated with the SSL certificate.  |

## Example

Here is an example of how to use the SSL module in your Terraform configuration:

```hcl
module "ssl" {
  source     = "../modules/ssl"
  certificate_name = "my-ssl-cert"
  domain_name      = "example.com"
  private_key      = file("secrets/private.key")
  certificate      = file("secrets/certificate.crt")
  chain_certificate = file("secrets/chain.crt")
}
```

## Notes

- Ensure that the private key and certificate files are securely stored and accessible to the Terraform process.
- This module assumes that you have the necessary permissions to create SSL certificates in your Google Cloud project.