# Monitoring Module Documentation

## Overview

The Monitoring module is designed to set up monitoring and logging for security events in your Google Cloud Platform (GCP) environment. This module helps ensure that your application is running smoothly and that any security incidents are detected and logged appropriately.

## Features

- Integration with Google Cloud Monitoring and Logging services.
- Configuration of alerting policies for critical metrics.
- Setup of logging sinks to export logs to Cloud Storage or BigQuery for analysis.

## Usage

To use the Monitoring module, include it in your Terraform configuration as follows:

```hcl
module "monitoring" {
  source = "../modules/monitoring"

  # Input variables
  project_id = var.project_id
  location   = var.location
  alert_email = var.alert_email
}
```

## Input Variables

| Variable      | Description                                      | Type   | Default | Required |
|---------------|--------------------------------------------------|--------|---------|----------|
| `project_id`  | The ID of the GCP project where resources will be created. | string | n/a     | yes      |
| `location`    | The location for the monitoring resources.      | string | n/a     | yes      |
| `alert_email` | Email address to receive alerts.                 | string | n/a     | yes      |

## Outputs

| Output        | Description                                      |
|---------------|--------------------------------------------------|
| `monitoring_sink` | The logging sink created for exporting logs.  |
| `alert_policy_id` | The ID of the alert policy created.           |

## Example

Here is an example of how to configure the Monitoring module in your environment:

```hcl
module "monitoring" {
  source = "../modules/monitoring"

  project_id  = "your-gcp-project-id"
  location    = "us-central1"
  alert_email = "your-email@example.com"
}
```

## Best Practices

- Ensure that you have the necessary IAM permissions to create monitoring and logging resources.
- Regularly review and update alerting policies to align with your application's performance and security requirements.
- Utilize logging sinks to store logs in a secure and cost-effective manner for future analysis.

## Additional Resources

- [Google Cloud Monitoring Documentation](https://cloud.google.com/monitoring/docs)
- [Google Cloud Logging Documentation](https://cloud.google.com/logging/docs)

This README provides a comprehensive guide to using the Monitoring module effectively within your GCP infrastructure.