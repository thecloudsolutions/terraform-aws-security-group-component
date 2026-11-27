<!-- markdownlint-disable -->
[![Release](https://img.shields.io/github/v/release/thecloudsolutions/terraform-aws-security-group-component?style=for-the-badge&color=6150E8)](https://github.com/thecloudsolutions/terraform-aws-security-group-component/releases)
[![Commit](https://img.shields.io/github/last-commit/thecloudsolutions/terraform-aws-security-group-component?style=for-the-badge&color=FF9800)](https://github.com/thecloudsolutions/terraform-aws-security-group-component/commits)
[![Issues](https://img.shields.io/github/issues/thecloudsolutions/terraform-aws-security-group-component?style=for-the-badge&color=BB019E)](https://github.com/thecloudsolutions/terraform-aws-security-group-component/issues)
[![Terraform](https://img.shields.io/badge/IaC-Terraform-009FD2?style=for-the-badge)](#requirements)
[![License](https://img.shields.io/github/license/thecloudsolutions/terraform-aws-security-group-component?style=for-the-badge&color=3FB950)](https://github.com/thecloudsolutions/terraform-aws-security-group-component/blob/main/LICENSE)

# terraform-aws-security-group-component

[![Cloud Solutions Banner][banner]](https://thecloudsolutions.com/)

[![Sponsor Us](https://img.shields.io/badge/sponsor_us-FF9800?style=for-the-badge)](https://github.com/sponsors/thecloudsolutions)
[![Hire Us](https://img.shields.io/badge/hire_us-009FD2?style=for-the-badge)](https://thecloudsolutions.com/contact-us)
[![Maintained By](https://img.shields.io/badge/maintained_by-Cloud_Solutions-6150E8?style=for-the-badge)](https://thecloudsolutions.com/)

## Description

Terraform component that creates and manages Amazon EC2 security groups, ingress and egress rules, and VPC associations. Supports IPv4 and IPv6 CIDRs, prefix lists, security group references, and exclusive rule management.

## Variable Naming

In all Cloud Solutions **components** and **modules**, we intentionally use the _map suffix for input variables that accept map(object(...)).

For example:
```hcl
variable "security_group_map" {
  type        = map(object({ ... }))
  description = "Keyed collection of security_group definitions"
}
```
⚠️ This is a deliberate deviation from [Terraform Style Guide](https://developer.hashicorp.com/terraform/language/syntax/style).

We fully acknowledge that this naming convention does not follow the Terraform style guide, which recommends naming variables based on what they represent, not how they're implemented. We understand this, and want to emphasize:

1. This is a deliberate, informed decision, not an oversight.
2. Our primary goal is clarity and consistency for developers using our modules.
3. The intent is to give users immediate understanding of what kind of structure they're supplying.

### ✅ Why we made this decision (for our components and modules only)

This convention exists only within our components and modules structure. Here's why it works well for us:

1. Instant clarity for users - The _map suffix immediately signals that the variable supports multiple instances, each keyed by name. This avoids confusion around whether a variable is singular or plural.
2. Uniformity across all resources - Instead of struggling with awkward plurals (like kmses, rdses, vpcs, cloudfronts, account_managements) or inconsistent suffixes (_configs, _definitions, etc.), we use one simple, predictable pattern.
3. Avoids naming collisions - The _map suffix never conflicts with native Terraform or AWS resource types.
4. Future-proof for contributors - When contributors see _map, they can safely assume the structure is a map(object(...)) without checking variables.tf.

### 🙌 What this means for contributors

If you're contributing to Cloud Solutions components or modules, please:

1. Use the _map suffix when introducing a new map(object(...)) variable.
2. Follow the naming pattern consistently: rds_map, vpc_map, cloudfront_map, etc.
3. Don't apply this convention to Terraform projects outside components or modules - it's a local convention, not a global best practice.

If you have strong opinions or ideas for evolving this standard, you're welcome to open a discussion.

## Usage

```hcl
module "terraform-aws-security-group-component" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-security-group-component.git"
  # Cloud Solutions recommends to pin every module to a specific version
  # ?ref=x.x.x

  # Required variables
  security_group_map = {
    key = <value>
  }
}
```

> [!IMPORTANT]
> In our examples we don't pin modules to specific versions to keep the documentation aligned with the latest releases.
> However, for your own projects, we recommend to pin each module to the exact version you're using. This approach helps maintain the stability of your infrastructure.
> Additionally, adopting a structured process for version updates will help prevent unexpected changes.

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.15.8 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.60.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_security_group"></a> [security\_group](#module\_security\_group) | ./module | n/a |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_security_group_map"></a> [security\_group\_map](#input\_security\_group\_map) | Keyed collection of security-group definitions | <pre>map(object({<br/>    security_group = optional(object({<br/>      region      = optional(string)<br/>      description = optional(string)<br/><br/>      egress = optional(list(object({<br/>        from_port        = number<br/>        to_port          = number<br/>        protocol         = string<br/>        cidr_blocks      = optional(list(string))<br/>        description      = optional(string)<br/>        ipv6_cidr_blocks = optional(list(string))<br/>        prefix_list_ids  = optional(list(string))<br/>        security_groups  = optional(list(string))<br/>        self             = optional(bool)<br/>      })), [])<br/><br/>      ingress = optional(list(object({<br/>        from_port        = number<br/>        to_port          = number<br/>        protocol         = string<br/>        cidr_blocks      = optional(list(string))<br/>        description      = optional(string)<br/>        ipv6_cidr_blocks = optional(list(string))<br/>        prefix_list_ids  = optional(list(string))<br/>        security_groups  = optional(list(string))<br/>        self             = optional(bool)<br/>      })), [])<br/><br/>      name_prefix            = optional(string)<br/>      name                   = optional(string)<br/>      revoke_rules_on_delete = optional(bool)<br/>      vpc_id                 = optional(string)<br/><br/>      timeouts = optional(object({<br/>        create = optional(string)<br/>        delete = optional(string)<br/>      }))<br/><br/>      tags = optional(map(string))<br/>    }))<br/><br/>    rules = optional(list(object({<br/>      region                    = optional(string)<br/>      from_port                 = number<br/>      protocol                  = string<br/>      to_port                   = number<br/>      type                      = string<br/>      security_group_id         = optional(string)<br/>      cidr_blocks               = optional(list(string))<br/>      description               = optional(string)<br/>      ipv6_cidr_blocks          = optional(list(string))<br/>      prefix_list_ids           = optional(list(string))<br/>      self                      = optional(bool)<br/>      source_security_group_id  = optional(string)<br/>      source_security_group_ids = optional(list(string), [])<br/><br/>      timeouts = optional(object({<br/>        create = optional(string)<br/>      }))<br/>    })), [])<br/><br/>    egress_rules = optional(map(object({<br/>      # Defaults to egress; ingress_egress and egress_ingress create both directions.<br/>      type                          = optional(string, "egress")<br/>      region                        = optional(string)<br/>      ip_protocol                   = string<br/>      security_group_id             = optional(string)<br/>      cidr_ipv4                     = optional(string)<br/>      cidr_ipv6                     = optional(string)<br/>      description                   = optional(string)<br/>      from_port                     = optional(number)<br/>      prefix_list_id                = optional(string)<br/>      referenced_security_group_id  = optional(string)<br/>      referenced_security_group_ids = optional(list(string), [])<br/>      self                          = optional(bool, false)<br/>      tags                          = optional(map(string))<br/>      to_port                       = optional(number)<br/>    })), {})<br/><br/>    ingress_rules = optional(map(object({<br/>      # Defaults to ingress; ingress_egress and egress_ingress create both directions.<br/>      type                          = optional(string, "ingress")<br/>      region                        = optional(string)<br/>      ip_protocol                   = string<br/>      security_group_id             = optional(string)<br/>      cidr_ipv4                     = optional(string)<br/>      cidr_ipv6                     = optional(string)<br/>      description                   = optional(string)<br/>      from_port                     = optional(number)<br/>      prefix_list_id                = optional(string)<br/>      referenced_security_group_id  = optional(string)<br/>      referenced_security_group_ids = optional(list(string), [])<br/>      self                          = optional(bool, false)<br/>      tags                          = optional(map(string))<br/>      to_port                       = optional(number)<br/>    })), {})<br/><br/>    rules_exclusive = optional(object({<br/>      # List bidirectional rule keys in both custom-name sets to retain both directions.<br/>      region                    = optional(string)<br/>      security_group_id         = optional(string)<br/>      egress_rule_ids           = set(string)<br/>      egress_rule_custom_names  = optional(set(string), [])<br/>      ingress_rule_ids          = set(string)<br/>      ingress_rule_custom_names = optional(set(string), [])<br/>    }))<br/><br/>    vpc_associations = optional(map(object({<br/>      region            = optional(string)<br/>      security_group_id = optional(string)<br/>      vpc_id            = string<br/><br/>      timeouts = optional(object({<br/>        create = optional(string)<br/>        delete = optional(string)<br/>      }))<br/>    })), {})<br/>  }))</pre> | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_security_group_security_group_arns"></a> [security\_group\_security\_group\_arns](#output\_security\_group\_security\_group\_arns) | ARN of the security group. |
| <a name="output_security_group_security_group_ids"></a> [security\_group\_security\_group\_ids](#output\_security\_group\_security\_group\_ids) | ID of the security group. |
| <a name="output_security_group_security_group_owner_ids"></a> [security\_group\_security\_group\_owner\_ids](#output\_security\_group\_security\_group\_owner\_ids) | Owner ID. |
| <a name="output_security_group_security_group_names"></a> [security\_group\_security\_group\_names](#output\_security\_group\_security\_group\_names) | Name of the security group. |
| <a name="output_security_group_security_group_vpc_ids"></a> [security\_group\_security\_group\_vpc\_ids](#output\_security\_group\_security\_group\_vpc\_ids) | VPC ID of the security group. |
| <a name="output_security_group_security_group_tags_all"></a> [security\_group\_security\_group\_tags\_all](#output\_security\_group\_security\_group\_tags\_all) | A map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block. |
| <a name="output_security_group_rule_ids"></a> [security\_group\_rule\_ids](#output\_security\_group\_rule\_ids) | ID of the security group rule. |
| <a name="output_security_group_rule_security_group_rule_ids"></a> [security\_group\_rule\_security\_group\_rule\_ids](#output\_security\_group\_rule\_security\_group\_rule\_ids) | AWS security group rule IDs when each legacy resource has a single source or destination; otherwise empty. |
| <a name="output_security_group_ingress_rule_arns"></a> [security\_group\_ingress\_rule\_arns](#output\_security\_group\_ingress\_rule\_arns) | The Amazon Resource Name (ARN) of the security group rule. |
| <a name="output_security_group_ingress_rule_ids"></a> [security\_group\_ingress\_rule\_ids](#output\_security\_group\_ingress\_rule\_ids) | The ID of the security group rule. |
| <a name="output_security_group_ingress_rule_tags_all"></a> [security\_group\_ingress\_rule\_tags\_all](#output\_security\_group\_ingress\_rule\_tags\_all) | A map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block. |
| <a name="output_security_group_egress_rule_arns"></a> [security\_group\_egress\_rule\_arns](#output\_security\_group\_egress\_rule\_arns) | The Amazon Resource Name (ARN) of the security group rule. |
| <a name="output_security_group_egress_rule_ids"></a> [security\_group\_egress\_rule\_ids](#output\_security\_group\_egress\_rule\_ids) | The ID of the security group rule. |
| <a name="output_security_group_egress_rule_tags_all"></a> [security\_group\_egress\_rule\_tags\_all](#output\_security\_group\_egress\_rule\_tags\_all) | A map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block. |
| <a name="output_security_group_vpc_association_states"></a> [security\_group\_vpc\_association\_states](#output\_security\_group\_vpc\_association\_states) | States of the VPC associations. |

## Quick Start

The project is under active development, and we welcome all contributors! 🎉
  
Before you start, please review our [Contributor Guidelines](https://github.com/thecloudsolutions/.github/blob/main/CONTRIBUTING.md) to understand the expectations and processes.
  
Follow these steps to get started:
  
---
  
### 1. **Fork the Repository**
- Click the **"Fork"** button on the repository's GitHub page to create a copy under your GitHub account.

> [!TIP]
> If you're new to GitHub, check out the [GitHub Docs](https://docs.github.com/en/get-started) to familiarize yourself with key concepts like forking, branching, and pull requests.
  
### 2. **Clone the Fork**
- Clone your fork to your local machine using:
  ```bash
  git clone https://github.com/<your-username>/<repository-name>.git
  ```
  
### 3. **Create a Branch**
- Create a new branch for your contribution:
  ```bash
  git checkout -b your-feature-name
  ```
  
### 4. **Make Changes**
- Implement your changes in the codebase.
- Ensure you follow the project's style guide and standards.
  
> [!WARNING]
> Always adhere to the project's coding standards and best practices outlined in the [CONTRIBUTING.md](https://github.com/thecloudsolutions/.github/blob/main/CONTRIBUTING.md) file.
    
### 5. **Test Your Changes**
- Run tests to verify your changes locally.
- Follow any project-specific testing instructions.
    
### 6. **Commit Your Changes**
- Stage and commit your changes with a clear and concise message:
  ```bash
  git add .
  git commit -m "Add description of the change"
  ```

> [!NOTE]
> Use meaningful commit messages in the present tense (e.g., "Add feature X" instead of "Added feature X").
  
### 7. **Push Your Branch**
- Push your branch to your fork:
  ```bash
  git push origin your-feature-name
  ```
    
### 8. **Open a Pull Request (PR)**
- Navigate to the original repository and click the **"New Pull Request"** button.
- Select your branch and submit your PR following the [Pull Request template](https://github.com/thecloudsolutions/.github/blob/main/.github/PULL_REQUEST_TEMPLATE/pull_request_template.md).
- Use keywords like `Closes #123` to link your PR to a related issue.
  
### **🎉 Congratulations, you’ve made your first contribution! 🎉**  
We appreciate your effort and look forward to reviewing your work.

## About Us

**Cloud Solutions: Innovating Open Source for AWS & DevOps**

Cloud Solutions creates and maintains free, open-source tools to help startups thrive in the AWS Cloud and DevOps space. Our mission is to make advanced technology accessible to businesses of all sizes.

With years of experience and a commitment to innovation, we design solutions that simplify workflows, encourage collaboration, and drive growth - removing cost barriers along the way. Every contribution brings us closer to a future where technology empowers all.

Your support makes everything we do possible.

Thank you for being part of our journey to empower innovation and build a stronger Open Source future!

## Contributing

The project is under active development, and we welcome all contributors! 🎉 

Before you start, please review our [Contributor Guidelines](CONTRIBUTING.md) to understand the expectations and processes.

## Blog

Link to our [blog](https://thecloudsolutions.com/blog), where you can explore in-depth articles. Gain valuable insights and expert analysis on AWS cloud solution strategies and trends.

## License

The project is 100% Open Source and licensed under the [APACHE2](LICENSE).

## Trademarks

All other trademarks referenced herein are the property of their respective owners.

## Copyrights

Copyright © 2020-2026 [Cloud Solutions](https://thecloudsolutions.com)

[banner]: https://github.com/thecloudsolutions/.github/blob/main/profile/banner.png