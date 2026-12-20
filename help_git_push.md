# 📘 Hướng dẫn Git cho dự án Mall-Web

Tài liệu này hướng dẫn cách **clone** repo về máy, **push** thay đổi lên GitHub, và các thao tác Git thường gặp.

---

## 📋 Yêu cầu

- Đã cài **Git**: kiểm tra bằng `git --version`
  - Nếu chưa cài: `sudo apt install git -y` (Ubuntu/Debian)
- Có tài khoản **GitHub**
- Có quyền truy cập repo (được mời làm collaborator hoặc là owner)

---

## 1️⃣ Clone repo về máy

### Cách 1: HTTPS (dễ, khuyến nghị cho người mới)

```bash
cd ~/Documents
git clone https://github.com/Godot-345/Mall-Web.git
cd Mall-Web
```

### Cách 2: SSH (nhanh hơn sau khi cấu hình)

```bash
cd ~/Documents
git clone git@github.com:Godot-345/Mall-Web.git
cd Mall-Web
```

> ⚠️ Nếu dùng SSH lần đầu, cần tạo SSH key và thêm vào GitHub:
> ```bash
> ssh-keygen -t ed25519 -C "email@example.com"
> cat ~/.ssh/id_ed25519.pub
> ```
> → Copy nội dung → https://github.com/settings/keys → **New SSH key** → dán → **Add SSH key**

### Kiểm tra sau khi clone

```bash
cd ~/Documents/Mall-Web
ls
git status
git remote -v
```

Kết quả mong đợi:
```
index.html  login  mall-favicon.png  profile  trangchu  ...
Trên nhánh main
Nhánh của bạn đã cập nhật với 'origin/main'.
origin  https://github.com/Godot-345/Mall-Web.git (fetch)
origin  https://github.com/Godot-345/Mall-Web.git (push)
```

---

## 2️⃣ Push thay đổi lên GitHub

### Quy trình 4 bước (thường dùng nhất)

```bash
cd ~/Documents/Mall-Web

# Bước 1: Xem thay đổi
git status

# Bước 2: Thêm tất cả file vào staging
git add .

# Bước 3: Commit với message rõ ràng
git commit -m "feat: mô tả ngắn gọn thay đổi"

# Bước 4: Push lên remote
git push
```

### Ví dụ thực tế (giống lần push trước)

```bash
cd /home/tuquangnam07/Documents/Mall-Web
git status
git add .
git status
git commit -m "feat: thêm trang FAQ, 404, policy (terms/privacy/shipping/return/warranty) và nâng cấp profile"
git push
```

### Kết quả mong đợi

```
[main eaac5da] feat: thêm trang FAQ, 404, policy ...
 11 files changed, 9847 insertions(+), 2600 deletions(-)
 ...
To https://github.com/Godot-345/Mall-Web.git
   3bb87b3..eaac5da  main -> main
```

→ Commit `eaac5da` đã được đẩy lên `origin/main` thành công.

---

## 3️⃣ Thêm file mới vào Git

Nếu bạn tạo file/thư mục mới (ví dụ `about/index.html`):

```bash
git add about/index.html
# hoặc thêm cả thư mục
git add about/
# hoặc thêm tất cả
git add .

git commit -m "feat: thêm trang About"
git push
```

---

## 4️⃣ Sửa file đã có

```bash
# Sửa file bằng editor (nano, VS Code, ...)
nano trangchu/index.html

# Xem thay đổi
git diff

# Thêm vào staging
git add trangchu/index.html

# Commit + push
git commit -m "fix: sửa lỗi hiển thị header trên mobile"
git push
```

---

## 5️⃣ Xóa file

```bash
# Xóa file khỏi Git (và ổ đĩa)
git rm login/dieu-khoan/index.html

# Hoặc xóa cả thư mục
git rm -r login/dieu-khoan

# Commit + push
git commit -m "chore: xóa thư mục pháp lý cũ"
git push
```

---

## 6️⃣ Đổi tên / di chuyển file

```bash
# Đổi tên
git mv old-name.html new-name.html

# Di chuyển
git mv faq/index.html pages/faq.html

git commit -m "refactor: đổi tên file"
git push
```

---

## 7️⃣ Các lệnh kiểm tra hữu ích

| Lệnh | Mục đích |
|------|----------|
| `git status` | Xem trạng thái file (modified, staged, untracked) |
| `git log --oneline -10` | Xem 10 commit gần nhất |
| `git log --oneline --graph` | Xem lịch sử dạng cây |
| `git diff` | Xem thay đổi chưa staged |
| `git diff --staged` | Xem thay đổi đã staged |
| `git branch` | Xem branch hiện tại |
| `git remote -v` | Xem remote |
| `git show <commit>` | Xem chi tiết 1 commit |
| `git blame <file>` | Xem ai sửa dòng nào |

---

## 8️⃣ Lấy thay đổi mới nhất từ GitHub

Nếu người khác đã push lên remote, bạn cần kéo về trước khi push:

```bash
git pull
```

Nếu có conflict (xung đột):

```bash
git pull --rebase
# Giải quyết conflict trong editor
git add <file-đã-sửa>
git rebase --continue
git push
```

Hoặc hủy rebase nếu muốn làm lại:
```bash
git rebase --abort
```

---

## 9️⃣ Commit message chuẩn (Conventional Commits)

Nên dùng prefix để dễ đọc lịch sử:

| Prefix | Ý nghĩa | Ví dụ |
|--------|---------|-------|
| `feat:` | Tính năng mới | `feat: thêm trang FAQ` |
| `fix:` | Sửa lỗi | `fix: sửa lỗi header mobile` |
| `docs:` | Tài liệu | `docs: thêm help_git_push.md` |
| `style:` | Format, CSS (không đổi logic) | `style: chỉnh màu nút` |
| `refactor:` | Tái cấu trúc code | `refactor: tách CSS ra file riêng` |
| `chore:` | Việc lặt vặt (config, build) | `chore: thêm .gitignore` |
| `perf:` | Tối ưu hiệu năng | `perf: nén favicon 1MB → 50KB` |
| `test:` | Thêm/sửa test | `test: thêm test cho login` |

Ví dụ:
```bash
git commit -m "feat: thêm trang About với sơ đồ tầng"
git commit -m "fix: sửa lỗi 404 không hiển thị trên mobile"
git commit -m "chore: thêm .gitignore"
```

---

## 🔟 Xử lý lỗi thường gặp

### Lỗi 1: `fatal: not a git repository`

→ Bạn chưa ở trong thư mục repo. Chạy:
```bash
cd ~/Documents/Mall-Web
```

### Lỗi 2: `remote: Support for password authentication was removed`

→ GitHub không cho dùng mật khẩu nữa. Dùng **Personal Access Token**:

1. Vào https://github.com/settings/tokens
2. **Generate new token (classic)**
3. Chọn scope `repo`
4. **Generate token** → copy token
5. Khi `git push` hỏi:
   - **Username:** GitHub username
   - **Password:** dán token

### Lỗi 3: `failed to push some refs` / `non-fast-forward`

→ Remote có commit mới hơn local. Chạy:
```bash
git pull --rebase
git push
```

### Lỗi 4: `Permission denied (publickey)`

→ Chưa cấu hình SSH key. Xem lại **Cách 2** ở mục 1.

### Lỗi 5: `Please tell me who you are`

→ Chưa cấu hình tên/email Git:
```bash
git config --global user.name "Tên của bạn"
git config --global user.email "email@example.com"
```

### Lỗi 6: `Changes not staged for commit`

→ Bạn quên `git add`. Chạy:
```bash
git add .
git commit -m "..."
git push
```

### Lỗi 7: `Your branch is behind 'origin/main'`

→ Local cũ hơn remote. Chạy:
```bash
git pull
git push
```

---

## 1️⃣1️⃣ Hoàn tác thay đổi (khi cần)

### Hủy thay đổi chưa staged (chưa `git add`)

```bash
git restore <file>
# hoặc tất cả
git restore .
```

### Hủy thay đổi đã staged (đã `git add`, chưa commit)

```bash
git restore --staged <file>
```

### Sửa commit message vừa commit (chưa push)

```bash
git commit --amend -m "message mới"
```

### Hủy commit vừa commit (chưa push, giữ lại thay đổi)

```bash
git reset --soft HEAD~1
```

### Hủy commit vừa commit (chưa push, xóa luôn thay đổi)

```bash
git reset --hard HEAD~1
```

> ⚠️ `--hard` sẽ **xóa vĩnh viễn** thay đổi. Cẩn thận!

### Hủy commit đã push (cần cẩn thận)

```bash
git revert <commit-hash>
git push
```

→ Tạo commit mới đảo ngược commit cũ (an toàn, không phá lịch sử).

---

## 1️⃣2️⃣ Làm việc với branch (nâng cao)

### Tạo branch mới

```bash
git checkout -b feature/about-page
# hoặc
git switch -c feature/about-page
```

### Chuyển branch

```bash
git checkout main
# hoặc
git switch main
```

### Push branch mới lên remote

```bash
git push -u origin feature/about-page
```

### Merge branch vào main

```bash
git checkout main
git pull
git merge feature/about-page
git push
```

### Xóa branch (sau khi merge)

```bash
# Xóa local
git branch -d feature/about-page

# Xóa remote
git push origin --delete feature/about-page
```

---

## 1️⃣3️⃣ Cấu hình Git lần đầu (nếu chưa)

```bash
git config --global user.name "Tên của bạn"
git config --global user.email "email@example.com"

# Xem lại cấu hình
git config --list
```

### Lưu token để không phải nhập lại

```bash
git config --global credential.helper store
```

→ Lần push đầu tiên nhập token, các lần sau tự động.

---

## 1️⃣4️⃣ Quy trình làm việc nhóm (đề xuất)

### Khi bắt đầu làm việc

```bash
cd ~/Documents/Mall-Web
git pull            # Lấy thay đổi mới nhất
```

### Khi làm xong tính năng

```bash
git status          # Kiểm tra
git add .           # Thêm tất cả
git commit -m "feat: mô tả"
git pull --rebase   # Đồng bộ với remote trước khi push
git push            # Push lên remote
```

### Nếu có conflict khi `git pull --rebase`

```bash
# Mở file conflict, sửa phần <<<<<<< ... >>>>>>>
nano <file-conflict>

# Đánh dấu đã giải quyết
git add <file-conflict>

# Tiếp tục rebase
git rebase --continue

# Push
git push
```

---

## 1️⃣5️⃣ Kiểm tra nhanh trước khi push

```bash
# 1. Xem thay đổi
git status

# 2. Xem diff (nếu cần)
git diff

# 3. Đảm bảo không có file rác
ls -la

# 4. Commit
git add .
git commit -m "..."

# 5. Đồng bộ remote
git pull --rebase

# 6. Push
git push
```

---

## 📞 Liên hệ hỗ trợ

- **Repo:** https://github.com/Godot-345/Mall-Web
- **Issues:** https://github.com/Godot-345/Mall-Web/issues
- **Git docs:** https://git-scm.com/doc

---

## 📌 Tóm tắt 1 dòng

```bash
cd ~/Documents/Mall-Web && git add . && git commit -m "feat: mô tả" && git push
```

---

**Chúc bạn làm việc hiệu quả! 🚀 **