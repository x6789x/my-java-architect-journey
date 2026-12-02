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
