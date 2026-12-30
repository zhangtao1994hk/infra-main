# infra-main

多云 Terraform 基础设施仓库（GitOps），按 **云厂商 / 环境 / 组件** 组织资源定义，支持 AWS、GCP 与 Cloudflare。

## 目录结构

```text
infra-main/
├── .github/workflows/
│   ├── terraform-aws.yml      # AWS GitOps (PR plan / main apply)
│   └── terraform-gcp.yml      # GCP GitOps (PR plan / main apply)
├── lives/
│   ├── aws/
│   │   └── dev/
│   │       ├── network/       # VPC、公有子网、IGW、路由表、基础安全组
│   │       └── compute/       # 基础 EC2 服务器（Ubuntu 24.04 LTS）
│   ├── gcp/
│   │   ├── dev/
│   │   │   ├── compute/
│   │   │   ├── gke/
│   │   │   └── network/
│   │   └── prod/
│   │       ├── gke/
│   │       └── network/
│   └── cloudflare/
│       └── dev/
│           └── dns/
└── modules/
    ├── aws-compute/           # AWS EC2 基础服务器模块
    ├── aws-network/           # AWS VPC 与基础网络模块
    ├── cloudflare-dns/        # Cloudflare DNS 记录模块
    ├── gcp-compute/           # GCP GCE 模块
    ├── gcp-gke/               # GCP GKE 模块
    └── gcp-network/           # GCP VPC 网络模块
```

## GitOps 工作流配置

本仓库使用 GitHub Actions（OIDC 无长期密钥认证）：
- 提交 PR 时自动触发 `terraform fmt`、`terraform validate`、`terraform plan` 并评论到 PR。
- 合并到 `main` 分支后自动执行 `terraform apply`。

需要在 GitHub Repository Secrets 中配置以下变量：
- **AWS**：`AWS_ROLE_ARN`（允许 GitHub OIDC 扮演的 IAM Role ARN，具备 S3 State 与 EC2/VPC 权限）
- **GCP**：`GCP_WORKLOAD_IDENTITY_PROVIDER`、`GCP_SERVICE_ACCOUNT`

> 注意：AWS 远程状态默认使用 S3 Bucket `zhangtao-tf-state-aws`（`ap-southeast-2`），首次执行前请确保该 S3 Bucket 已创建。GCP 沿用原有 GCS Bucket `zhangtao-tf-state` 与原有 prefix，不影响存量状态。
