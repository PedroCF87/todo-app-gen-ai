# Firewall Module Documentation

This README file provides documentation on how to use the Firewall module for the GCP Next.js To-Do application infrastructure. The Firewall module is responsible for creating and managing firewall rules that control the traffic to and from the Google Cloud VM instances.

## Overview

The Firewall module allows you to define firewall rules that specify which traffic is allowed or denied to your VM instances based on specified protocols and ports. This is essential for securing your application and ensuring that only legitimate traffic can reach your instances.

## Usage

To use the Firewall module, include it in your Terraform configuration as follows:

```hcl
module "firewall" {
  source              = "../modules/firewall"
  firewall_rule_name  = "allow-http"
  allowed_ip_ranges   = ["0.0.0.0/0"]
  target_tags         = ["web-server"]
}
```

### Input Variables

The following input variables are available for this module:

- `firewall_rule_name`: (string) The name of the firewall rule.
- `allowed_ip_ranges`: (list(string)) A list of IP ranges that are allowed to access the VM instances.
- `target_tags`: (list(string)) A list of tags that identify the target VM instances for this firewall rule.

### Outputs

This module provides the following outputs:

- `firewall_rule_id`: The ID of the created firewall rule.
- `firewall_rule_name`: The name of the created firewall rule.

## Example

Here is an example of how to define a firewall rule that allows HTTP traffic from any IP address:

```hcl
module "firewall" {
  source              = "../modules/firewall"
  firewall_rule_name  = "allow-http"
  allowed_ip_ranges   = ["0.0.0.0/0"]
  target_tags         = ["web-server"]
}
```

## Best Practices

- Always follow the principle of least privilege when defining allowed IP ranges.
- Use specific IP ranges instead of allowing all traffic (e.g., `0.0.0.0/0`) whenever possible.
- Regularly review and update firewall rules to ensure they meet your security requirements.

## License

This module is licensed under the MIT License. See the LICENSE file for more information.