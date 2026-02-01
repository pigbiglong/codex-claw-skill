#!/bin/bash
# Codex-Claw Skill for OpenClaw
# Syncs skill updates to GitHub

set -e

SKILL_DIR="/opt/homebrew/lib/node_modules/openclaw/skills/codex-claw"
GITHUB_REPO="https://github.com/你的用户名/codex-claw-skill.git"  # 需要替换

echo "🤖 Codex-Claw Skill Sync"
echo "========================"
echo ""

# 检查 Git 配置
if [ ! -d "$SKILL_DIR/.git" ]; then
    echo "📦 初始化 Git 仓库..."
    cd "$SKILL_DIR"
    git init
    git add .
    git commit -m "Initial commit: codex-claw skill"
    echo ""
    echo "⚠️  首次设置：需要添加远程仓库"
    echo "   git remote add origin $GITHUB_REPO"
    echo "   git push -u origin main"
    exit 0
fi

cd "$SKILL_DIR"

# 拉取最新更改
echo "📥 拉取远程更改..."
git fetch origin 2>/dev/null || echo "   (无远程仓库或首次运行)"

# 显示状态
echo ""
echo "📊 当前状态:"
git status --short

# 显示更改
echo ""
echo "📝 待提交更改:"
git diff --stat

# 同步到 GitHub
sync_to_github() {
    echo ""
    echo "🚀 同步到 GitHub..."
    
    # 添加所有更改
    git add -A
    
    # 检查是否有更改
    if git diff --cached --quiet; then
        echo "✅ 没有新更改需要同步"
        return 0
    fi
    
    # 获取提交信息
    echo "📝 提交更改:"
    read -p "   提交信息: " COMMIT_MSG
    if [ -z "$COMMIT_MSG" ]; then
        COMMIT_MSG="Update: $(date '+%Y-%m-%d %H:%M')"
    fi
    git commit -m "$COMMIT_MSG"
    
    # 推送到 GitHub
    echo ""
    echo "📤 推送到 GitHub..."
    git push origin main 2>/dev/null || echo "⚠️  推送失败，请先添加远程仓库"
}

# 主程序
main() {
    echo "1) 查看状态"
    echo "2) 同步到 GitHub"
    echo "3) 查看日志"
    echo "4) 退出"
    echo ""
    read -p "选择操作 [1-4]: " choice
    
    case $choice in
        1)
            echo ""
            git status --short
            git log --oneline -5
            ;;
        2)
            sync_to_github
            ;;
        3)
            echo ""
            git log --oneline -10
            ;;
        4)
            echo "👋 再见!"
            exit 0
            ;;
        *)
            echo "无效选择"
            ;;
    esac
}

main "$@"
