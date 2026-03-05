#!/bin/bash
# 安装学术助手智能体为 systemd 服务

set -e

APP_NAME="academic-agent"
APP_DIR="/home/admin/.openclaw/workspace/academic-agent"
SERVICE_FILE="/etc/systemd/system/${APP_NAME}.service"
PORT=8081

echo "=== 安装学术助手智能体服务 ==="

# 检查是否以 root 运行
if [ "$EUID" -ne 0 ]; then 
    echo "请以 root 用户运行此脚本"
    exit 1
fi

# 创建 systemd 服务文件
echo "创建 systemd 服务文件..."
cat > "$SERVICE_FILE" << EOF
[Unit]
Description=Academic Agent Service
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${APP_DIR}
Environment="PATH=/usr/bin:/usr/local/bin"
Environment="PYTHONUNBUFFERED=1"
ExecStart=/usr/bin/python3 -m gunicorn --bind 0.0.0.0:${PORT} --workers 4 --timeout 120 src.api_server:app
Restart=always
RestartSec=10
StandardOutput=journal
StandardError=journal
SyslogIdentifier=academic-agent

# 安全设置
NoNewPrivileges=true
PrivateTmp=true

[Install]
WantedBy=multi-user.target
EOF

# 重载 systemd
echo "重载 systemd..."
systemctl daemon-reload

# 启用服务
echo "启用服务..."
systemctl enable ${APP_NAME}

# 启动服务
echo "启动服务..."
systemctl restart ${APP_NAME}

# 等待服务启动
sleep 5

# 检查服务状态
if systemctl is-active --quiet ${APP_NAME}; then
    echo "✓ 服务启动成功"
    echo ""
    echo "服务信息:"
    echo "  - 名称：${APP_NAME}"
    echo "  - 端口：${PORT}"
    echo "  - 状态：运行中"
    echo ""
    echo "管理命令:"
    echo "  systemctl status ${APP_NAME}   # 查看状态"
    echo "  systemctl stop ${APP_NAME}     # 停止服务"
    echo "  systemctl restart ${APP_NAME}  # 重启服务"
    echo "  journalctl -u ${APP_NAME} -f   # 查看日志"
    echo ""
    echo "API 端点:"
    echo "  - 健康检查：http://localhost:${PORT}/health"
    echo "  - 搜索论文：http://localhost:${PORT}/api/v1/search"
    echo "  - 生成综述：http://localhost:${PORT}/api/v1/review"
    echo "  - 写作辅助：http://localhost:${PORT}/api/v1/assist/writing"
    echo "  - 论文查重：http://localhost:${PORT}/api/v1/plagiarism-check"
else
    echo "✗ 服务启动失败"
    systemctl status ${APP_NAME}
    exit 1
fi
