# Compute Instance Module

This module provisions a Google Cloud VM instance optimized for running Node.js applications. It includes configurations for instance type, boot disk, and network interface settings.

## Usage

To use this module, include it in your Terraform configuration as follows:

```hcl
module "compute_instance" {
  source        = "../modules/compute_instance"
  instance_name = "my-nodejs-instance"
  machine_type  = "e2-medium"
  zone          = "us-central1-a"
  network       = module.network.network_name
  subnet        = module.network.subnet_name
}
```

## Input Variables

| Variable Name     | Description                                           | Type   | Default       |
|-------------------|-------------------------------------------------------|--------|---------------|
| `instance_name`   | The name of the VM instance.                          | string | n/a           |
| `machine_type`    | The type of machine to use for the instance.         | string | "e2-medium"   |
| `zone`            | The zone in which to create the instance.            | string | "us-central1-a" |
| `network`         | The name of the network to attach the instance to.   | string | n/a           |
| `subnet`          | The name of the subnet to attach the instance to.    | string | n/a           |

## Outputs

This module will output the following values:

| Output Name       | Description                                           |
|-------------------|-------------------------------------------------------|
| `instance_id`     | The ID of the created VM instance.                   |
| `public_ip`       | The public IP address of the created VM instance.    |

## Example

Here is an example of how to call this module in your environment configuration:

```hcl
module "compute_instance" {
  source        = "../modules/compute_instance"
  instance_name = "my-nodejs-app"
  machine_type  = "e2-standard-2"
  zone          = "us-central1-b"
  network       = module.network.network_name
  subnet        = module.network.subnet_name
}
```

## Notes

- Ensure that the network and subnet modules are called before this module to provide the necessary network configuration.
- Adjust the `machine_type` based on your application's performance requirements and expected load.