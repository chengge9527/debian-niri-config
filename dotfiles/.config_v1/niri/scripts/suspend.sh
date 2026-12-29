#!/usr/bin/env bash

# 使用 fuzzel 渲染选项
SELECTION=$(echo -e "取消\n确认" | fuzzel --dmenu --prompt="确认挂起计算机吗？" --lines 2 --width 25)

case "$SELECTION" in
    "确认")
        sleep 1
        systemctl suspend
        ;;
    *)
        # 选择了取消或者直接按了 Esc，不执行任何操作优雅退出
        exit 0
        ;;
esac

