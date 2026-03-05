# 📦 发布到 GitHub 指南

> 本文件指导你如何将 Academic Agent 发布到 GitHub

---

## 🎯 快速发布（5 分钟）

### 第 1 步：创建 GitHub 仓库

1. 访问 https://github.com/new
2. 仓库名称：`academic-agent`（或你喜欢的名字）
3. 描述：`Academic Research Agent - 学术研究智能体助手`
4. 选择 **Public**（公开）或 **Private**（私有）
5. **不要** 勾选 "Add a README file"
6. 点击 **Create repository**

### 第 2 步：复制推送命令

在终端执行以下命令（替换 `<你的用户名>` 为你的 GitHub 用户名）：

```bash
# 进入项目目录
cd /home/admin/.openclaw/workspace/academic-agent

# 配置 Git 用户信息（首次使用需要）
git config user.name "你的 GitHub 用户名"
git config user.email "你的 GitHub 邮箱"

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit: Academic Agent v1.0

✨ 功能特性:
- 论文搜索与检索
- 创新点发现与分析
- 研究方向检查
- 综述自动生成
- 参考论文推荐
- 论文学习/写作辅助
- 论文查重辅助

🔧 技术栈:
- Python 3.11 + Flask
- Docker 容器化部署
- RESTful API

📄 文档:
- 完整 README.md
- API 文档
- 部署指南
- 使用示例"

# 添加远程仓库（替换 <你的用户名>）
git remote add origin https://github.com/<你的用户名>/academic-agent.git

# 推送到 GitHub
git push -u origin master
```

### 第 3 步：验证发布

访问你的仓库页面：
```
https://github.com/<你的用户名>/academic-agent
```

---

## 📁 发布文件清单

发布前请确认以下文件已准备好：

| 文件 | 状态 | 说明 |
|------|------|------|
| `README.md` | ✅ | 项目说明文档 |
| `PUBLISH.md` | ✅ | 发布指南（本文件） |
| `DEPLOYMENT.md` | ✅ | 详细部署文档 |
| `requirements.txt` | ✅ | Python 依赖 |
| `Dockerfile` | ✅ | Docker 镜像配置 |
| `docker-compose.yml` | ✅ | Docker Compose 配置 |
| `deploy.sh` | ✅ | 部署脚本 |
| `src/` | ✅ | 源代码目录 |
| `config/` | ✅ | 配置文件目录 |
| `tests/` | ✅ | 测试文件目录 |
| `docs/` | ✅ | 文档目录 |
| `.gitignore` | ⚠️ | **需要创建**（见下方） |
| `LICENSE` | ⚠️ | **需要创建**（见下方） |

---

## 🔧 需要创建的额外文件

### 1. .gitignore

```bash
# Python
__pycache__/
*.py[cod]
*$py.class
*.so
.Python
env/
venv/
ENV/
build/
develop-eggs/
dist/
downloads/
eggs/
.eggs/
lib/
lib64/
parts/
sdist/
var/
wheels/
*.egg-info/
.installed.cfg
*.egg

# Docker
*.log
*.pid
.cache/

# Config (包含敏感信息)
config/config.local.json
*.env
.env.local

# IDE
.idea/
.vscode/
*.swp
*.swo
*~

# OS
.DS_Store
Thumbs.db

# Research reports (可选，报告可能很大)
research-analysis/*.md
```

### 2. LICENSE

推荐使用 MIT License：

```
MIT License

Copyright (c) 2026 [你的用户名]

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 📝 GitHub 仓库优化建议

### 1. 添加 Topics（标签）

在仓库页面右侧，添加以下 topics：
```
academic-research
semantic-communication
ai-assistant
paper-search
research-tool
python
flask
docker
```

### 2. 设置 GitHub Pages（可选）

如果想让文档可在线访问：
1. Settings → Pages
2. Source: `main` branch, `/docs` folder
3. Save

### 3. 添加 Issue 模板

创建 `.github/ISSUE_TEMPLATE/bug_report.md`：
```markdown
---
name: Bug Report
about: 报告一个问题
title: '[BUG] '
labels: bug
---

**问题描述**
简要描述问题

**复现步骤**
1. ...
2. ...

**期望行为**
应该发生什么

**环境信息**
- OS: 
- Python: 
- Docker: 
```

### 4. 添加 Pull Request 模板

创建 `.github/PULL_REQUEST_TEMPLATE.md`：
```markdown
## 变更说明
简要描述变更内容

## 相关 Issue
Fixes #

## 测试
- [ ] 已测试基本功能
- [ ] 已运行测试套件
```

---

## 🌟 发布后推广建议

### 1. 分享到社区

- **Reddit**: r/MachineLearning, r/Python, r/academia
- **Hacker News**: https://news.ycombinator.com/
- **Twitter/X**: 带上 #AcademicTwitter #ResearchTools 标签
- **LinkedIn**: 分享到相关群组
- **国内**: 知乎、V2EX、开源中国

### 2. 添加 Badge

在 README.md 顶部添加：

```markdown
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Docker Pulls](https://img.shields.io/docker/pulls/academic-agent)](https://hub.docker.com/r/yourusername/academic-agent)
[![GitHub Stars](https://img.shields.io/github/stars/yourusername/academic-agent)](https://github.com/yourusername/academic-agent)
[![Issues](https://img.shields.io/github/issues/yourusername/academic-agent)](https://github.com/yourusername/academic-agent/issues)
```

### 3. 发布到 Docker Hub

```bash
# 登录 Docker Hub
docker login

# 构建镜像
docker build -t yourusername/academic-agent:latest .

# 推送
docker push yourusername/academic-agent:latest
```

---

## 📊 发布检查清单

发布前最后检查：

- [ ] README.md 完整且无占位符
- [ ] LICENSE 文件已添加
- [ ] .gitignore 已配置
- [ ] 无敏感信息（API 密钥、密码等）
- [ ] 所有代码可以正常运行
- [ ] 测试通过
- [ ] 文档中的链接有效
- [ ] 联系方式/维护者信息正确

---

## 🆘 常见问题

### Q: 推送时提示权限错误？
```bash
# 使用 Token 代替密码
git remote set-url origin https://<TOKEN>@github.com/<用户名>/academic-agent.git
git push
```

### Q: 仓库太大无法推送？
```bash
# 检查大文件
git rev-list --objects --all | grep "$(git verify-pack -v .git/objects/pack/*.idx | sort -k 3 -n | tail -5 | awk '{print$1}')"

# 移除大文件
git filter-branch --force --index-filter \
  'git rm --cached --ignore-unmatch path/to/large/file' \
  --prune-empty --tag-name-filter cat -- --all
```

### Q: 如何更新已发布的版本？
```bash
# 修改代码后
git add .
git commit -m "feat: 添加新功能 / fix: 修复问题"
git push
```

---

## 📞 需要帮助？

如果在发布过程中遇到问题：

1. 检查 GitHub Docs: https://docs.github.com/
2. 查看本项目 Issue: https://github.com/<你的用户名>/academic-agent/issues
3. 联系维护者

---

> **最后更新**: 2026-03-05  
> **维护者**: [你的用户名]  
> **许可证**: MIT
