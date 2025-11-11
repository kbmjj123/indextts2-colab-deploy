#!/bin/bash

# IndexTTS2 Colab 项目快速开始脚本
# 帮助新用户快速设置和使用项目

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m'

clear

# 显示欢迎界面
cat << "EOF"
╔════════════════════════════════════════════════════════════╗
║                                                            ║
║     IndexTTS2 Google Colab 快速部署工具                   ║
║                                                            ║
║     🎤 零样本语音合成 | 😊 情感表达控制                    ║
║     ⚡ 快速部署 | 📁 智能缓存                              ║
║                                                            ║
╚════════════════════════════════════════════════════════════╝

EOF

echo -e "${CYAN}欢迎使用 IndexTTS2 快速开始向导！${NC}"
echo ""

# 检查 Git 是否安装
check_git() {
    if ! command -v git &> /dev/null; then
        echo -e "${RED}❌ Git 未安装！${NC}"
        echo -e "${YELLOW}请先安装 Git: https://git-scm.com/downloads${NC}"
        exit 1
    fi
    echo -e "${GREEN}✅ Git 已安装${NC}"
}

# 询问用户选择
show_menu() {
    echo ""
    echo -e "${BLUE}请选择你想要做什么：${NC}"
    echo ""
    echo "  ${GREEN}1)${NC} 🚀 直接在 Google Colab 中使用（推荐）"
    echo "  ${GREEN}2)${NC} 📦 将项目上传到 GitHub"
    echo "  ${GREEN}3)${NC} 💻 在本地查看文档"
    echo "  ${GREEN}4)${NC} 🔧 初始化 Git 仓库"
    echo "  ${GREEN}5)${NC} ❓ 显示帮助信息"
    echo "  ${GREEN}6)${NC} 🚪 退出"
    echo ""
}

# 选项 1: 直接使用 Colab
option_colab() {
    clear
    echo -e "${CYAN}🚀 在 Google Colab 中使用${NC}"
    echo ""
    echo -e "${BLUE}有两种方式在 Colab 中使用本项目：${NC}"
    echo ""
    echo -e "${YELLOW}方式 1: 上传 Notebook 文件（最简单）${NC}"
    echo "  1. 打开 https://colab.research.google.com/"
    echo "  2. 点击 '文件 → 上传笔记本'"
    echo "  3. 选择 'IndexTTS2_Colab_Setup.ipynb'"
    echo "  4. 开始使用！"
    echo ""
    echo -e "${YELLOW}方式 2: 从 GitHub 直接打开${NC}"
    echo "  1. 先将项目上传到 GitHub（选择菜单选项 2）"
    echo "  2. 在浏览器访问："
    echo "     ${GREEN}https://colab.research.google.com/github/你的用户名/仓库名/blob/main/IndexTTS2_Colab_Setup.ipynb${NC}"
    echo ""
    
    read -p "$(echo -e ${MAGENTA}按 Enter 键返回主菜单...${NC})"
}

# 选项 2: 上传到 GitHub
option_github() {
    clear
    echo -e "${CYAN}📦 将项目上传到 GitHub${NC}"
    echo ""
    
    # 检查是否已经是 Git 仓库
    if [ -d .git ]; then
        echo -e "${YELLOW}⚠️  这已经是一个 Git 仓库${NC}"
        echo ""
        read -p "$(echo -e ${BLUE}是否要查看详细的 GitHub 操作指南？ [Y/n]${NC}): " show_guide
        
        if [[ ! $show_guide =~ ^[Nn]$ ]]; then
            if command -v less &> /dev/null; then
                less GitHub操作指南.md
            else
                cat GitHub操作指南.md
            fi
        fi
        return
    fi
    
    echo -e "${BLUE}将引导你完成以下步骤：${NC}"
    echo "  1. 初始化本地 Git 仓库"
    echo "  2. 创建初始提交"
    echo "  3. 连接到 GitHub 远程仓库"
    echo ""
    
    read -p "$(echo -e ${YELLOW}是否继续？ [Y/n]${NC}): " continue
    if [[ $continue =~ ^[Nn]$ ]]; then
        return
    fi
    
    echo ""
    echo -e "${GREEN}步骤 1/3: 初始化 Git 仓库${NC}"
    git init
    echo -e "${GREEN}✅ Git 仓库已初始化${NC}"
    
    echo ""
    echo -e "${GREEN}步骤 2/3: 创建初始提交${NC}"
    git add .
    git commit -m "Initial commit: 添加 IndexTTS2 Colab 部署工具"
    echo -e "${GREEN}✅ 初始提交完成${NC}"
    
    echo ""
    echo -e "${GREEN}步骤 3/3: 连接到 GitHub${NC}"
    echo ""
    echo -e "${YELLOW}请先在 GitHub 上创建一个新仓库：${NC}"
    echo "  1. 访问 https://github.com/new"
    echo "  2. 填写仓库名称（例如：indextts2-colab-deploy）"
    echo "  3. 选择公开或私有"
    echo "  4. 不要添加 README、.gitignore 或 license"
    echo "  5. 点击 'Create repository'"
    echo ""
    
    read -p "$(echo -e ${BLUE}请输入你的 GitHub 仓库 URL${NC}) (例如: https://github.com/用户名/仓库名.git): " repo_url
    
    if [ -z "$repo_url" ]; then
        echo -e "${RED}❌ URL 不能为空${NC}"
        return
    fi
    
    git remote add origin "$repo_url"
    git branch -M main
    
    echo ""
    echo -e "${YELLOW}准备推送到 GitHub...${NC}"
    echo -e "${BLUE}注意：你可能需要输入 GitHub 用户名和 Personal Access Token${NC}"
    echo ""
    
    if git push -u origin main; then
        echo ""
        echo -e "${GREEN}🎉 成功！项目已上传到 GitHub！${NC}"
        echo ""
        echo -e "${CYAN}现在你可以：${NC}"
        echo "  • 在浏览器访问你的仓库"
        echo "  • 直接从 Colab 打开："
        echo "    ${GREEN}https://colab.research.google.com/github/$(echo $repo_url | sed 's/.*github.com\/\(.*\)\.git/\1/')/blob/main/IndexTTS2_Colab_Setup.ipynb${NC}"
    else
        echo ""
        echo -e "${RED}❌ 推送失败${NC}"
        echo -e "${YELLOW}请检查：${NC}"
        echo "  • GitHub URL 是否正确"
        echo "  • 是否有推送权限"
        echo "  • 是否需要配置 Personal Access Token"
        echo ""
        echo "详细说明请查看: GitHub操作指南.md"
    fi
    
    echo ""
    read -p "$(echo -e ${MAGENTA}按 Enter 键返回主菜单...${NC})"
}

# 选项 3: 查看文档
option_docs() {
    clear
    echo -e "${CYAN}💻 本地文档${NC}"
    echo ""
    echo -e "${BLUE}可用文档：${NC}"
    echo ""
    echo "  ${GREEN}1)${NC} README.md - 项目概览"
    echo "  ${GREEN}2)${NC} 使用说明.md - 详细使用指南"
    echo "  ${GREEN}3)${NC} GitHub操作指南.md - Git 和 GitHub 教程"
    echo "  ${GREEN}4)${NC} CHANGELOG.md - 版本更新记录"
    echo "  ${GREEN}5)${NC} 返回主菜单"
    echo ""
    
    read -p "$(echo -e ${YELLOW}选择要查看的文档 [1-5]${NC}): " doc_choice
    
    case $doc_choice in
        1) view_doc "README.md" ;;
        2) view_doc "使用说明.md" ;;
        3) view_doc "GitHub操作指南.md" ;;
        4) view_doc "CHANGELOG.md" ;;
        5) return ;;
        *) echo -e "${RED}无效选择${NC}" ;;
    esac
}

# 查看文档函数
view_doc() {
    if [ ! -f "$1" ]; then
        echo -e "${RED}❌ 文件不存在: $1${NC}"
        read -p "$(echo -e ${MAGENTA}按 Enter 键继续...${NC})"
        return
    fi
    
    clear
    echo -e "${CYAN}📄 $1${NC}"
    echo ""
    
    if command -v less &> /dev/null; then
        less "$1"
    else
        cat "$1"
        echo ""
        read -p "$(echo -e ${MAGENTA}按 Enter 键继续...${NC})"
    fi
}

# 选项 4: 初始化 Git
option_init_git() {
    clear
    echo -e "${CYAN}🔧 初始化 Git 仓库${NC}"
    echo ""
    
    if [ -d .git ]; then
        echo -e "${YELLOW}⚠️  Git 仓库已存在！${NC}"
        echo ""
        echo "当前 Git 状态："
        git status --short
        echo ""
        read -p "$(echo -e ${MAGENTA}按 Enter 键返回主菜单...${NC})"
        return
    fi
    
    echo "这将："
    echo "  • 初始化 Git 仓库"
    echo "  • 添加所有文件"
    echo "  • 创建初始提交"
    echo ""
    
    read -p "$(echo -e ${YELLOW}是否继续？ [Y/n]${NC}): " continue
    if [[ $continue =~ ^[Nn]$ ]]; then
        return
    fi
    
    git init
    git add .
    git commit -m "Initial commit: 添加 IndexTTS2 Colab 部署工具"
    
    echo ""
    echo -e "${GREEN}✅ Git 仓库初始化完成！${NC}"
    echo ""
    echo -e "${BLUE}下一步：${NC}"
    echo "  • 使用选项 2 将项目上传到 GitHub"
    echo "  • 或手动添加远程仓库："
    echo "    ${GREEN}git remote add origin <仓库URL>${NC}"
    echo "    ${GREEN}git push -u origin main${NC}"
    echo ""
    
    read -p "$(echo -e ${MAGENTA}按 Enter 键返回主菜单...${NC})"
}

# 选项 5: 帮助
option_help() {
    clear
    echo -e "${CYAN}❓ 帮助信息${NC}"
    echo ""
    echo -e "${BLUE}项目文件说明：${NC}"
    echo ""
    echo "  ${GREEN}IndexTTS2_Colab_Setup.ipynb${NC}"
    echo "    → 主要的 Jupyter Notebook，包含完整的使用示例"
    echo ""
    echo "  ${GREEN}setup_indextts2.py${NC}"
    echo "    → Python 自动化部署脚本"
    echo ""
    echo "  ${GREEN}使用说明.md${NC}"
    echo "    → 详细的使用文档和教程"
    echo ""
    echo "  ${GREEN}README.md${NC}"
    echo "    → 项目概览和快速开始指南"
    echo ""
    echo "  ${GREEN}GitHub操作指南.md${NC}"
    echo "    → Git 和 GitHub 使用教程"
    echo ""
    echo -e "${BLUE}推荐使用流程：${NC}"
    echo ""
    echo "  1. 选择选项 1，直接在 Colab 中使用（最简单）"
    echo "  2. 如需修改和版本控制，选择选项 2 上传到 GitHub"
    echo "  3. 使用选项 3 查看详细文档"
    echo ""
    echo -e "${BLUE}获取更多帮助：${NC}"
    echo ""
    echo "  • GitHub Issues: 在仓库中提问"
    echo "  • IndexTTS2 官方社区："
    echo "    - QQ群：663272642(4群) / 1013410623(5群)"
    echo "    - Discord：https://discord.gg/uT32E7KDmy"
    echo ""
    
    read -p "$(echo -e ${MAGENTA}按 Enter 键返回主菜单...${NC})"
}

# 主循环
main() {
    check_git
    
    while true; do
        show_menu
        read -p "$(echo -e ${YELLOW}请选择 [1-6]${NC}): " choice
        
        case $choice in
            1) option_colab ;;
            2) option_github ;;
            3) option_docs ;;
            4) option_init_git ;;
            5) option_help ;;
            6) 
                echo ""
                echo -e "${GREEN}👋 感谢使用！祝你使用愉快！${NC}"
                echo ""
                exit 0
                ;;
            *)
                echo -e "${RED}无效选择，请输入 1-6${NC}"
                sleep 1
                ;;
        esac
    done
}

# 运行主程序
main
