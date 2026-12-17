#!/bin/bash
# ============================================
# Script push nhanh - chọn remote để push
# Cách dùng: ./push.sh
# ============================================

cd "$(dirname "$0")" || exit 1

# Màu sắc
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}╔════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║     🚀 GIT PUSH NHANH - MALL-WEB       ║${NC}"
echo -e "${CYAN}╚════════════════════════════════════════╝${NC}"
echo ""

# Kiểm tra có thay đổi không
if ! git diff-index --quiet HEAD -- 2>/dev/null; then
    echo -e "${YELLOW}⚠️  Có thay đổi chưa commit!${NC}"
    echo ""
    git status --short
    echo ""

    read -p "Bạn có muốn commit trước khi push? (y/n): " commit_now

    if [[ "$commit_now" == "y" || "$commit_now" == "Y" ]]; then
        read -p "Nhập commit message (bỏ trống = tự động lấy thời gian): " msg
        msg_trimmed=$(echo "$msg" | xargs)
        if [[ -z "$msg_trimmed" ]]; then
            msg="update: $(date '+%Y-%m-%d %H:%M:%S')"
        fi
    else
        # Không chọn commit → vẫn tự commit với thời gian hiện tại
        msg="update: $(date '+%Y-%m-%d %H:%M:%S')"
        echo -e "${YELLOW}⚠️  Bỏ qua nhập message → tự động commit với: $msg${NC}"
    fi

    git add .
    git commit -m "$msg"
    echo -e "${GREEN}✅ Đã commit: $msg${NC}"
    echo ""
fi

# Kiểm tra có file untracked không
if [[ -n $(git ls-files --others --exclude-standard) ]]; then
    echo -e "${YELLOW}⚠️  Có file chưa được track:${NC}"
    git ls-files --others --exclude-standard
    echo ""
    read -p "Bạn có muốn thêm tất cả vào git? (y/n): " add_now
    if [[ "$add_now" == "y" || "$add_now" == "Y" ]]; then
        git add .
        echo -e "${GREEN}✅ Đã thêm tất cả file.${NC}"
        echo ""
    fi
fi

# Hiển thị danh sách remote
echo -e "${CYAN}📋 Các remote hiện có:${NC}"
echo ""
remotes=$(git remote)
i=1
declare -A remote_map
for r in $remotes; do
    url=$(git remote get-url "$r" 2>/dev/null)
    echo -e "  ${GREEN}$i)${NC} ${YELLOW}$r${NC} → $url"
    remote_map[$i]=$r
    i=$((i+1))
done

# Thêm option push tất cả
all_idx=$i
echo -e "  ${GREEN}$all_idx)${NC} ${YELLOW}all${NC} → push lên tất cả remote"
echo -e "  ${GREEN}0)${NC} ${YELLOW}Thoát${NC}"
echo ""

# Chọn remote
read -p "Chọn remote để push (số): " choice

if [[ "$choice" == "0" ]]; then
    echo -e "${YELLOW}👋 Đã thoát.${NC}"
    exit 0
fi

# Lấy branch hiện tại
branch=$(git rev-parse --abbrev-ref HEAD)

# Push
if [[ "$choice" == "$all_idx" ]]; then
    echo ""
    echo -e "${CYAN}🚀 Push lên TẤT CẢ remote...${NC}"
    for r in $remotes; do
        echo ""
        echo -e "${YELLOW}→ Đang push lên '$r'...${NC}"
        if git push "$r" "$branch"; then
            echo -e "${GREEN}✅ Push '$r' thành công!${NC}"
        else
            echo -e "${RED}❌ Push '$r' thất bại!${NC}"
        fi
    done
elif [[ -n "${remote_map[$choice]}" ]]; then
    selected=${remote_map[$choice]}
    echo ""
    echo -e "${CYAN}🚀 Push lên '$selected'...${NC}"
    if git push "$selected" "$branch"; then
        echo ""
        echo -e "${GREEN}✅ Push thành công!${NC}"
    else
        echo ""
        echo -e "${RED}❌ Push thất bại!${NC}"
    fi
else
    echo -e "${RED}❌ Lựa chọn không hợp lệ.${NC}"
    exit 1
fi

echo ""
echo -e "${CYAN}╔════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║           ✅ HOÀN TẤT!                 ║${NC}"
echo -e "${CYAN}╚════════════════════════════════════════╝${NC}"