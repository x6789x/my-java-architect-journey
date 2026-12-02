#!/bin/bash

# ============================================================
# SCRIPT TỰ ĐỘNG TẠO CẤU TRÚC GIAI ĐOẠN 1
# My Java Architect Journey
# Bao gồm: cấu trúc thư mục + file mẫu + PLAN-DETAILED + QUICK-REFERENCE
# ============================================================

set -e  # Dừng nếu có lỗi

ROOT="my-java-architect-journey"

echo "🚀 Đang tạo cấu trúc thư mục: $ROOT"
mkdir -p "$ROOT"
cd "$ROOT"

# ============================================================
# TẠO CẤU TRÚC THƯ MỤC
# ============================================================

echo "📁 Tạo 12 tuần..."

WEEKS=(
  "week-01-docker"
  "week-02-k8s-basics"
  "week-03-k8s-advanced"
  "week-04-k8s-final"
  "week-05-java-new"
  "week-06-virtual-threads"
  "week-07-aws-basics-1"
  "week-08-aws-basics-2"
  "week-09-deploy-aws"
  "week-10-cicd"
  "week-11-exam-review-1"
  "week-12-certification"
)

for week in "${WEEKS[@]}"; do
  mkdir -p "phase-1/$week/notes"
  mkdir -p "phase-1/$week/exercises"
  mkdir -p "phase-1/$week/evidence"
done

echo "📁 Tạo thư mục dự án mẫu..."
mkdir -p "mini-payment-gateway/src"
mkdir -p "mini-payment-gateway/docs"
mkdir -p "mini-payment-gateway/.github/workflows"

echo "✅ Đã tạo xong cấu trúc thư mục"

# ============================================================
# TẠO FILE README.md (GỐC)
# ============================================================

cat > README.md << 'EOF'
# My Java Architect Journey

## Mục tiêu
Từ Senior Java Backend Developer → Solution Architect chuyên sâu Fintech.

## Giai đoạn 1: Nền tảng hiện đại (T12/2026 – T2/2027)
- [ ] Docker & Kubernetes
- [ ] Java 17/21, Spring Boot 3
- [ ] AWS SAA-C03
- [ ] Dự án mẫu "mini payment gateway"

## Cấu trúc repo
- `phase-1/` — Kế hoạch và bài tập từng tuần
- `mini-payment-gateway/` — Dự án mẫu xuyên suốt
- `PROGRESS.md` — Theo dõi tiến độ
- `RESOURCES.md` — Tài nguyên học tập
- `PLAN.md` — Kế hoạch tóm tắt 84 ngày
- `PLAN-DETAILED.md` — Kế hoạch chi tiết từng ngày (84 ngày)
- `QUICK-REFERENCE.md` — Hướng dẫn tra cứu nhanh
- `DAILY-CHECKLIST.md` — Checklist hàng ngày

## Trạng thái
🟨 Đang thực hiện — Tuần 1/12

## Bắt đầu từ đâu?
👉 Đọc `QUICK-REFERENCE.md` để biết cách tra cứu và bắt đầu.
EOF

# ============================================================
# TẠO FILE QUICK-REFERENCE.md
# ============================================================

cat > QUICK-REFERENCE.md << 'EOF'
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
EOF

# ============================================================
# TẠO FILE PLAN-DETAILED.md (84 NGÀY)
# ============================================================

cat > PLAN-DETAILED.md << 'PLANEOF'
# PLAN-DETAILED — Kế hoạch chi tiết 84 ngày

> **Giai đoạn 1:** Nền tảng hiện đại (T12/2026 – T2/2027)
> **Mục tiêu:** AWS SAA-C03 + dự án mẫu "mini payment gateway" + nền tảng Docker/K8s/Java mới
> **Thời gian cam kết:** 1–2 giờ/ngày (tối thiểu), cuối tuần 3–4 giờ/ngày
> **Quy ước:** Ngày có dấu ⭐ là ngày quan trọng, cần hoàn thành deliverable

---

## 📦 THÁNG 12/2026 — DOCKER & KUBERNETES

### TUẦN 1: DOCKER NÂNG CAO

| Ngày | Ngày cụ thể | Học gì | Kết quả cần đạt | Lưu lại |
|:---|:---|:---|:---|:---|
| **Day 1** | 02/12/2026 | Docker fundamentals: Image, Container, Dockerfile, Layer caching. Đọc Docker Get Started. | Hiểu Image vs Container. Chạy được `docker run hello-world`. | `notes/day-01.md` + commit repo khởi tạo |
| **Day 2** ⭐ | 03/12/2026 | Multi-stage build. Viết Dockerfile cho Spring Boot app đơn giản. | Dockerfile multi-stage hoàn chỉnh. Build thành công, image < 200MB. | `exercises/Dockerfile` + `evidence/day-02-image-size.png` |
| **Day 3** | 04/12/2026 | Docker Compose: services, networks, volumes. Đọc Docker Compose Docs. | Hiểu cấu trúc `docker-compose.yml` cơ bản. | `notes/day-03.md` |
| **Day 4** ⭐ | 05/12/2026 | Viết `docker-compose.yml` chạy Spring Boot + Postgres. | `docker-compose up` chạy thành công, app kết nối được Postgres. | `exercises/docker-compose.yml` + screenshot |
| **Day 5** | 06/12/2026 | Docker networking: bridge, host, overlay. | Hiểu app trong container gọi nhau qua network. | `notes/day-05.md` |
| **Day 6** | 07/12/2026 | Docker best practices: non-root user, `.dockerignore`, security scan. | Cập nhật Dockerfile: non-root user, `.dockerignore`. Chạy `docker scan`. | `exercises/Dockerfile` (cập nhật) + `evidence/day-06-scan-result.png` |
| **Day 7** ⭐ | 08/12/2026 | **Tổng kết tuần 1:** Push image lên Docker Hub. Viết `README.md` tuần 1. | Repo có `week-01-docker/` hoàn chỉnh, README hướng dẫn chạy bằng `docker-compose up`. | Commit + `week-01-docker/README.md` |

**✅ Deliverable tuần 1:** Repo GitHub có `docker/` (Dockerfile + docker-compose.yml) + README chạy 1 lệnh.

---

### TUẦN 2: KUBERNETES CƠ BẢN (PHẦN 1)

| Ngày | Ngày cụ thể | Học gì | Kết quả cần đạt | Lưu lại |
|:---|:---|:---|:---|:---|
| **Day 8** | 09/12/2026 | K8s architecture: Control Plane, Node, Pod. Cài minikube hoặc kind. | Cài thành công. `kubectl get nodes` hiển thị node `Ready`. | `notes/day-08.md` + screenshot `kubectl get nodes` |
| **Day 9** | 10/12/2026 | Pod, Deployment. Viết YAML deploy Spring Boot app (1 replica). | `kubectl apply -f deployment.yaml` thành công. Pod `Running`. | `exercises/deployment.yaml` + commit |
| **Day 10** ⭐ | 11/12/2026 | Service (ClusterIP, NodePort, LoadBalancer). Expose app bằng NodePort. | Truy cập được app qua `minikube service`. | `exercises/service.yaml` + screenshot truy cập app |
| **Day 11** | 12/12/2026 | ConfigMap, Secret. | App đọc config từ ConfigMap, password từ Secret. | `exercises/configmap.yaml`, `secret.yaml` + commit |
| **Day 12** ⭐ | 13/12/2026 | Liveness/Readiness probe, resource limit. | Thêm probe + resource limit vào deployment. Test probe hoạt động. | `exercises/deployment.yaml` (cập nhật) + `evidence/day-12-probe.png` |
| **Day 13** | 14/12/2026 | Ingress. Cài Ingress Controller (nginx). | Viết `ingress.yaml`, truy cập app qua domain local. | `exercises/ingress.yaml` + screenshot |
| **Day 14** ⭐ | 15/12/2026 | **Tổng kết tuần 2:** Deploy lại toàn bộ từ đầu (không copy). Viết `README.md`. | Toàn bộ YAML tự viết, app chạy được trên K8s. | Commit + `week-02-k8s-basics/README.md` |

**✅ Deliverable tuần 2:** Thư mục `k8s/` với đầy đủ YAML: `deployment.yaml`, `service.yaml`, `configmap.yaml`, `secret.yaml`, `ingress.yaml`.

---

### TUẦN 3: KUBERNETES NÂNG CAO + KHỞI TẠO DỰ ÁN MẪU

| Ngày | Ngày cụ thể | Học gì | Kết quả cần đạt | Lưu lại |
|:---|:---|:---|:---|:---|
| **Day 15** | 16/12/2026 | Namespace, ResourceQuota, HPA. | Tạo namespace riêng. Cấu hình HPA scale theo CPU. | `exercises/hpa.yaml`, `namespace.yaml` + commit |
| **Day 16** ⭐ | 17/12/2026 | PersistentVolume, PVC, StatefulSet. Deploy Postgres bằng StatefulSet + PVC. | Postgres chạy với PVC, dữ liệu persist sau khi restart pod. | `exercises/postgres-statefulset.yaml` + screenshot |
| **Day 17** | 18/12/2026 | Kết nối app với Postgres trong K8s. | App trong K8s kết nối được Postgres trong K8s. | Cập nhật `configmap.yaml` + commit |
| **Day 18** ⭐ | 19/12/2026 | **Khởi tạo dự án "mini payment gateway":** Spring Initializr, Java 21, Spring Boot 3. | Repo GitHub public. Project structure chuẩn. Chạy được `mvn spring-boot:run`. | Repo `mini-payment-gateway` + commit đầu tiên |
| **Day 19** | 20/12/2026 | Viết API `POST /transactions` (tạo giao dịch). | API chạy được, trả về transaction ID. Test bằng Postman/curl. | Commit + screenshot Postman |
| **Day 20** | 21/12/2026 | Viết API `GET /accounts/{id}/balance` (lấy số dư). | API chạy được, trả về balance. | Commit + screenshot Postman |
| **Day 21** ⭐ | 22/12/2026 | **Tổng kết tuần 3:** Viết README dự án (hướng dẫn chạy 1 lệnh). Cập nhật PROGRESS.md. | README có hướng dẫn `docker-compose up` hoặc `mvn spring-boot:run`. | `mini-payment-gateway/README.md` |

**✅ Deliverable tuần 3:** Repo GitHub public "mini payment gateway" với API cơ bản + README.

---

### TUẦN 4: HOÀN THIỆN K8S + TÀI LIỆU

| Ngày | Ngày cụ thể | Học gì | Kết quả cần đạt | Lưu lại |
|:---|:---|:---|:---|:---|
| **Day 22** | 23/12/2026 | Ôn tập toàn bộ K8s: Pod, Deployment, Service, ConfigMap, Secret, Ingress, Probe, Resource Limit, HPA, PVC. | Deploy lại dự án mẫu lên K8s từ đầu, không copy. | Commit |
| **Day 23** | 24/12/2026 | Debug K8s: `kubectl logs`, `kubectl describe`, `kubectl exec`. | Tạo tình huống lỗi (sai config), dùng kubectl debug và sửa. | `notes/day-23.md` + screenshot |
| **Day 24** | 25/12/2026 | Viết tài liệu K8s cho dự án. | File `docs/k8s-setup.md` hướng dẫn từng bước deploy. | `mini-payment-gateway/docs/k8s-setup.md` |
| **Day 25** | 26/12/2026 | Ôn tập + bổ sung tài liệu. | Tài liệu hoàn chỉnh, có screenshot minh họa. | Commit |
| **Day 26** | 27/12/2026 | Review lại toàn bộ tuần 1–4. | Danh sách những gì đã học, những gì còn yếu. | `notes/day-26-review.md` |
| **Day 27** | 28/12/2026 | Nghỉ / buffer (nếu chậm tiến độ, dùng ngày này để bắt kịp). | — | — |
| **Day 28** ⭐ | 29/12/2026 | **Tổng kết tháng 12:** Viết `PROGRESS.md` tháng 12. Chuẩn bị cho tháng 1. | `PROGRESS.md` cập nhật đầy đủ. | Commit + `phase-1/PROGRESS.md` |

**✅ Deliverable tuần 4:** `docs/k8s-setup.md` hoàn chỉnh + `PROGRESS.md` tháng 12.

---

## ☕ THÁNG 1/2027 — JAVA MỚI, SPRING BOOT 3, AWS CƠ BẢN

### TUẦN 5: JAVA 17/21 — RECORD, SEALED CLASS, PATTERN MATCHING

| Ngày | Ngày cụ thể | Học gì | Kết quả cần đạt | Lưu lại |
|:---|:---|:---|:---|:---|
| **Day 29** | 30/12/2026 | Record: định nghĩa, cách dùng. Đọc Baeldung Java 15. | Hiểu Record, viết được Record đơn giản. | `notes/day-29.md` |
| **Day 30** ⭐ | 31/12/2026 | Áp dụng Record vào dự án mẫu: DTO dùng Record. | Refactor DTO trong dự án mẫu sang Record. Commit. | Commit `[Week 5][Day 30] Refactor DTO to Record` |
| **Day 31** | 01/01/2027 | Sealed Class: định nghĩa, cách dùng. | Hiểu Sealed Class, viết được ví dụ. | `notes/day-31.md` |
| **Day 32** ⭐ | 02/01/2027 | Áp dụng Sealed Class vào dự án mẫu: Transaction type. | Refactor Transaction type sang Sealed Class. Commit. | Commit `[Week 5][Day 32] Sealed Class for Transaction` |
| **Day 33** | 03/01/2027 | Pattern Matching for `instanceof` và `switch`. | Viết được ví dụ Pattern Matching. | `notes/day-33.md` |
| **Day 34** ⭐ | 04/01/2027 | Áp dụng Pattern Matching vào dự án mẫu: xử lý logic giao dịch. | Refactor logic xử lý giao dịch dùng Pattern Matching. Commit. | Commit `[Week 5][Day 34] Pattern Matching` |
| **Day 35** ⭐ | 05/01/2027 | **Tổng kết tuần 5:** Viết `docs/java-new-features.md`. | File tóm tắt các tính năng đã dùng trong dự án. | `mini-payment-gateway/docs/java-new-features.md` |

**✅ Deliverable tuần 5:** Dự án mẫu dùng ≥ 3 tính năng Java mới + `docs/java-new-features.md`.

---

### TUẦN 6: VIRTUAL THREADS + SPRING BOOT 3 MIGRATION

| Ngày | Ngày cụ thể | Học gì | Kết quả cần đạt | Lưu lại |
|:---|:---|:---|:---|:---|
| **Day 36** | 06/01/2027 | Virtual Threads: lý thuyết, cơ chế. Đọc JEP 444. | Hiểu Virtual Threads là gì, tại sao cần. | `notes/day-36.md` |
| **Day 37** ⭐ | 07/01/2027 | Viết benchmark so sánh Virtual Threads vs Platform Threads (I/O-bound). | Benchmark chạy được, có số liệu cụ thể. | `exercises/benchmark/` + `evidence/day-37-benchmark.png` |
| **Day 38** | 08/01/2027 | Spring Boot 2 → 3 migration: `javax` → `jakarta`, breaking changes. | Hiểu các thay đổi chính. | `notes/day-38.md` |
| **Day 39** ⭐ | 09/01/2027 | Nâng cấp dự án mẫu lên Spring Boot 3 (nếu chưa). Ghi lại lỗi gặp phải. | Dự án chạy trên Spring Boot 3. | Commit + `notes/day-39-migration-issues.md` |
| **Day 40** | 10/01/2027 | Áp dụng Virtual Threads vào dự án mẫu: `spring.threads.virtual.enabled=true`. | App chạy với Virtual Threads. Test lại API. | Commit `[Week 6][Day 40] Enable Virtual Threads` |
| **Day 41** | 11/01/2027 | Viết `docs/spring-boot-3-migration.md`. | File ghi lại "những gì vỡ khi nâng cấp" + cách sửa. | `mini-payment-gateway/docs/spring-boot-3-migration.md` |
| **Day 42** ⭐ | 12/01/2027 | **Tổng kết tuần 6:** Review benchmark, hoàn thiện tài liệu. | Benchmark + migration doc hoàn chỉnh. | Commit + `week-06/README.md` |

**✅ Deliverable tuần 6:** Benchmark Virtual Threads + `docs/spring-boot-3-migration.md`.

---

### TUẦN 7: AWS CƠ BẢN (PHẦN 1)

| Ngày | Ngày cụ thể | Học gì | Kết quả cần đạt | Lưu lại |
|:---|:---|:---|:---|:---|
| **Day 43** | 13/01/2027 | Tạo tài khoản AWS Free Tier. IAM: User, Group, Role, Policy. | Tạo IAM User với quyền Admin. Bật MFA. | `notes/day-43.md` + screenshot IAM |
| **Day 44** | 14/01/2027 | VPC: Subnet, Route Table, Internet Gateway, Security Group. | Tạo VPC với 2 subnet (public/private). | `notes/day-44.md` + screenshot VPC |
| **Day 45** ⭐ | 15/01/2027 | EC2: Instance types, AMI, Security Group. | Khởi tạo EC2 instance, SSH vào được. | `notes/day-45.md` + screenshot SSH |
| **Day 46** | 16/01/2027 | RDS: Multi-AZ, Read Replica. | Tạo RDS Postgres (Free Tier). Kết nối từ EC2. | `notes/day-46.md` + screenshot |
| **Day 47** | 17/01/2027 | S3: Bucket, Storage Class, Versioning. | Tạo S3 bucket, upload file, bật versioning. | `notes/day-47.md` + screenshot |
| **Day 48** | 18/01/2027 | CloudWatch cơ bản: Metrics, Logs, Alarm. | Tạo CloudWatch alarm cho EC2 CPU. | `notes/day-48.md` + screenshot alarm |
| **Day 49** ⭐ | 19/01/2027 | **Tổng kết tuần 7:** Viết `docs/aws-basics.md`. | File ghi chú với screenshot + giải thích từng dịch vụ. | `mini-payment-gateway/docs/aws-basics.md` |

**✅ Deliverable tuần 7:** `docs/aws-basics.md` với screenshot + giải thích.

---

### TUẦN 8: AWS CƠ BẢN (PHẦN 2) + LUYỆN THI SAA-C03

| Ngày | Ngày cụ thể | Học gì | Kết quả cần đạt | Lưu lại |
|:---|:---|:---|:---|:---|
| **Day 50** | 20/01/2027 | SQS: Standard vs FIFO. SNS. | Tạo SQS queue, gửi/nhận message bằng AWS CLI. | `notes/day-50.md` + screenshot |
| **Day 51** | 21/01/2027 | ECS/EKS: Container orchestration trên AWS. So sánh EKS vs ECS. | Hiểu sự khác biệt, biết khi nào dùng cái nào. | `notes/day-51.md` |
| **Day 52** ⭐ | 22/01/2027 | Tạo ECS Cluster (Fargate). Deploy một container đơn giản. | Container chạy trên ECS Fargate. | `notes/day-52.md` + screenshot |
| **Day 53** | 23/01/2027 | Bắt đầu khóa **Stephane Maarek SAA-C03** (Udemy). Học Section 1–2. | Hoàn thành Section 1–2. | `notes/day-53.md` |
| **Day 54** | 24/01/2027 | Học tiếp Section 3–4. | Hoàn thành Section 3–4. | `notes/day-54.md` |
| **Day 55** ⭐ | 25/01/2027 | **Làm bài thi thử SAA-C03 lần 1** (Tutorials Dojo). | **Điểm ≥ 75%.** Ghi lại câu sai. | `evidence/day-55-practice-exam-1.png` + `notes/day-55-wrong-answers.md` |
| **Day 56** ⭐ | 26/01/2027 | **Tổng kết tuần 8:** Review câu sai, lên kế hoạch ôn tập. | Danh sách chủ đề cần ôn lại. | `notes/day-56-review.md` |

**✅ Deliverable tuần 8:** Điểm thi thử ≥ 75% + danh sách câu sai.

---

## 🚀 THÁNG 2/2027 — DEPLOY AWS, CI/CD, THI CHỨNG CHỈ

### TUẦN 9: DEPLOY DỰ ÁN LÊN AWS (ECS + RDS)

| Ngày | Ngày cụ thể | Học gì | Kết quả cần đạt | Lưu lại |
|:---|:---|:---|:---|:---|
| **Day 57** | 27/01/2027 | Chuẩn bị hạ tầng AWS: VPC, RDS Postgres, ECR. | Tạo VPC, RDS, ECR repository. | `notes/day-57.md` + screenshot |
| **Day 58** ⭐ | 28/01/2027 | Push Docker image lên ECR. | Image có trong ECR. | `evidence/day-58-ecr.png` |
| **Day 59** | 29/01/2027 | ECS Task Definition, Service. | Tạo Task Definition trỏ đến image trong ECR. | `notes/day-59.md` |
| **Day 60** ⭐ | 30/01/2027 | Deploy app lên ECS Fargate. Kết nối với RDS. | App chạy trên ECS, kết nối được RDS. | `evidence/day-60-ecs-running.png` |
| **Day 61** | 31/01/2027 | Cấu hình CloudWatch Logs cho app. | Log của app hiển thị trên CloudWatch. | `evidence/day-61-cloudwatch-logs.png` |
| **Day 62** | 01/02/2027 | Cấu hình CloudWatch Alarm cho CPU/Memory. | Alarm hoạt động. | `evidence/day-62-alarm.png` |
| **Day 63** ⭐ | 02/02/2027 | **Tổng kết tuần 9:** Vẽ sơ đồ hạ tầng (draw.io), cập nhật README. | Sơ đồ hạ tầng + screenshot app chạy trên AWS. | `mini-payment-gateway/docs/aws-architecture.png` |

**✅ Deliverable tuần 9:** App chạy trên AWS + sơ đồ hạ tầng trong README.

---

### TUẦN 10: CI/CD VỚI GITHUB ACTIONS

| Ngày | Ngày cụ thể | Học gì | Kết quả cần đạt | Lưu lại |
|:---|:---|:---|:---|:---|
| **Day 64** | 03/02/2027 | GitHub Actions: Workflow, Job, Step, Action. | Hiểu cấu trúc workflow. | `notes/day-64.md` |
| **Day 65** ⭐ | 04/02/2027 | Viết workflow build + test Java app. | Workflow chạy thành công khi push code. | `.github/workflows/build.yml` + commit |
| **Day 66** | 05/02/2027 | Viết workflow push image lên ECR. | Image được push lên ECR tự động. | `.github/workflows/deploy.yml` (cập nhật) |
| **Day 67** ⭐ | 06/02/2027 | Viết workflow deploy lên ECS. | App được deploy tự động lên ECS. | `.github/workflows/deploy.yml` (hoàn chỉnh) |
| **Day 68** | 07/02/2027 | Test pipeline end-to-end. | Push code → tự build → tự deploy thành công. | `evidence/day-68-pipeline.png` |
| **Day 69** | 08/02/2027 | Viết hướng dẫn CI/CD trong README. | README có mục CI/CD. | `mini-payment-gateway/README.md` (cập nhật) |
| **Day 70** ⭐ | 09/02/2027 | **Tổng kết tuần 10:** Review pipeline, sửa lỗi nếu có. | Pipeline ổn định, chạy tự động. | `week-10/README.md` |

**✅ Deliverable tuần 10:** `.github/workflows/deploy.yml` hoàn chỉnh + push code là tự deploy.

---

### TUẦN 11: ÔN THI SAA-C03 (TUẦN 1)

| Ngày | Ngày cụ thể | Học gì | Kết quả cần đạt | Lưu lại |
|:---|:---|:---|:---|:---|
| **Day 71** | 10/02/2027 | Ôn lại chủ đề yếu từ bài thi thử 1: Security, VPC, RDS. | Đọc lại tài liệu, làm lại câu sai. | `notes/day-71.md` |
| **Day 72** | 11/02/2027 | Ôn tiếp: S3, SQS, Lambda, DynamoDB. | Làm quiz cuối chương. | `notes/day-72.md` |
| **Day 73** ⭐ | 12/02/2027 | **Làm bài thi thử SAA-C03 lần 2.** | **Điểm ≥ 80%.** | `evidence/day-73-practice-exam-2.png` |
| **Day 74** | 13/02/2027 | Review câu sai bài 2. | Danh sách câu sai mới. | `notes/day-74-wrong-answers.md` |
| **Day 75** | 14/02/2027 | Ôn tập tổng hợp: tất cả dịch vụ chính. | Tự tin trả lời câu hỏi lý thuyết. | `notes/day-75.md` |
| **Day 76** | 15/02/2027 | Ôn tập + làm quiz. | Điểm quiz ≥ 85%. | `notes/day-76.md` |
| **Day 77** ⭐ | 16/02/2027 | **Tổng kết tuần 11:** Lên lịch thi chính thức. | Đặt lịch thi qua Pearson VUE. | `notes/day-77-exam-scheduled.md` |

**✅ Deliverable tuần 11:** Điểm thi thử ≥ 80% + lịch thi đã đặt.

---

### TUẦN 12: THI CHỨNG CHỈ + TỔNG KẾT

| Ngày | Ngày cụ thể | Học gì | Kết quả cần đạt | Lưu lại |
|:---|:---|:---|:---|:---|
| **Day 78** | 17/02/2027 | Ôn tập lần cuối. Làm bài thi thử lần 3. | **Điểm ≥ 85%.** | `evidence/day-78-practice-exam-3.png` |
| **Day 79** | 18/02/2027 | Nghỉ ngơi, chuẩn bị tâm lý thi. | — | — |
| **Day 80** ⭐⭐ | 19/02/2027 | **THI CHỨNG CHỈ AWS SAA-C03.** | **ĐỖ.** | `evidence/day-80-certificate.png` |
| **Day 81** | 20/02/2027 | Viết blog tổng kết hành trình. | Bài blog hoàn chỉnh. | Link blog (Medium/LinkedIn) |
| **Day 82** | 21/02/2027 | Cập nhật CV, portfolio. | CV có chứng chỉ AWS + dự án mẫu. | `CV.pdf` (cập nhật) |
| **Day 83** | 22/02/2027 | Review toàn bộ Giai đoạn 1. | Danh sách thành tựu + bài học. | `phase-1/README.md` (tổng kết) |
| **Day 84** ⭐ | 23/02/2027 | **Tổng kết Giai đoạn 1:** Viết `PROGRESS.md` cuối cùng. Lên kế hoạch Giai đoạn 2. | `PROGRESS.md` hoàn chỉnh + kế hoạch Giai đoạn 2. | Commit + `PROGRESS.md` |

**✅ Deliverable tuần 12:** Chứng chỉ AWS SAA-C03 + blog + CV cập nhật + `PROGRESS.md` tổng kết.

---

## 📊 TÓM TẮT DELIVERABLE THEO TUẦN

| Tuần | Deliverable chính | Ngày hoàn thành |
|:---|:---|:---|
| 1 | Dockerfile multi-stage + docker-compose | Day 7 (08/12/2026) |
| 2 | YAML K8s đầy đủ (deployment, service, configmap, secret, ingress) | Day 14 (15/12/2026) |
| 3 | Repo "mini payment gateway" với API cơ bản | Day 21 (22/12/2026) |
| 4 | `docs/k8s-setup.md` + PROGRESS tháng 12 | Day 28 (29/12/2026) |
| 5 | `docs/java-new-features.md` + code refactor | Day 35 (05/01/2027) |
| 6 | Benchmark Virtual Threads + `docs/spring-boot-3-migration.md` | Day 42 (12/01/2027) |
| 7 | `docs/aws-basics.md` với screenshot | Day 49 (19/01/2027) |
| 8 | Điểm thi thử SAA-C03 ≥ 75% | Day 55 (25/01/2027) |
| 9 | App chạy trên AWS + sơ đồ hạ tầng | Day 63 (02/02/2027) |
| 10 | `.github/workflows/deploy.yml` | Day 70 (09/02/2027) |
| 11 | Điểm thi thử ≥ 80% + lịch thi | Day 77 (16/02/2027) |
| 12 | **Đỗ chứng chỉ SAA-C03** + blog + CV | Day 80 (19/02/2027) |

---

## 🎯 CHECKLIST TỔNG KẾT GIAI ĐOẠN 1

- [ ] Deploy Spring Boot + Postgres lên K8s local (Day 14)
- [ ] Repo "mini payment gateway" chạy 1 lệnh (Day 21)
- [ ] Dự án dùng ≥ 3 tính năng Java mới (Day 35)
- [ ] Spring Boot 3 + Virtual Threads (Day 42)
- [ ] Điểm thi thử SAA-C03 ≥ 80% (Day 73)
- [ ] App chạy trên AWS (ECS + RDS) (Day 63)
- [ ] CI/CD tự động (Day 70)
- [ ] **Đỗ chứng chỉ SAA-C03** (Day 80)
- [ ] Blog + CV cập nhật (Day 82)

---

## 💡 MẸO DUY TRÌ KỶ LUẬT

1. **Đặt báo thức học cố định** — ví dụ 20h–22h mỗi tối. Không thương lượng.
2. **Commit mỗi ngày** — dù chỉ là ghi chú. Chuỗi commit liên tục tạo động lực.
3. **Chia sẻ tiến độ lên LinkedIn** — mỗi Chủ nhật đăng 1 post ngắn. Có cộng đồng theo dõi → có trách nhiệm.
4. **Tự thưởng** — hoàn thành tuần, tự thưởng 1 buổi cà phê/phim.
5. **Nếu chậm tiến độ** — dùng **ngày buffer** (Day 27) để bắt kịp. Không dồn sang tuần sau.

---

## 📅 LỊCH NGHỈ / BUFFER

| Ngày | Lý do |
|:---|:---|
| Day 27 (28/12/2026) | Buffer cuối tháng 12 |
| Day 79 (18/02/2027) | Nghỉ trước ngày thi |

> **Lưu ý:** Nếu có ngày lễ, Tết, hoặc việc gia đình, bạn có thể dùng ngày buffer hoặc dời lịch. Quan trọng là **giữ nhịp độ**, không bỏ quá 2 ngày liên tiếp.
PLANEOF

# ============================================================
# TẠO CÁC FILE CÒN LẠI (PROGRESS, RESOURCES, PLAN, CHECKLIST)
# ============================================================

cat > PROGRESS.md << 'EOF'
# PROGRESS — Giai đoạn 1

## Tổng quan
- **Bắt đầu:** 02/12/2026
- **Mục tiêu:** AWS SAA-C03 + dự án mẫu + nền tảng K8s/Java mới
- **Trạng thái:** 🟨 Đang thực hiện

## Chú thích trạng thái
- ⬜ Chưa bắt đầu
- 🟨 Đang làm
- ✅ Hoàn thành

## Tiến độ theo tuần

| Tuần | Chủ đề | Trạng thái | Ngày hoàn thành | Ghi chú |
|:---|:---|:---|:---|:---|
| 1 | Docker nâng cao | ⬜ | | |
| 2 | K8s cơ bản (1) | ⬜ | | |
| 3 | K8s nâng cao + dự án mẫu | ⬜ | | |
| 4 | Hoàn thiện K8s | ⬜ | | |
| 5 | Java 17/21 mới | ⬜ | | |
| 6 | Virtual Threads + Spring Boot 3 | ⬜ | | |
| 7 | AWS cơ bản (1) | ⬜ | | |
| 8 | AWS cơ bản (2) + thi thử | ⬜ | | |
| 9 | Deploy lên AWS | ⬜ | | |
| 10 | CI/CD GitHub Actions | ⬜ | | |
| 11 | Ôn thi SAA-C03 | ⬜ | | |
| 12 | Thi chứng chỉ | ⬜ | | |

## Checklist tổng kết
- [ ] Deploy Spring Boot + Postgres lên K8s local
- [ ] Repo "mini payment gateway" chạy 1 lệnh
- [ ] Dự án dùng ≥ 3 tính năng Java mới
- [ ] Spring Boot 3 + Virtual Threads
- [ ] Điểm thi thử SAA-C03 ≥ 80%
- [ ] App chạy trên AWS (ECS + RDS)
- [ ] CI/CD tự động
- [ ] Đỗ chứng chỉ SAA-C03
- [ ] Blog + CV cập nhật
EOF

cat > RESOURCES.md << 'EOF'
# RESOURCES — Tài nguyên học tập

## Docker & Kubernetes
| Tài nguyên | URL |
|:---|:---|
| Docker Get Started | https://docs.docker.com/get-started/ |
| Baeldung: Spring Boot + PostgreSQL + Docker | https://www.baeldung.com/spring-boot-postgresql-docker |
| Kubernetes Tutorials | https://kubernetes.io/docs/tutorials/ |
| Minikube Start | https://minikube.sigs.k8s.io/docs/start/ |

## Java mới
| Tài nguyên | URL |
|:---|:---|
| Baeldung: Java 15 | https://www.baeldung.com/java-15-new |
| Baeldung: Java 16 | https://www.baeldung.com/java-16-new-features |
| JEP 444 — Virtual Threads | https://openjdk.org/jeps/444 |
| Oracle: Virtual Threads | https://docs.oracle.com/en/java/javase/21/core/virtual-threads.html |
| Baeldung: Spring Boot 2 → 3 | https://www.baeldung.com/spring-boot-3-migration |
| Spring Boot 3.0 Release Notes | https://github.com/spring-projects/spring-boot/wiki/Spring-Boot-3.0-Release-Notes |

## AWS
| Tài nguyên | URL |
|:---|:---|
| AWS IAM User Guide | https://docs.aws.amazon.com/IAM/latest/UserGuide/introduction.html |
| AWS VPC User Guide | https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html |
| AWS RDS Getting Started | https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/CHAP_GettingStarted.html |
| AWS S3 Getting Started | https://docs.aws.amazon.com/AmazonS3/latest/userguide/GetStartedWithS3.html |
| AWS CloudWatch Getting Started | https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/GettingSetup.html |
| AWS SQS Getting Started | https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/sqs-getting-started.html |
| AWS ECS Fargate Getting Started | https://docs.aws.amazon.com/AmazonECS/latest/developerguide/getting-started-fargate.html |
| Khóa học SAA-C03 (Udemy) | https://www.udemy.com/course/aws-certified-solutions-architect-associate-saa-c03/ |
| Thi thử Tutorials Dojo | https://portal.tutorialsdojo.com/product/aws-certified-solutions-architect-associate-practice-exams/ |

## Bổ trợ
| Tài nguyên | URL |
|:---|:---|
| System Design Primer | https://github.com/donnemartin/system-design-primer |
EOF

cat > PLAN.md << 'EOF'
# PLAN — Kế hoạch tóm tắt 84 ngày

> Chi tiết đầy đủ xem `PLAN-DETAILED.md`. Đây là bản tóm tắt để tra cứu nhanh.

## Tháng 12/2026 — Docker & Kubernetes

| Tuần | Ngày | Chủ đề | Deliverable |
|:---|:---|:---|:---|
| 1 | 1–7 | Docker nâng cao | Dockerfile multi-stage + docker-compose |
| 2 | 8–14 | K8s cơ bản (1) | YAML: deployment, service, configmap, secret, ingress, probe |
| 3 | 15–21 | K8s nâng cao + dự án mẫu | HPA, PVC, StatefulSet + repo "mini payment gateway" |
| 4 | 22–28 | Hoàn thiện K8s | docs/k8s-setup.md + PROGRESS tháng 12 |

## Tháng 1/2027 — Java mới, Spring Boot 3, AWS cơ bản

| Tuần | Ngày | Chủ đề | Deliverable |
|:---|:---|:---|:---|
| 5 | 29–35 | Java 17/21 | docs/java-new-features.md |
| 6 | 36–42 | Virtual Threads + Spring Boot 3 | Benchmark + docs/spring-boot-3-migration.md |
| 7 | 43–49 | AWS cơ bản (1) | docs/aws-basics.md |
| 8 | 50–56 | AWS cơ bản (2) + thi thử | Điểm thi thử ≥ 75% |

## Tháng 2/2027 — Deploy AWS, CI/CD, thi chứng chỉ

| Tuần | Ngày | Chủ đề | Deliverable |
|:---|:---|:---|:---|
| 9 | 57–63 | Deploy lên AWS | App chạy trên AWS + sơ đồ hạ tầng |
| 10 | 64–70 | CI/CD | .github/workflows/deploy.yml |
| 11 | 71–77 | Ôn thi SAA-C03 | Điểm thi thử ≥ 80% |
| 12 | 78–84 | Thi chứng chỉ | Đỗ SAA-C03 + blog + CV |
EOF

cat > DAILY-CHECKLIST.md << 'EOF'
# Checklist hàng ngày

## Mỗi ngày
- [ ] Học theo kế hoạch ngày (xem PLAN-DETAILED.md)
- [ ] Ghi chú vào notes/day-XX.md
- [ ] Commit code (nếu có)
- [ ] Cập nhật PROGRESS.md
- [ ] Lưu evidence vào evidence/

## Mỗi Chủ nhật
- [ ] Review tuần: học gì, kết quả, khó khăn
- [ ] Viết README.md cho tuần
- [ ] Cập nhật PROGRESS.md
- [ ] Lên kế hoạch tuần tới
- [ ] Đăng post LinkedIn (nếu muốn)
EOF

cat > .gitignore << 'EOF'
# Java
*.class
*.jar
*.war
target/
build/
.gradle/

# IDE
.idea/
*.iml
.vscode/
*.swp

# OS
.DS_Store
Thumbs.db

# Logs
*.log

# Environment
.env
*.env.local
EOF

# ============================================================
# TẠO FILE phase-1/README.md
# ============================================================

cat > phase-1/README.md << 'EOF'
# Giai đoạn 1: Nền tảng hiện đại (T12/2026 – T2/2027)

## Mục tiêu
1. Xây nền tảng Docker, Kubernetes, Java hiện đại.
2. Tạo dự án mẫu "mini payment gateway" xuyên suốt.
3. Đạt chứng chỉ AWS Solutions Architect – Associate (SAA-C03).

## Cấu trúc
- week-01-docker/ → week-12-certification/
- Mỗi tuần có: README.md, notes/, exercises/, evidence/

## Trạng thái
🟨 Tuần 1/12 — Đang thực hiện

## Checklist tổng kết Giai đoạn 1
- [ ] Deploy Spring Boot + Postgres lên K8s local
- [ ] Repo "mini payment gateway" chạy 1 lệnh
- [ ] Dự án dùng ≥ 3 tính năng Java mới
- [ ] Spring Boot 3 + Virtual Threads
- [ ] Điểm thi thử SAA-C03 ≥ 80%
- [ ] App chạy trên AWS (ECS + RDS)
- [ ] CI/CD tự động
- [ ] Đỗ chứng chỉ SAA-C03
- [ ] Blog + CV cập nhật
EOF

# ============================================================
# TẠO README.md CHO TỪNG TUẦN
# ============================================================

cat > phase-1/week-01-docker/README.md << 'EOF'
# Tuần 1: Docker nâng cao

## Mục tiêu
- Hiểu Docker fundamentals: Image, Container, Dockerfile, Layer caching
- Viết Dockerfile multi-stage cho Spring Boot app
- Viết docker-compose.yml chạy app + Postgres

## Kết quả cần đạt
- [ ] Dockerfile multi-stage, image < 200MB
- [ ] docker-compose.yml chạy app + Postgres
- [ ] Push image lên Docker Hub
- [ ] README hướng dẫn chạy 1 lệnh

## Ghi chú
*(Cập nhật mỗi ngày)*

## Khó khăn
*(Ghi lại để xem lại)*
EOF

cat > phase-1/week-02-k8s-basics/README.md << 'EOF'
# Tuần 2: Kubernetes cơ bản (Phần 1)

## Mục tiêu
- Cài minikube/kind, hiểu K8s architecture
- Viết YAML: Deployment, Service, ConfigMap, Secret, Ingress
- Thêm liveness/readiness probe, resource limit

## Kết quả cần đạt
- [ ] Tự viết YAML deploy Spring Boot app lên K8s local
- [ ] App chạy được với ConfigMap, Secret, probe, resource limit
- [ ] Thư mục `k8s/` với đầy đủ YAML
EOF

cat > phase-1/week-03-k8s-advanced/README.md << 'EOF'
# Tuần 3: Kubernetes nâng cao + Khởi tạo dự án mẫu

## Mục tiêu
- HPA, PVC, StatefulSet
- Deploy Postgres bằng StatefulSet + PVC
- Khởi tạo dự án "mini payment gateway"

## Kết quả cần đạt
- [ ] Postgres chạy với PVC trên K8s
- [ ] Repo GitHub public "mini payment gateway"
- [ ] API `POST /transactions` và `GET /accounts/{id}/balance`
EOF

cat > phase-1/week-04-k8s-final/README.md << 'EOF'
# Tuần 4: Hoàn thiện K8s + Tài liệu

## Mục tiêu
- Ôn tập toàn bộ K8s
- Debug K8s với kubectl
- Viết tài liệu `docs/k8s-setup.md`

## Kết quả cần đạt
- [ ] Deploy lại dự án từ đầu, không copy
- [ ] `docs/k8s-setup.md` hoàn chỉnh
- [ ] `PROGRESS.md` tháng 12 cập nhật
EOF

cat > phase-1/week-05-java-new/README.md << 'EOF'
# Tuần 5: Java 17/21 — Record, Sealed Class, Pattern Matching

## Mục tiêu
- Học Record, Sealed Class, Pattern Matching
- Áp dụng vào dự án mẫu

## Kết quả cần đạt
- [ ] Dự án dùng ≥ 3 tính năng Java mới
- [ ] `docs/java-new-features.md` hoàn chỉnh
EOF

cat > phase-1/week-06-virtual-threads/README.md << 'EOF'
# Tuần 6: Virtual Threads + Spring Boot 3 Migration

## Mục tiêu
- Học Virtual Threads (JEP 444)
- Nâng cấp dự án lên Spring Boot 3
- Benchmark Virtual Threads vs Platform Threads

## Kết quả cần đạt
- [ ] Benchmark có số liệu cụ thể
- [ ] `docs/spring-boot-3-migration.md` hoàn chỉnh
- [ ] Dự án chạy trên Spring Boot 3 + Virtual Threads
EOF

cat > phase-1/week-07-aws-basics-1/README.md << 'EOF'
# Tuần 7: AWS cơ bản (Phần 1)

## Mục tiêu
- IAM, VPC, EC2, RDS, S3, CloudWatch
- Tạo tài khoản AWS Free Tier

## Kết quả cần đạt
- [ ] Tự tay tạo VPC, EC2, RDS, S3 trên AWS Console
- [ ] `docs/aws-basics.md` với screenshot + giải thích
EOF

cat > phase-1/week-08-aws-basics-2/README.md << 'EOF'
# Tuần 8: AWS cơ bản (Phần 2) + Luyện thi SAA-C03

## Mục tiêu
- SQS, SNS, ECS/EKS
- Bắt đầu khóa SAA-C03 (Stephane Maarek)
- Làm bài thi thử đầu tiên

## Kết quả cần đạt
- [ ] Tạo SQS queue và ECS Cluster
- [ ] Điểm thi thử SAA-C03 ≥ 75%
- [ ] Danh sách câu sai cần ôn lại
EOF

cat > phase-1/week-09-deploy-aws/README.md << 'EOF'
# Tuần 9: Deploy dự án lên AWS (ECS + RDS)

## Mục tiêu
- Chuẩn bị hạ tầng: VPC, RDS, ECR
- Deploy app lên ECS Fargate
- Cấu hình CloudWatch Logs, Alarm

## Kết quả cần đạt
- [ ] App chạy trên AWS (ECS + RDS)
- [ ] CloudWatch Logs hiển thị log của app
- [ ] Sơ đồ hạ tầng (`docs/aws-architecture.png`)
EOF

cat > phase-1/week-10-cicd/README.md << 'EOF'
# Tuần 10: CI/CD với GitHub Actions

## Mục tiêu
- Viết workflow build, test, push ECR, deploy ECS
- Test pipeline end-to-end

## Kết quả cần đạt
- [ ] Push code là tự build, tự deploy
- [ ] `.github/workflows/deploy.yml` hoàn chỉnh
EOF

cat > phase-1/week-11-exam-review-1/README.md << 'EOF'
# Tuần 11: Ôn thi SAA-C03 (Tuần 1)

## Mục tiêu
- Ôn lại chủ đề yếu từ bài thi thử 1
- Làm bài thi thử lần 2
- Đặt lịch thi chính thức

## Kết quả cần đạt
- [ ] Điểm thi thử ≥ 80%
- [ ] Lịch thi đã đặt qua Pearson VUE
EOF

cat > phase-1/week-12-certification/README.md << 'EOF'
# Tuần 12: Thi chứng chỉ + Tổng kết

## Mục tiêu
- Ôn tập lần cuối, làm bài thi thử lần 3
- Thi chứng chỉ AWS SAA-C03
- Viết blog, cập nhật CV

## Kết quả cần đạt
- [ ] Đỗ chứng chỉ AWS SAA-C03
- [ ] Blog tổng kết hành trình
- [ ] CV cập nhật với chứng chỉ và dự án mẫu
EOF

# ============================================================
# TẠO FILE MẪU notes/day-01.md
# ============================================================

cat > phase-1/week-01-docker/notes/day-01.md << 'EOF'
# Day 01 — 02/12/2026

## Học gì hôm nay
- Docker fundamentals: Image, Container, Dockerfile
- Layer caching

## Đã làm
- Đọc Docker Get Started
- Chạy `docker run hello-world`

## Kết quả / Evidence
- Screenshot: evidence/day-01-hello-world.png

## Khó khăn
- Layer caching chưa hiểu rõ → cần đọc thêm

## Ngày mai
- Multi-stage build, viết Dockerfile cho Spring Boot
EOF

# ============================================================
# TẠO FILE README.md CHO DỰ ÁN MẪU
# ============================================================

cat > mini-payment-gateway/README.md << 'EOF'
# Mini Payment Gateway

Dự án mẫu xuyên suốt Giai đoạn 1 — dùng để thực hành Docker, K8s, Java mới, AWS, CI/CD.

## Tech stack
- Java 21, Spring Boot 3
- PostgreSQL
- Docker, Kubernetes
- AWS (ECS Fargate + RDS)
- GitHub Actions (CI/CD)

## Chạy local
```bash
# Cách 1: Docker Compose
docker-compose up

# Cách 2: Maven
mvn spring-boot:run
EOF