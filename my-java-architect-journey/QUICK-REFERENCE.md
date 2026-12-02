# QUICK-REFERENCE — Hướng dẫn tra cứu nhanh

> **Mục đích:** Giúp bạn tra cứu nhanh mọi thứ trong repo mà không cần mở nhiều file.

---

## 🎯 KHI BẠN MUỐN...

| Muốn xem gì? | Mở file/thư mục nào? | Ghi chú |
|:---|:---|:---|
| **Tổng quan hành trình** | `README.md` | Đọc đầu tiên |
| **Kế hoạch chi tiết hôm nay** | `PLAN-DETAILED.md` → tìm Day tương ứng | Xem cột "Học gì" và "Kết quả cần đạt" |
| **Kế hoạch tóm tắt** | `PLAN.md` | Xem nhanh theo tuần |
| **Tiến độ hiện tại** | `PROGRESS.md` | Đánh dấu ✅ mỗi tối |
| **Tài nguyên học tập** | `RESOURCES.md` | Có đầy đủ URL |
| **Checklist hàng ngày** | `DAILY-CHECKLIST.md` | In ra dán bàn làm việc |
| **Mục tiêu tuần này** | `phase-1/week-XX-.../README.md` | Xem "Mục tiêu" + "Kết quả cần đạt" |
| **Ghi chú ngày hôm nay** | `phase-1/week-XX-.../notes/day-XX.md` | Tạo mới nếu chưa có |
| **Code bài tập** | `phase-1/week-XX-.../exercises/` | Dockerfile, YAML, code... |
| **Evidence (screenshot, benchmark)** | `phase-1/week-XX-.../evidence/` | Lưu bằng chứng hoàn thành |
| **Dự án mẫu** | `mini-payment-gateway/` | Code + docs |
| **Tài liệu dự án** | `mini-payment-gateway/docs/` | k8s-setup.md, aws-basics.md... |

---

## 🗺️ BẢN ĐỒ THƯ MỤC
my-java-architect-journey/
│
├── 📄 README.md ← Đọc đầu tiên: tổng quan
├── 📄 QUICK-REFERENCE.md ← File này: tra cứu nhanh
├── 📄 PROGRESS.md ← Cập nhật mỗi tối
├── 📄 PLAN.md ← Kế hoạch tóm tắt
├── 📄 PLAN-DETAILED.md ← Kế hoạch 84 ngày chi tiết
├── 📄 RESOURCES.md ← Tài nguyên + URL
├── 📄 DAILY-CHECKLIST.md ← Checklist hàng ngày
├── 📄 .gitignore
│
├── 📁 phase-1/ ← Giai đoạn 1
│ ├── 📄 README.md
│ ├── 📁 week-01-docker/
│ │ ├── 📄 README.md ← Mục tiêu tuần
│ │ ├── 📁 notes/ ← Ghi chú hàng ngày
│ │ ├── 📁 exercises/ ← Code bài tập
│ │ └── 📁 evidence/ ← Screenshot, benchmark
│ ├── 📁 week-02-k8s-basics/
│ ├── ...
│ └── 📁 week-12-certification/
│
└── 📁 mini-payment-gateway/ ← Dự án mẫu
├── 📄 README.md
├── 📁 src/
├── 📁 docs/ ← k8s-setup, aws-basics...
└── 📁 .github/workflows/ ← CI/CD

---

## 📅 TRA CỨU THEO NGÀY (84 NGÀY)

### Tháng 12/2026 — Docker & Kubernetes

| Ngày | Ngày cụ thể | Chủ đề | File ghi chú |
|:---|:---|:---|:---|
| Day 1–7 | 02–08/12/2026 | Docker nâng cao | `week-01-docker/notes/day-01.md` → `day-07.md` |
| Day 8–14 | 09–15/12/2026 | K8s cơ bản (1) | `week-02-k8s-basics/notes/day-08.md` → `day-14.md` |
| Day 15–21 | 16–22/12/2026 | K8s nâng cao + dự án mẫu | `week-03-k8s-advanced/notes/day-15.md` → `day-21.md` |
| Day 22–28 | 23–29/12/2026 | Hoàn thiện K8s | `week-04-k8s-final/notes/day-22.md` → `day-28.md` |

### Tháng 1/2027 — Java mới, Spring Boot 3, AWS cơ bản

| Ngày | Ngày cụ thể | Chủ đề | File ghi chú |
|:---|:---|:---|:---|
| Day 29–35 | 30/12–05/01/2027 | Java 17/21 mới | `week-05-java-new/notes/day-29.md` → `day-35.md` |
| Day 36–42 | 06–12/01/2027 | Virtual Threads + Spring Boot 3 | `week-06-virtual-threads/notes/day-36.md` → `day-42.md` |
| Day 43–49 | 13–19/01/2027 | AWS cơ bản (1) | `week-07-aws-basics-1/notes/day-43.md` → `day-49.md` |
| Day 50–56 | 20–26/01/2027 | AWS cơ bản (2) + thi thử | `week-08-aws-basics-2/notes/day-50.md` → `day-56.md` |

### Tháng 2/2027 — Deploy AWS, CI/CD, thi chứng chỉ

| Ngày | Ngày cụ thể | Chủ đề | File ghi chú |
|:---|:---|:---|:---|
| Day 57–63 | 27/01–02/02/2027 | Deploy lên AWS | `week-09-deploy-aws/notes/day-57.md` → `day-63.md` |
| Day 64–70 | 03–09/02/2027 | CI/CD GitHub Actions | `week-10-cicd/notes/day-64.md` → `day-70.md` |
| Day 71–77 | 10–16/02/2027 | Ôn thi SAA-C03 | `week-11-exam-review-1/notes/day-71.md` → `day-77.md` |
| Day 78–84 | 17–23/02/2027 | Thi chứng chỉ + tổng kết | `week-12-certification/notes/day-78.md` → `day-84.md` |

---

## 🔍 TRA CỨU THEO CHỦ ĐỀ

| Chủ đề | Tuần | File chính |
|:---|:---|:---|
| **Docker** | Tuần 1 | `week-01-docker/` |
| **Kubernetes** | Tuần 2–4 | `week-02-k8s-basics/`, `week-03-k8s-advanced/`, `week-04-k8s-final/` |
| **Java 17/21** | Tuần 5 | `week-05-java-new/` |
| **Virtual Threads** | Tuần 6 | `week-06-virtual-threads/` |
| **AWS** | Tuần 7–9 | `week-07-aws-basics-1/`, `week-08-aws-basics-2/`, `week-09-deploy-aws/` |
| **CI/CD** | Tuần 10 | `week-10-cicd/` |
| **Chứng chỉ SAA-C03** | Tuần 11–12 | `week-11-exam-review-1/`, `week-12-certification/` |

---

## 📋 QUY TRÌNH HÀNG NGÀY (3 BƯỚC)

### Bước 1: Sáng — Xem kế hoạch hôm nay
1. Mở `PLAN-DETAILED.md`
2. Tìm **Day** tương ứng với ngày hôm nay
3. Đọc cột **"Học gì"** và **"Kết quả cần đạt"**

### Bước 2: Tối — Học và ghi chú
1. Học theo kế hoạch
2. Tạo file `phase-1/week-XX/notes/day-XX.md`
3. Ghi: học gì, đã làm gì, khó khăn, ngày mai
4. Commit code (nếu có): `git commit -m "[Week X][Day Y] Mô tả"`

### Bước 3: Tối — Cập nhật tiến độ
1. Mở `PROGRESS.md`
2. Đánh dấu `✅` cho task đã xong
3. Lưu evidence vào `phase-1/week-XX/evidence/`

---

## 📋 QUY TRÌNH HÀNG TUẦN (CHỦ NHẬT)

1. **Review tuần:** Mở `phase-1/week-XX/README.md`, đánh dấu kết quả đã đạt
2. **Viết tổng kết:** Cập nhật "Ghi chú" + "Khó khăn" trong README tuần
3. **Cập nhật PROGRESS.md:** Đánh dấu tuần hoàn thành
4. **Lên kế hoạch tuần tới:** Đọc `PLAN-DETAILED.md` tuần tiếp theo
5. **Đăng LinkedIn (optional):** 1 post ngắn "Tuần này mình học được gì"

---

## 🎯 CÁC MỐC QUAN TRỌNG (MILESTONES)

| Mốc | Ngày | Đánh dấu |
|:---|:---|:---|
| Deploy Spring Boot + Postgres lên K8s local | Day 14 (15/12/2026) | ⬜ |
| Repo "mini payment gateway" chạy 1 lệnh | Day 21 (22/12/2026) | ⬜ |
| Dự án dùng ≥ 3 tính năng Java mới | Day 35 (05/01/2027) | ⬜ |
| Spring Boot 3 + Virtual Threads | Day 42 (12/01/2027) | ⬜ |
| Điểm thi thử SAA-C03 ≥ 75% | Day 55 (25/01/2027) | ⬜ |
| App chạy trên AWS (ECS + RDS) | Day 63 (02/02/2027) | ⬜ |
| CI/CD tự động | Day 70 (09/02/2027) | ⬜ |
| Điểm thi thử SAA-C03 ≥ 80% | Day 73 (12/02/2027) | ⬜ |
| **ĐỖ CHỨNG CHỈ SAA-C03** | Day 80 (19/02/2027) | ⬜ |

---

## 💡 MẸO TRA CỨU NHANH

1. **Dùng `Ctrl + F`** (hoặc `Cmd + F` trên Mac) để tìm từ khóa trong file `.md`.
2. **Dùng GitHub search** — gõ từ khóa vào ô search của repo để tìm trong toàn bộ file.
3. **Dùng VS Code** — mở folder repo, dùng `Ctrl + P` để mở nhanh file theo tên.
4. **Bookmark** file `QUICK-REFERENCE.md` này để mở nhanh mỗi ngày.

---

## 🆘 KHI GẶP KHÓ KHĂN

| Tình huống | Làm gì |
|:---|:---|
| Không hiểu khái niệm | Xem `RESOURCES.md` → tìm tài nguyên tương ứng |
| Chậm tiến độ | Dùng **ngày buffer** (Day 27) hoặc dồn việc nhẹ sang cuối tuần |
| Mất động lực | Đọc lại `README.md` → xem mục tiêu dài hạn |
| Không biết bắt đầu từ đâu | Mở `PLAN-DETAILED.md` → tìm Day hiện tại |
| Cần tra cứu nhanh | Mở file này (`QUICK-REFERENCE.md`) |

---

## 📞 LIÊN KẾT NHANH

- [Kế hoạch chi tiết 84 ngày](PLAN-DETAILED.md)
- [Tiến độ](PROGRESS.md)
- [Tài nguyên](RESOURCES.md)
- [Checklist hàng ngày](DAILY-CHECKLIST.md)
- [Giai đoạn 1](phase-1/README.md)
- [Dự án mẫu](mini-payment-gateway/README.md)
