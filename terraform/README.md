# gcp-nextjs-todo-terraform

This repository contains Terraform configurations for deploying a Next.js to-do list application on Google Cloud Platform (GCP). The infrastructure is designed to be secure, scalable, and cost-effective, following best practices in Infrastructure as Code (IaC).

## Project Structure

The project is organized into modules and environments:

- **modules/**: Contains reusable Terraform modules for various components of the infrastructure.
  - **compute_instance/**: Configuration for Google Cloud VM instances optimized for Node.js applications.
  - **network/**: Configuration for VPC and subnet setup.
  - **firewall/**: Configuration for firewall rules to control traffic.
  - **storage/**: Configuration for Cloud Storage buckets for backups.
  - **iam/**: Configuration for IAM roles and permissions.
  - **ssl/**: Configuration for managing SSL/TLS certificates.
  - **monitoring/**: Configuration for monitoring and logging.
  - **autoscaler/**: Configuration for auto-scaling VM instances based on traffic.

- **environments/**: Contains environment-specific configurations for development and production.
  - **dev/**: Development environment configurations.
  - **prod/**: Production environment configurations.

- **scripts/**: Contains startup scripts for VM instances.

## Getting Started

### Prerequisites

- Terraform installed on your local machine.
- Google Cloud SDK installed and configured.
- A GCP project with billing enabled.

### Setup Instructions

1. Clone the repository:
   ```
   git clone <repository-url>
   cd gcp-nextjs-todo-terraform
   ```

2. Configure your GCP credentials:
   ```
   gcloud auth login
   gcloud config set project <your-project-id>
   ```

3. Navigate to the desired environment (e.g., `dev` or `prod`):
   ```
   cd environments/dev
   ```

4. Initialize Terraform:
   ```
   tofu init
   ```

5. Review the planned changes:
   ```
   tofu plan
   ```

6. Apply the configuration to provision the infrastructure:
   ```
   tofu apply
   ```

> **Atenção:**
> Certifique-se de que cada output, variável e recurso seja definido apenas uma vez por módulo.
> Duplicidades em arquivos como `main.tf` e `outputs.tf` dentro dos módulos causarão erro de execução.

### Usage Examples

- To create a new VM instance, modify the variables in the `variables.tf` file within the `compute_instance` module.
- To set up firewall rules, adjust the configurations in the `firewall` module.

## Security Considerations

- Follow the least-privilege principle when assigning IAM roles.
- Ensure that firewall rules are configured to allow only necessary traffic.

## Cost Management

- Use preemptible instances where appropriate to reduce costs.
- Implement resource tagging for better cost tracking.

## Monitoring and Logging

- Set up monitoring and alerting to track the health and performance of the application.
- Regularly review logs for security events and operational insights.

## Backup and Disaster Recovery

- Implement backup strategies for critical data stored in Cloud Storage.
- Regularly test disaster recovery procedures to ensure business continuity.

## Contributing

Contributions are welcome! Please submit a pull request or open an issue for any enhancements or bug fixes.

## License

This project is licensed under the MIT License. See the LICENSE file for details.