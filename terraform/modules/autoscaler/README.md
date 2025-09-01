# Autoscaler Module Documentation

## Overview

The Autoscaler module is designed to automatically adjust the number of VM instances in response to traffic demands for your Next.js to-do list application deployed on Google Cloud Platform. This module leverages Google Cloud's autoscaling capabilities to ensure that your application remains responsive and cost-effective.

## Features

- Automatically scales the number of VM instances based on CPU utilization or other metrics.
- Configurable scaling policies to define minimum and maximum instance counts.
- Integration with existing compute instance and network modules for seamless deployment.

## Usage

To use the Autoscaler module, include it in your Terraform configuration as follows:

```hcl
module "autoscaler" {
  source              = "../modules/autoscaler"
  project_id         = var.project_id
  region             = var.region
  zone               = var.zone
  instance_group_name = module.compute_instance.instance_group_name
  min_instances      = var.min_instances
  max_instances      = var.max_instances
  target_cpu_utilization = var.target_cpu_utilization
}
```

## Input Variables

| Variable                     | Description                                           | Type   | Default |
|------------------------------|-------------------------------------------------------|--------|---------|
| `project_id`                 | The ID of the Google Cloud project.                  | string | n/a     |
| `region`                     | The region for the autoscaler.                        | string | n/a     |
| `zone`                       | The zone for the autoscaler.                          | string | n/a     |
| `instance_group_name`       | The name of the instance group to scale.              | string | n/a     |
| `min_instances`              | Minimum number of instances to maintain.              | number | 1       |
| `max_instances`              | Maximum number of instances to scale up to.           | number | 10      |
| `target_cpu_utilization`     | Target CPU utilization percentage for scaling.        | number | 0.6     |

## Outputs

| Output                      | Description                                           |
|-----------------------------|-------------------------------------------------------|
| `autoscaler_name`           | The name of the created autoscaler.                  |
| `instance_group_name`       | The name of the instance group associated with the autoscaler. |

## Example

Here is an example of how to define the Autoscaler module in your environment configuration:

```hcl
module "autoscaler" {
  source              = "../modules/autoscaler"
  project_id         = "your-project-id"
  region             = "us-central1"
  zone               = "us-central1-a"
  instance_group_name = module.compute_instance.instance_group_name
  min_instances      = 1
  max_instances      = 5
  target_cpu_utilization = 0.6
}
```

## Notes

- Ensure that the instance group is created before applying the autoscaler module.
- Adjust the `min_instances` and `max_instances` based on your application's expected load and performance requirements.

## Conclusion

The Autoscaler module provides a robust solution for managing the scalability of your Next.js application on Google Cloud Platform. By configuring the autoscaler, you can ensure that your application can handle varying levels of traffic efficiently while optimizing costs.