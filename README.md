# infra-main

这是一个 Terraform 基础设施仓库，按环境和模块组织云资源定义。

## 目录结构

- `lives/`
  - 按环境划分部署目录
  - `dev/`：开发环境
    - `compute/`、`data/`、`dns/`、`gke/`、`network/`
  - `prod/`：生产环境
    - `gke/`、`network/`
  - `staging/`：预发布环境

- `modules/`
  - 可复用模块目录
  - `cloudflare-dns/`
  - `gcp-compute/`
  - `gcp-gke/`
  - `gcp-network/`

## 说明

本仓库用于管理多环境的 GCP 和 Cloudflare 基础设施。

- `lives/*` 中放置每个环境的 Terraform 配置和状态文件。
- `modules/*` 中定义可以在多个环境复用的模块。

## 约定

- 开发环境目录通常包含更多子目录，用于单独管理计算、网络、DNS、GKE 等资源。
- 生产和预发布环境目录通常只包含必要的资源配置。

## 进入点建议

1. 查看 `lives/dev/` 下的 `providers.tf` 和 `main.tf` 了解当前环境配置。
2. 审查 `modules/` 中的模块输入输出定义。
3. 根据需要在对应环境目录下执行 `terraform init` / `terraform plan` / `terraform apply`。

> 注意：当前仓库中部分环境目录可能包含 `terraform.tfstate` 文件，实际使用时请确认状态是否已迁移到远程后端。