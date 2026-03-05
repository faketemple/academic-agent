# 🚀 GitHub 发布完整指南

> **准备好了吗？只需 3 步，5 分钟发布你的智能体！**

---

## ✅ 已为你准备好的文件

| 文件 | 大小 | 说明 |
|------|------|------|
| `README.md` | 9.0KB | 📖 完整的项目说明文档（含徽章、示例、API 文档） |
| `PUBLISH.md` | 5.7KB | 📦 详细发布指南和推广建议 |
| `LICENSE` | 1.1KB | ⚖️ MIT 许可证 |
| `.gitignore` | 871B | 🚫 Git 忽略文件配置 |
| `setup-github.sh` | 8.0KB | 🤖 一键发布脚本 |
| `DEPLOYMENT.md` | 4.4KB | 🔧 部署文档 |

---

## 🎯 三种发布方式

### 方式 1️⃣：一键脚本（最简单）

```bash
# 进入项目目录
cd /home/admin/.openclaw/workspace/academic-agent

# 运行发布脚本
./setup-github.sh
```

脚本会自动：
- ✅ 配置 Git 用户信息
- ✅ 初始化仓库
- ✅ 添加所有文件
- ✅ 提交代码
- ✅ 创建 GitHub 仓库（如果安装了 gh CLI）
- ✅ 推送到 GitHub

**然后你只需要**:
1. 在 GitHub 上确认仓库创建（如果需要）
2. 访问你的仓库页面

---

### 方式 2️⃣：手动命令（最灵活）

```bash
# 第 1 步：进入目录
cd /home/admin/.openclaw/workspace/academic-agent

# 第 2 步：配置 Git（首次使用）
git config user.name "你的 GitHub 用户名"
git config user.email "你的 GitHub 邮箱"

# 第 3 步：添加并提交文件
git add .
git commit -m "Initial commit: Academic Agent v1.0"

# 第 4 步：在 GitHub 创建仓库
# 访问 https://github.com/new
# 仓库名：academic-agent
# 选择 Public 或 Private
# 不要勾选 "Add a README file"

# 第 5 步：推送代码
git remote add origin https://github.com/你的用户名/academic-agent.git
git push -u origin master
```

---

### 方式 3️⃣：使用 GitHub CLI（最专业）

```bash
# 安装 GitHub CLI（如果未安装）
# Ubuntu/Debian:
sudo apt install gh

# macOS:
brew install gh

# 登录 GitHub
gh auth login

# 创建并推送
gh repo create academic-agent --public --source=. --remote=origin --push
```

---

## 📝 发布前检查清单

在推送之前，请确认：

- [ ] README.md 中的 `yourusername` 已替换为你的用户名
- [ ] 已配置 Git 用户信息
- [ ] 无敏感信息（API 密钥、密码等）
- [ ] 代码可以正常运行
- [ ] 测试通过

---

## 🔍 检查敏感信息

推送前检查是否有敏感信息：

```bash
# 检查配置文件
cat config/config.json

# 检查环境变量
grep -r "API_KEY" . --exclude-dir=.git
grep -r "SECRET" . --exclude-dir=.git
grep -r "PASSWORD" . --exclude-dir=.git
```

如果有敏感信息：
1. 从 `.gitignore` 中排除相关文件
2. 使用环境变量或配置文件模板

---

## 🌟 发布后优化

### 1. 更新 README 中的链接

将 README.md 中的占位符替换为你的实际信息：

```bash
# 使用 sed 批量替换
sed -i 's/yourusername/你的实际用户名/g' README.md
sed -i 's/your.email@example.com/你的实际邮箱/g' README.md
```

### 2. 添加 Topics 标签

在仓库页面右侧，添加：
```
academic-research
semantic-communication
ai-assistant
paper-search
research-tool
python
flask
docker
openclaw
```

### 3. 设置 GitHub Pages（可选）

1. Settings → Pages
2. Source: `main` branch, `/docs` folder
3. Save
4. 访问 `https://你的用户名.github.io/academic-agent`

### 4. 添加 Badge

复制以下代码到 README.md 顶部：

```markdown
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![GitHub Stars](https://img.shields.io/github/stars/你的用户名/academic-agent)](https://github.com/你的用户名/academic-agent/stargazers)
[![Issues](https://img.shields.io/github/issues/你的用户名/academic-agent)](https://github.com/你的用户名/academic-agent/issues)
[![Forks](https://img.shields.io/github/forks/你的用户名/academic-agent)](https://github.com/你的用户名/academic-agent/network/members)
```

---

## 📢 推广你的项目

### 社交媒体

- **Twitter/X**: 带上 #AcademicTwitter #ResearchTools #OpenSource
- **LinkedIn**: 分享到相关群组
- **Reddit**: r/MachineLearning, r/Python, r/academia
- **Hacker News**: https://news.ycombinator.com/

### 国内社区

- **知乎**: 写一篇文章介绍项目
- **V2EX**: 分享创造板块
- **开源中国**: 发布项目
- **CSDN/博客园**: 写技术博客

### 学术社区

- **ResearchGate**: 分享项目
- **Academia.edu**: 发布相关论文
- **arXiv**: 如果有技术论文

---

## 📊 统计你的成功

### Star History

添加 Star History 图表到 README：

```markdown
[![Star History Chart](https://api.star-history.com/svg?repos=你的用户名/academic-agent&type=Date)](https://star-history.com/#你的用户名/academic-agent&Date)
```

### 追踪指标

定期检查：
- ⭐ Star 数量
- 🍴 Fork 数量
- 👀 Watch 数量
- 🐛 Issue 数量
- 📥 Download 数量（如果有 Docker）

---

## 🔄 后续更新

### 发布新版本

```bash
# 修改代码后
git add .
git commit -m "feat: 添加新功能 / fix: 修复问题"
git push

# 创建 Release（可选）
gh release create v1.1.0 --title "Version 1.1.0" --notes "新功能：..."
```

### 处理 Issue

- 及时回复用户问题
- 标记 Bug 和 Feature Request
- 定期清理 stale issues

### 接受贡献

- Review Pull Requests
- 感谢贡献者
- 在 README 中添加贡献者名单

---

## 🆘 常见问题

### Q1: 推送时提示认证失败？

**解决**:
```bash
# 使用 Personal Access Token
# 1. 访问 https://github.com/settings/tokens
# 2. 创建 Token（勾选 repo 权限）
# 3. 推送时使用 Token 代替密码

git remote set-url origin https://你的用户名:TOKEN@github.com/你的用户名/academic-agent.git
git push
```

### Q2: 仓库太大推送失败？

**解决**:
```bash
# 检查大文件
git rev-list --objects --all | grep "$(git verify-pack -v .git/objects/pack/*.idx | sort -k 3 -n | tail -5 | awk '{print$1}')"

# 移除 research-analysis 目录（如果太大）
git rm -r --cached research-analysis/
git commit -m "Remove large research-analysis directory"
git push
```

### Q3: 如何删除已推送的仓库？

**解决**:
```bash
# GitHub 上：Settings → Delete this repository

# 本地保留
git remote remove origin
```

### Q4: 如何从 Private 改为 Public？

**解决**:
1. GitHub: Settings → Change visibility → Make public
2. 确认无敏感信息
3. 更新 README 中的 badge

---

## 📞 需要帮助？

- **GitHub Docs**: https://docs.github.com/
- **本项目 Issue**: https://github.com/你的用户名/academic-agent/issues
- **GitHub Community**: https://github.community/

---

## 🎉 恭喜！

发布完成后，你将拥有：

✅ 一个专业的 GitHub 仓库  
✅ 完整的文档和使用说明  
✅ Docker 容器化部署支持  
✅ RESTful API 接口  
✅ 测试套件  
✅ 发布和推广指南  

**下一步**:
1. 访问你的仓库页面
2. 分享给朋友和同事
3. 收集反馈，持续改进
4. 享受开源的乐趣！

---

> **最后更新**: 2026-03-05  
> **维护者**: Academic Agent Team  
> **许可证**: MIT
