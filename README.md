# 🎓 Academic Agent - 学术研究智能体

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Docker](https://img.shields.io/badge/docker-latest-blue.svg)](https://hub.docker.com/)
[![Python 3.11+](https://img.shields.io/badge/python-3.11+-blue.svg)](https://www.python.org/downloads/)
[![GitHub Issues](https://img.shields.io/github/issues/yourusername/academic-agent)](https://github.com/yourusername/academic-agent/issues)

> **AI 驱动的学术研究助手** — 论文搜索、创新点发现、综述生成、写作辅助

---

## ✨ 功能特性

### 🔍 核心功能

| 功能 | 描述 | API 端点 |
|------|------|---------|
| **论文搜索** | 按研究方向/关键词检索论文 | `POST /api/v1/search` |
| **创新点发现** | 分析论文找出研究空白 | `POST /api/v1/innovations` |
| **方向检查** | 检查研究方向是否饱和 | `POST /api/v1/check-direction` |
| **综述生成** | 自动生成领域研究综述 | `POST /api/v1/review` |
| **参考推荐** | 推荐高质量参考论文 | `POST /api/v1/references` |
| **学习辅助** | 帮助理解论文核心内容 | `POST /api/v1/assist/learning` |
| **写作辅助** | 提供写作建议和示例 | `POST /api/v1/assist/writing` |
| **论文查重** | 检测文本相似度 | `POST /api/v1/plagiarism-check` |

---

## 🚀 快速开始

### 方式一：Docker 部署（推荐）

```bash
# 克隆仓库
git clone https://github.com/yourusername/academic-agent.git
cd academic-agent

# 构建并启动
docker build -t academic-agent:latest .
docker run -d --name academic-agent -p 8080:8080 academic-agent:latest

# 验证运行
curl http://localhost:8080/health
```

### 方式二：Docker Compose

```bash
docker-compose up -d
```

### 方式三：直接运行

```bash
# 安装依赖
pip3 install -r requirements.txt

# 启动服务
python3 -m gunicorn --bind 0.0.0.0:8080 --workers 4 src.api_server:app
```

### 方式四：使用部署脚本

```bash
# Docker 模式
./deploy.sh deploy

# Systemd 模式
DEPLOY_MODE=systemd ./deploy.sh deploy

# 直接运行模式
DEPLOY_MODE=direct ./deploy.sh deploy
```

---

## 📡 API 使用示例

### 健康检查

```bash
curl http://localhost:8080/health
```

**响应**:
```json
{
  "service": "academic-agent",
  "status": "healthy",
  "timestamp": "2026-03-05T12:00:00.000Z"
}
```

---

### 搜索论文

```bash
curl -X POST http://localhost:8080/api/v1/search \
  -H "Content-Type: application/json" \
  -d '{
    "direction": "联邦学习",
    "keywords": ["隐私保护", "分布式"],
    "year_range": [2020, 2024]
  }'
```

**响应**:
```json
{
  "success": true,
  "count": 3,
  "papers": [
    {
      "title": "Survey on 联邦学习 隐私保护",
      "authors": ["Zhang, Wei", "Li, Ming"],
      "venue": "IEEE Transactions",
      "year": 2024,
      "citations": 156,
      "relevance_score": 0.6
    }
  ]
}
```

---

### 查找创新点

```bash
curl -X POST http://localhost:8080/api/v1/innovations \
  -H "Content-Type: application/json" \
  -d '{
    "papers": [...],
    "field": "人工智能"
  }'
```

---

### 检查研究方向

```bash
curl -X POST http://localhost:8080/api/v1/check-direction \
  -H "Content-Type: application/json" \
  -d '{
    "direction": "多模态学习"
  }'
```

**响应**:
```json
{
  "success": true,
  "data": {
    "direction": "多模态学习",
    "exists": true,
    "is_saturated": false,
    "paper_count": 156,
    "research_trend": "rising"
  }
}
```

---

### 生成综述

```bash
curl -X POST http://localhost:8080/api/v1/review \
  -H "Content-Type: application/json" \
  -d '{
    "topic": "深度学习在医疗中的应用"
  }'
```

---

### 通用聊天

```bash
curl -X POST http://localhost:8080/api/v1/chat \
  -H "Content-Type: application/json" \
  -d '{
    "message": "帮我搜索联邦学习相关的论文"
  }'
```

---

## 🔧 配置

编辑 `config/config.json`：

```json
{
  "api_base": "https://api.semanticscholar.org/graph/v1",
  "max_results": 20,
  "language": "zh-CN",
  "server": {
    "host": "0.0.0.0",
    "port": 8080,
    "workers": 4
  },
  "cache": {
    "enabled": true,
    "ttl_seconds": 3600
  }
}
```

### 环境变量

| 变量 | 说明 | 默认值 |
|------|------|-------|
| `PORT` | 服务端口 | `8080` |
| `DEPLOY_MODE` | 部署模式 | `docker` |
| `API_BASE` | API 基础 URL | Semantic Scholar |
| `MAX_RESULTS` | 最大结果数 | `20` |

---

## 📊 服务管理

```bash
# 查看状态
./deploy.sh status

# 查看日志
./deploy.sh logs

# 停止服务
./deploy.sh stop

# 重启服务
./deploy.sh restart
```

---

## 🧪 测试

```bash
# 运行测试套件
pytest tests/ -v

# 运行单个测试
pytest tests/test_agent.py::test_search -v

# 测试覆盖率
pytest tests/ --cov=src --cov-report=html
```

---

## 📁 项目结构

```
academic-agent/
├── src/
│   ├── academic_agent.py    # 核心智能体逻辑
│   ├── api_server.py        # Flask API 服务
│   └── openclaw_integration.py  # OpenClaw 集成
├── config/
│   └── config.json          # 配置文件
├── tests/                   # 测试文件
├── docs/                    # 文档
│   └── API.md              # API 详细文档
├── research-analysis/       # 研究报告（可选）
├── Dockerfile               # Docker 镜像
├── docker-compose.yml       # Docker Compose
├── requirements.txt         # Python 依赖
├── deploy.sh                # 部署脚本
├── install-service.sh       # Systemd 服务安装
├── README.md                # 本文件
├── PUBLISH.md               # 发布指南
└── LICENSE                  # MIT 许可证
```

---

## 🔗 扩展与集成

### 接入真实 API

当前使用模拟数据，可接入以下真实 API：

| API | 用途 | 文档 |
|-----|------|------|
| **Semantic Scholar** | 论文搜索 | https://api.semanticscholar.org/ |
| **arXiv** | 预印本论文 | https://arxiv.org/help/api |
| **CrossRef** | 文献元数据 | https://www.crossref.org/documentation/ |
| **Paperpal** | 写作辅助 | https://paperpal.com/ |

### 添加新功能

1. 在 `src/academic_agent.py` 中添加新方法
2. 在 `src/api_server.py` 中添加对应 API 端点
3. 更新配置文件
4. 编写测试用例
5. 运行测试确保通过

---

## 📝 使用案例

### 案例 1: 寻找研究方向

```python
import requests

# 检查方向是否饱和
response = requests.post('http://localhost:8080/api/v1/check-direction', json={
    'direction': '语义通信安全'
})
print(response.json())

# 如果不饱和，搜索相关论文
if not response.json()['data']['is_saturated']:
    papers = requests.post('http://localhost:8080/api/v1/search', json={
        'direction': '语义通信安全',
        'keywords': ['隐私保护', '攻击防御']
    })
    print(f"找到 {papers.json()['count']} 篇相关论文")
```

### 案例 2: 生成文献综述

```python
# 生成综述
review = requests.post('http://localhost:8080/api/v1/review', json={
    'topic': '联邦学习中的隐私保护技术'
})

# 保存综述
with open('review.md', 'w') as f:
    f.write(review.json()['review']['summary_text'])
```

### 案例 3: 辅助论文写作

```python
# 写作辅助
writing_help = requests.post('http://localhost:8080/api/v1/assist/writing', json={
    'section': 'introduction',
    'content': '本文研究...',
    'references': ['paper1', 'paper2']
})

print(writing_help.json()['suggestions'])
```

---

## 🤝 贡献

欢迎贡献！请遵循以下步骤：

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

### 开发环境设置

```bash
# 克隆仓库
git clone https://github.com/yourusername/academic-agent.git
cd academic-agent

# 创建虚拟环境
python3 -m venv venv
source venv/bin/activate  # Linux/Mac
# 或 venv\Scripts\activate  # Windows

# 安装开发依赖
pip install -r requirements.txt
pip install -e .[dev]  # 包含测试和 lint 工具

# 运行测试
pytest tests/ -v
```

---

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

---

## 👥 作者

- **Initial work**: Generated by OpenClaw Agent
- **Maintainer**: [Your Name](https://github.com/yourusername)

---

## 🙏 致谢

- 基于 [OpenClaw](https://github.com/openclaw/openclaw) 构建
- 感谢所有贡献者

---

## 📞 联系方式

- **Issues**: [GitHub Issues](https://github.com/yourusername/academic-agent/issues)
- **Email**: your.email@example.com
- **讨论区**: [GitHub Discussions](https://github.com/yourusername/academic-agent/discussions)

---

## 📊 Star History

[![Star History Chart](https://api.star-history.com/svg?repos=yourusername/academic-agent&type=Date)](https://star-history.com/#yourusername/academic-agent&Date)

---

<div align="center">

**如果这个项目对你有帮助，请给一个 ⭐️ Star！**

Made with ❤️ by Academic Agent Team

</div>
