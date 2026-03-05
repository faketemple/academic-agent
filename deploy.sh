#!/bin/bash
# 学术助手智能体 - 部署脚本
# 支持多种部署方式：Docker, systemd, 直接运行

set -e

# 配置
APP_NAME="academic-agent"
APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PORT=${PORT:-8080}
DEPLOY_MODE=${DEPLOY_MODE:-docker}  # docker, systemd, direct

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# 检查依赖
check_dependencies() {
    log_info "检查依赖..."
    
    if [ "$DEPLOY_MODE" = "docker" ]; then
        if ! command -v docker &> /dev/null; then
            log_error "Docker 未安装，请安装 Docker 后重试"
            exit 1
        fi
        log_info "Docker 已安装：$(docker --version)"
    fi
    
    if ! command -v python3 &> /dev/null; then
        log_error "Python3 未安装"
        exit 1
    fi
    log_info "Python 已安装：$(python3 --version)"
}

# Docker 部署
deploy_docker() {
    log_info "使用 Docker 部署..."
    
    cd "$APP_DIR"
    
    # 构建镜像
    log_info "构建 Docker 镜像..."
    docker build -t ${APP_NAME}:latest .
    
    # 停止旧容器
    log_info "停止旧容器..."
    docker stop ${APP_NAME} 2>/dev/null || true
    docker rm ${APP_NAME} 2>/dev/null || true
    
    # 启动新容器
    log_info "启动新容器..."
    docker run -d \
        --name ${APP_NAME} \
        -p ${PORT}:8080 \
        -v ${APP_DIR}/config:/app/config \
        -v ${APP_DIR}/cache:/app/cache \
        --restart unless-stopped \
        ${APP_NAME}:latest
    
    log_info "容器启动成功"
    
    # 等待服务就绪
    sleep 5
    
    # 健康检查
    if curl -s http://localhost:${PORT}/health | grep -q "healthy"; then
        log_info "服务健康检查通过"
    else
        log_warn "服务健康检查失败，请检查日志"
        docker logs ${APP_NAME}
    fi
}

# Systemd 部署
deploy_systemd() {
    log_info "使用 systemd 部署..."
    
    # 创建 systemd 服务文件
    cat > /etc/systemd/system/${APP_NAME}.service << EOF
[Unit]
Description=Academic Agent Service
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=${APP_DIR}
Environment="PATH=/usr/bin:/usr/local/bin"
ExecStart=/usr/bin/python3 -m gunicorn --bind 0.0.0.0:${PORT} --workers 4 src.api_server:app
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF

    # 安装依赖
    log_info "安装 Python 依赖..."
    pip3 install -r ${APP_DIR}/requirements.txt

    # 重载 systemd
    systemctl daemon-reload
    
    # 启动服务
    log_info "启动服务..."
    systemctl enable ${APP_NAME}
    systemctl restart ${APP_NAME}
    
    # 检查状态
    sleep 3
    if systemctl is-active --quiet ${APP_NAME}; then
        log_info "服务启动成功"
    else
        log_error "服务启动失败"
        systemctl status ${APP_NAME}
        exit 1
    fi
}

# 直接运行部署
deploy_direct() {
    log_info "直接运行部署..."
    
    # 安装依赖
    log_info "安装 Python 依赖..."
    pip3 install -r ${APP_DIR}/requirements.txt
    
    # 启动服务
    log_info "启动服务..."
    cd ${APP_DIR}
    python3 -m gunicorn --bind 0.0.0.0:${PORT} --workers 4 src.api_server:app &
    
    echo $! > ${APP_DIR}/.pid
    
    log_info "服务已启动，PID: $(cat ${APP_DIR}/.pid)"
}

# 显示服务状态
show_status() {
    log_info "服务状态:"
    
    if [ "$DEPLOY_MODE" = "docker" ]; then
        docker ps | grep ${APP_NAME} || echo "容器未运行"
    elif [ "$DEPLOY_MODE" = "systemd" ]; then
        systemctl status ${APP_NAME} --no-pager
    else
        if [ -f ${APP_DIR}/.pid ]; then
            ps -p $(cat ${APP_DIR}/.pid) || echo "进程未运行"
        else
            echo "PID 文件不存在"
        fi
    fi
    
    # 健康检查
    echo ""
    log_info "健康检查:"
    curl -s http://localhost:${PORT}/health 2>/dev/null || echo "服务不可用"
}

# 停止服务
stop_service() {
    log_info "停止服务..."
    
    if [ "$DEPLOY_MODE" = "docker" ]; then
        docker stop ${APP_NAME} 2>/dev/null || true
    elif [ "$DEPLOY_MODE" = "systemd" ]; then
        systemctl stop ${APP_NAME}
    else
        if [ -f ${APP_DIR}/.pid ]; then
            kill $(cat ${APP_DIR}/.pid) 2>/dev/null || true
            rm ${APP_DIR}/.pid
        fi
    fi
    
    log_info "服务已停止"
}

# 查看日志
view_logs() {
    log_info "查看日志..."
    
    if [ "$DEPLOY_MODE" = "docker" ]; then
        docker logs -f ${APP_NAME}
    elif [ "$DEPLOY_MODE" = "systemd" ]; then
        journalctl -u ${APP_NAME} -f
    else
        log_error "直接运行模式不支持日志查看"
    fi
}

# 主函数
main() {
    case "${1:-deploy}" in
        deploy)
            check_dependencies
            deploy_${DEPLOY_MODE}
            ;;
        status)
            show_status
            ;;
        stop)
            stop_service
            ;;
        logs)
            view_logs
            ;;
        restart)
            stop_service
            sleep 2
            deploy_${DEPLOY_MODE}
            ;;
        *)
            echo "用法：$0 {deploy|status|stop|logs|restart}"
            exit 1
            ;;
    esac
}

main "$@"
