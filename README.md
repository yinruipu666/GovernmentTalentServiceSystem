# GovernmentTalentServiceSystem

政府人才服务系统项目仓库。

## 项目简介

本仓库用于存放「政府人才服务系统」的项目源码与相关文档。

## 目录结构

```text
GovernmentTalentServiceSystem/
├── README.md          # 项目说明文档
└── （后续补充源码目录）
```

## 环境要求

- Git 2.56+
- 开发环境与依赖：待项目源码导入后补充

## 克隆仓库

```bash
git clone https://github.com/yinruipu666/GovernmentTalentServiceSystem.git
```

## 使用说明

```bash
# 拉取最新代码
git pull

# 查看变更状态
git status

# 提交并推送
git add .
git commit -m "提交说明"
git push
```

## 分支约定

- `main`：主分支，保持可运行状态
- 功能开发建议新建 `feature/xxx` 分支，完成后合并回 `main`

## CI/CD 自动部署

仓库已配置 GitHub Actions 自动部署：每次推送代码到 `main` 分支（或手动触发 workflow）时，自动同步代码到服务器并发布到 Nginx 站点。

### 流水线流程

1. `Checkout`：拉取仓库代码
2. `Configure SSH`：使用仓库 Secrets 中的部署私钥配置 SSH
3. `Sync files to server`：通过 rsync 将代码同步到服务器 `/opt/government-talent-service-system`
4. `Run remote deploy`：在服务器执行 `deploy.sh`，将站点文件发布到 `/var/www/government-talent-service-system` 并覆盖更新

### 仓库 Secrets

在 GitHub 仓库 `Settings → Secrets and variables → Actions` 中配置：

| Secret 名称 | 说明 |
|---|---|
| `SSH_HOST` | 服务器 IP 地址 |
| `SSH_USER` | 服务器登录用户名 |
| `SSH_PRIVATE_KEY` | CI/CD 专用部署私钥（ed25519，免口令） |

### 部署脚本

[deploy.sh](deploy.sh) 在服务器上执行：优先发布 `dist/` 或 `build/` 构建产物（如存在），否则直接发布仓库根目录文件。后续接入前端构建（如 `npm run build`）或后端服务时，在脚本中追加对应步骤即可。

### 手动触发

在 GitHub 仓库 `Actions → Deploy → Run workflow` 可手动触发一次部署。

## 备注

本文件为仓库初始化说明文档，随项目开发持续完善。
