#!/bin/bash

# IndexTTS2 Colab 项目快速 Git 操作脚本
# 用法: ./git_helper.sh [命令]

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 打印带颜色的消息
print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# 显示帮助信息
show_help() {
    cat << EOF
┌─────────────────────────────────────────────────────────────┐
│     IndexTTS2 Colab 项目 Git 快速操作助手                  │
└─────────────────────────────────────────────────────────────┘

用法: ./git_helper.sh [命令]

可用命令:
  init        - 初始化 Git 仓库并进行首次提交
  status      - 查看当前状态
  commit      - 快速提交更改（会提示输入提交信息）
  push        - 推送到 GitHub
  pull        - 从 GitHub 拉取最新代码
  sync        - 同步（先 pull 再 push）
  log         - 查看提交历史
  clean       - 清理未跟踪的文件
  help        - 显示此帮助信息

示例:
  ./git_helper.sh init           # 初始化仓库
  ./git_helper.sh commit         # 提交更改
  ./git_helper.sh push           # 推送到 GitHub
  ./git_helper.sh sync           # 同步代码

EOF
}

# 初始化仓库
init_repo() {
    print_info "初始化 Git 仓库..."
    
    if [ -d .git ]; then
        print_warning "Git 仓库已存在！"
        return
    fi
    
    git init
    print_success "Git 仓库初始化完成"
    
    print_info "添加所有文件..."
    git add .
    
    print_info "创建初始提交..."
    git commit -m "Initial commit: 添加 IndexTTS2 Colab 部署工具"
    
    print_success "初始化完成！"
    print_warning "请运行以下命令添加远程仓库："
    echo ""
    echo "  git remote add origin https://github.com/你的用户名/仓库名.git"
    echo "  git branch -M main"
    echo "  git push -u origin main"
    echo ""
}

# 查看状态
check_status() {
    print_info "检查 Git 状态..."
    echo ""
    git status
    echo ""
    
    # 显示未提交的更改统计
    if [ -n "$(git status --porcelain)" ]; then
        print_warning "有未提交的更改"
    else
        print_success "工作区干净"
    fi
}

# 提交更改
commit_changes() {
    print_info "准备提交更改..."
    
    # 检查是否有更改
    if [ -z "$(git status --porcelain)" ]; then
        print_success "没有需要提交的更改"
        return
    fi
    
    # 显示将要提交的文件
    echo ""
    print_info "将提交以下更改："
    git status --short
    echo ""
    
    # 添加所有更改
    git add .
    
    # 提示输入提交信息
    read -p "$(echo -e ${BLUE}请输入提交信息${NC}): " commit_message
    
    if [ -z "$commit_message" ]; then
        print_error "提交信息不能为空！"
        return 1
    fi
    
    # 提交
    git commit -m "$commit_message"
    print_success "提交完成！"
    
    # 询问是否立即推送
    read -p "$(echo -e ${YELLOW}是否立即推送到 GitHub? [y/N]${NC}): " push_now
    if [[ $push_now =~ ^[Yy]$ ]]; then
        push_changes
    fi
}

# 推送到 GitHub
push_changes() {
    print_info "推送到 GitHub..."
    
    # 检查是否有远程仓库
    if ! git remote | grep -q origin; then
        print_error "未配置远程仓库！"
        print_info "请先运行: git remote add origin <仓库URL>"
        return 1
    fi
    
    # 获取当前分支
    branch=$(git branch --show-current)
    
    # 推送
    if git push origin "$branch"; then
        print_success "推送成功！"
    else
        print_error "推送失败！"
        print_info "如果是首次推送，尝试: git push -u origin $branch"
    fi
}

# 从 GitHub 拉取
pull_changes() {
    print_info "从 GitHub 拉取最新代码..."
    
    # 检查是否有远程仓库
    if ! git remote | grep -q origin; then
        print_error "未配置远程仓库！"
        return 1
    fi
    
    # 获取当前分支
    branch=$(git branch --show-current)
    
    # 拉取
    if git pull origin "$branch"; then
        print_success "拉取成功！"
    else
        print_error "拉取失败！可能存在冲突"
    fi
}

# 同步（pull + push）
sync_changes() {
    print_info "同步代码..."
    
    # 先拉取
    pull_changes
    
    # 检查是否有本地更改
    if [ -n "$(git status --porcelain)" ]; then
        print_warning "发现本地更改，准备提交..."
        commit_changes
    else
        print_success "代码已是最新，无需推送"
    fi
}

# 查看日志
show_log() {
    print_info "最近的提交记录："
    echo ""
    git log --oneline --graph --decorate -10
    echo ""
}

# 清理未跟踪的文件
clean_files() {
    print_warning "这将删除所有未跟踪的文件！"
    echo ""
    git clean -n
    echo ""
    
    read -p "$(echo -e ${YELLOW}确定要删除这些文件吗? [y/N]${NC}): " confirm
    if [[ $confirm =~ ^[Yy]$ ]]; then
        git clean -f
        print_success "清理完成！"
    else
        print_info "已取消"
    fi
}

# 主函数
main() {
    # 检查是否在 Git 仓库中（除了 init 命令）
    if [ "$1" != "init" ] && [ "$1" != "help" ] && [ ! -d .git ]; then
        print_error "当前目录不是 Git 仓库！"
        print_info "请先运行: ./git_helper.sh init"
        exit 1
    fi
    
    case "$1" in
        init)
            init_repo
            ;;
        status)
            check_status
            ;;
        commit)
            commit_changes
            ;;
        push)
            push_changes
            ;;
        pull)
            pull_changes
            ;;
        sync)
            sync_changes
            ;;
        log)
            show_log
            ;;
        clean)
            clean_files
            ;;
        help|--help|-h|"")
            show_help
            ;;
        *)
            print_error "未知命令: $1"
            echo ""
            show_help
            exit 1
            ;;
    esac
}

# 运行主函数
main "$@"
