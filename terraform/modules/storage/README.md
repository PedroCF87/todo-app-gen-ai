# Storage Module Documentation

This README file provides documentation on how to use the Storage module for provisioning Google Cloud Storage resources in the GCP Next.js To-Do application infrastructure.

## Overview

The Storage module is designed to create and manage Google Cloud Storage buckets for storing application data, backups, and other necessary files. It ensures that the storage resources are configured optimally for performance and cost-effectiveness.

## Usage

To use this module, include it in your Terraform configuration as follows:

```hcl
module "storage" {
  source          = "../modules/storage"
  bucket_name     = var.bucket_name
  location        = var.location
  storage_class   = var.storage_class
  versioning      = var.versioning
}
```

## Input Variables

| Variable Name    | Description                                           | Type          | Default       |
|------------------|-------------------------------------------------------|---------------|---------------|
| `bucket_name`    | The name of the Cloud Storage bucket.                | `string`      | n/a           |
| `location`       | The location where the bucket will be created.       | `string`      | `"US"`        |
| `storage_class`  | The storage class for the bucket (e.g., STANDARD).  | `string`      | `"STANDARD"`  |
| `versioning`     | Enable versioning for the bucket (true/false).      | `bool`        | `false`       |

## Outputs

| Output Name      | Description                                           |
|------------------|-------------------------------------------------------|
| `bucket_id`      | The ID of the created Cloud Storage bucket.          |
| `bucket_name`    | The name of the created Cloud Storage bucket.        |
| `bucket_location`| The location of the created Cloud Storage bucket.    |

## Example

Here is an example of how to define the Storage module in your environment configuration:

```hcl
module "storage" {
  source          = "../modules/storage"
  bucket_name     = "my-todo-app-bucket"
  location        = "US"
  storage_class   = "STANDARD"
  versioning      = true
}
```

## Notes

- Ensure that the bucket name is globally unique across all Google Cloud Storage buckets.
- Review Google Cloud Storage pricing to choose the appropriate storage class based on your application's needs.

## Author

This module was created as part of the GCP Next.js To-Do application infrastructure project. For any questions or issues, please contact the project maintainers.