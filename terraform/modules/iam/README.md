# IAM Module Documentation

This directory contains the Terraform configuration for managing Identity and Access Management (IAM) roles and permissions in Google Cloud Platform (GCP). The IAM module ensures that resources are accessed following the least-privilege principle, providing only the necessary permissions to users and services.

## Overview

The IAM module allows you to define and manage IAM roles and permissions for your GCP resources. This is crucial for maintaining security and compliance within your cloud environment.

## Usage

To use this module, include it in your Terraform configuration as follows:

```hcl
module "iam" {
  source = "../modules/iam"

  # Define your variables here
  project_id = var.project_id
  roles      = var.roles
  members    = var.members
}
```

## Input Variables

- `project_id`: (Required) The ID of the GCP project where the IAM roles will be applied.
- `roles`: (Required) A list of roles to be assigned to the specified members.
- `members`: (Required) A list of members (users, service accounts, etc.) to whom the roles will be assigned.

## Outputs

- `iam_policy`: The IAM policy that has been applied to the project, including the roles and members.

## Example

Here is an example of how to define IAM roles for a service account:

```hcl
module "iam" {
  source = "../modules/iam"

  project_id = "my-gcp-project"
  roles      = ["roles/viewer", "roles/editor"]
  members    = ["serviceAccount:my-service-account@my-gcp-project.iam.gserviceaccount.com"]
}
```

## Best Practices

- Always follow the principle of least privilege when assigning roles.
- Regularly review IAM policies and permissions to ensure they are up to date.
- Use predefined roles whenever possible, and create custom roles only when necessary.

## License

This module is open-source and available under the MIT License.