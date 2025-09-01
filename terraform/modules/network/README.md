# Network Module Documentation

This README file provides documentation on how to use the Network module for the GCP Next.js To-Do application. This module is responsible for setting up the necessary networking infrastructure, including Virtual Private Cloud (VPC) and subnets.

## Overview

The Network module provisions a VPC and associated subnets to ensure that the application components can communicate securely and efficiently. It is designed to be reusable and configurable for different environments (e.g., development, production).

## Usage

To use this module, include it in your Terraform configuration as follows:

```hcl
module "network" {
  source          = "../modules/network"
  network_name    = var.network_name
  subnet_cidr     = var.subnet_cidr
  region          = var.region
}
```

## Input Variables

| Variable Name   | Type         | Description                                      | Default Value |
|------------------|--------------|--------------------------------------------------|---------------|
| `network_name`   | `string`     | The name of the VPC network to create.          | `my-vpc`      |
| `subnet_cidr`    | `string`     | The CIDR range for the subnet.                  | `10.0.0.0/24` |
| `region`         | `string`     | The GCP region where the resources will be created. | `us-central1` |

## Outputs

| Output Name      | Description                                      |
|------------------|--------------------------------------------------|
| `network_id`     | The ID of the created VPC network.               |
| `subnet_ids`     | The IDs of the created subnets.                  |

## Example

Here is an example of how to define the network module in your environment-specific Terraform configuration:

```hcl
module "network" {
  source          = "../modules/network"
  network_name    = "my-todo-app-network"
  subnet_cidr     = "10.0.1.0/24"
  region          = "us-central1"
}
```

## Best Practices

- Ensure that the CIDR ranges for your subnets do not overlap with other networks in your organization.
- Use descriptive names for your network resources to facilitate easier management and identification.

## License

This module is licensed under the MIT License. See the LICENSE file for more details.