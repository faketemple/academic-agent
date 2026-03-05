#!/bin/bash
# Academic Agent - GitHub 发布脚本
# 自动配置并推送到 GitHub

set -e

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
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

log_step() {
    echo -e "${BLUE}[STEP]${NC} $1"
}

# 检查 Git 是否安装
check_git() {
    if ! command -v git &> /dev/null; then
        log_error "Git 未安装，请先安装 Git"
        exit 1
    fi
    log_info "Git 已安装：$(git --version)"
}

# 获取用户信息
get_user_info() {
    echo ""
    log_step "=== GitHub 配置 ==="
    echo ""
    
    # GitHub 用户名
    read -p "请输入你的 GitHub 用户名：" GITHUB_USERNAME
    if [ -z "$GITHUB_USERNAME" ]; then
        log_error "GitHub 用户名不能为空"
        exit 1
    fi
    log_info "GitHub 用户名：$GITHUB_USERNAME"
    
    # Git 邮箱
    read -p "请输入你的 Git 邮箱：" GIT_EMAIL
    if [ -z "$GIT_EMAIL" ]; then
        log_error "Git 邮箱不能为空"
        exit 1
    fi
    log_info "Git 邮箱：$GIT_EMAIL"
    
    # 仓库名称
    read -p "请输入仓库名称 (默认：academic-agent):" REPO_NAME
    if [ -z "$REPO_NAME" ]; then
        REPO_NAME="academic-agent"
    fi
    log_info "仓库名称：$REPO_NAME"
    
    # 仓库可见性
    echo ""
    echo "选择仓库可见性:"
    echo "  1) Public (公开，推荐)"
    echo "  2) Private (私有)"
    read -p "请选择 (1/2):" VISIBILITY_CHOICE
    
    if [ "$VISIBILITY_CHOICE" = "2" ]; then
        VISIBILITY="private"
        log_info "仓库可见性：私有"
    else
        VISIBILITY="public"
        log_info "仓库可见性：公开"
    fi
    
    echo ""
    log_warn "请确认以下信息:"
    echo "  GitHub 用户名：$GITHUB_USERNAME"
    echo "  Git 邮箱：$GIT_EMAIL"
    echo "  仓库名称：$REPO_NAME"
    echo "  仓库可见性：$VISIBILITY"
    echo ""
    read -p "确认无误？(y/n):" CONFIRM
    
    if [ "$CONFIRM" != "y" ] && [ "$CONFIRM" != "Y" ]; then
        log_error "已取消"
        exit 1
    fi
}

# 配置 Git
configure_git() {
    log_step "配置 Git 用户信息..."
    
    git config user.name "$GITHUB_USERNAME"
    git config user.email "$GIT_EMAIL"
    
    log_info "Git 用户信息已配置"
}

# 初始化 Git 仓库
init_git() {
    log_step "初始化 Git 仓库..."
    
    if [ ! -d ".git" ]; then
        git init
        log_info "Git 仓库已初始化"
    else
        log_info "Git 仓库已存在"
    fi
}

# 添加文件
add_files() {
    log_step "添加文件到 Git..."
    
    git add .
    
    FILE_COUNT=$(git status --porcelain | wc -l)
    log_info "已添加 $FILE_COUNT 个文件"
}

# 提交
commit_changes() {
    log_step "提交更改..."
    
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
- 使用示例

🚀 由 setup-github.sh 自动发布"
    
    log_info "提交完成"
}

# 创建 GitHub 仓库（需要 gh CLI）
create_github_repo() {
    log_step "检查 GitHub CLI..."
    
    if command -v gh &> /dev/null; then
        log_info "GitHub CLI 已安装"
        
        # 检查是否已登录
        if ! gh auth status &> /dev/null; then
            log_warn "未登录 GitHub，请先运行：gh auth login"
            read -p "是否现在登录？(y/n):" LOGIN_CHOICE
            if [ "$LOGIN_CHOICE" = "y" ] || [ "$LOGIN_CHOICE" = "Y" ]; then
                gh auth login
            else
                log_warn "跳过登录，你需要手动在 GitHub 上创建仓库"
                MANUAL_CREATE=true
                return
            fi
        fi
        
        log_step "创建 GitHub 仓库..."
        
        # 检查仓库是否已存在
        if gh repo view "$GITHUB_USERNAME/$REPO_NAME" &> /dev/null; then
            log_warn "仓库 $GITHUB_USERNAME/$REPO_NAME 已存在"
            read -p "是否继续推送？(y/n):" CONTINUE_CHOICE
            if [ "$CONTINUE_CHOICE" != "y" ] && [ "$CONTINUE_CHOICE" != "Y" ]; then
                log_error "已取消"
                exit 1
            fi
        else
            # 创建仓库
            if [ "$VISIBILITY" = "public" ]; then
                gh repo create "$GITHUB_USERNAME/$REPO_NAME" --public --source=. --remote=origin --push
                log_info "仓库已创建并推送"
                SUCCESS=true
                return
            else
                gh repo create "$GITHUB_USERNAME/$REPO_NAME" --private --source=. --remote=origin --push
                log_info "仓库已创建并推送"
                SUCCESS=true
                return
            fi
        fi
    else
        log_warn "GitHub CLI 未安装，将使用手动方式"
        MANUAL_CREATE=true
    fi
}

# 添加远程仓库
add_remote() {
    log_step "添加远程仓库..."
    
    # 检查是否已存在 remote
    if git remote | grep -q "^origin$"; then
        log_warn "remote 'origin' 已存在"
        read -p "是否覆盖？(y/n):" OVERWRITE_CHOICE
        if [ "$OVERWRITE_CHOICE" = "y" ] || [ "$OVERWRITE_CHOICE" = "Y" ]; then
            git remote remove origin
        else
            log_error "已取消"
            exit 1
        fi
    fi
    
    REMOTE_URL="https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
    git remote add origin "$REMOTE_URL"
    
    log_info "远程仓库已添加：$REMOTE_URL"
}

# 推送到 GitHub
push_to_github() {
    log_step "推送到 GitHub..."
    
    # 尝试推送
    if git push -u origin master 2>/dev/null; then
        log_info "推送成功"
    elif git push -u origin main 2>/dev/null; then
        log_info "推送到 main 分支成功"
    else
        log_error "推送失败"
        echo ""
        log_warn "可能的原因:"
        echo "  1. 仓库不存在 - 请先在 GitHub 上创建仓库"
        echo "  2. 认证失败 - 请使用 Personal Access Token"
        echo ""
        echo "手动创建仓库地址:"
        echo "  https://github.com/new"
        echo ""
        echo "然后执行:"
        echo "  git remote add origin https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
        echo "  git push -u origin master"
        exit 1
    fi
}

# 显示成功信息
show_success() {
    echo ""
    echo "========================================"
    log_info "🎉 发布成功！"
    echo "========================================"
    echo ""
    echo "仓库地址:"
    echo "  https://github.com/$GITHUB_USERNAME/$REPO_NAME"
    echo ""
    echo "下一步建议:"
    echo "  1. 访问仓库页面，添加 Topics 标签"
    echo "  2. 设置 GitHub Pages (可选)"
    echo "  3. 添加 Issue 和 PR 模板"
    echo "  4. 分享到社区"
    echo ""
    echo "查看 PUBLISH.md 了解更多发布后优化建议"
    echo ""
}

# 主函数
main() {
    echo ""
    echo "========================================"
    echo "  Academic Agent - GitHub 发布工具"
    echo "========================================"
    echo ""
    
    check_git
    get_user_info
    configure_git
    init_git
    add_files
    commit_changes
    create_github_repo
    
    if [ "$SUCCESS" != "true" ]; then
        if [ "$MANUAL_CREATE" = "true" ]; then
            echo ""
            log_warn "请手动创建 GitHub 仓库:"
            echo "  1. 访问 https://github.com/new"
            echo "  2. 仓库名称：$REPO_NAME"
            echo "  3. 可见性：$VISIBILITY"
            echo "  4. 不要勾选 'Add a README file'"
            echo "  5. 点击 'Create repository'"
            echo ""
            read -p "创建完成后按回车继续..."
        fi
        
        add_remote
        push_to_github
    fi
    
    show_success
}

# 运行
main "$@"
