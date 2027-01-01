# GoodDay --- E-Statement

Aplikasi web berbasis Laravel dan MySQL untuk pengelolaan data
transaksi, integrasi perbankan, dan notifikasi transaksi.

## Overview Project

<table width="100%" border=0>
    <tr>
        <td align="center" colspan=2>~~ Home Page User Preview ~~</td>
    </tr>
    <tr align="center">
        <td>
             <br>
                <img width="90%" alt="screen shot 2017-08-07 at 12 18 15 pm" src="https://github.com/23fajar23/GoodDay/docs_github/images/ov_user2.png" style="border-radius:10px">
            </br>
        </td>
        <td>
            <br>
                <img width="90%" alt="screen shot 2017-08-07 at 12 18 15 pm" src="https://github.com/23fajar23/GoodDay/docs_github/images/ov_user3.png" style="border-radius:10px">
            </br>
        </td>
    </tr>
    <tr>
        <td align="center" colspan=2>~~ Admin Home Preview ~~</td>
    </tr>
    <tr align="center">
        <td colspan=2>
            <br>
                <img width="90%" alt="screen shot 2017-08-07 at 12 18 15 pm" src="https://github.com/23fajar23/GoodDay/docs_github/images/ov_admin.png" style="border-radius:10px">
            </br>
        </td>
    </tr>
</table>

<br> </br>

GoodDay dikembangkan sebagai aplikasi E-Statement dengan beberapa alur
utama: pengelolaan data bank, pengambilan data transaksi dari Internet
Banking, penyimpanan transaksi, serta pengiriman notifikasi melalui
integrasi API dan SMS Gateway.

Project ini menggunakan satu codebase aplikasi dan dapat dijalankan
melalui dua pendekatan deployment: Docker Compose atau Kubernetes
(Kind). Kedua mode merupakan alternatif dan tidak dijalankan bersamaan
pada host/port yang sama.

## Fitur dan Web Flow

### 1. Bank Management

Aplikasi menyediakan operasi dasar pengelolaan data bank:

- **Create** --- menambahkan data atau konfigurasi bank.
- **Update** --- memperbarui data bank.
- **Read** --- melihat data yang tersimpan.
- **Delete** --- menghapus data setelah konfirmasi.

### 2. Integration Internet Banking

Alur pengambilan data transaksi melalui sistem Internet Banking:

1.  Pengguna memasukkan atau memperbarui data yang diperlukan.
2.  Aplikasi menjalankan proses web scraping ke Internet Banking.
3.  Sistem melakukan login ke Internet Banking. (Tahap ini sedang non-available).
4.  Sistem memeriksa hasil login.
5.  Jika berhasil, data transaksi disimpan ke database.

Keberhasilan proses bergantung pada ketersediaan layanan Internet
Banking dan validitas konfigurasi/akses yang digunakan.

### 3. Autonotif

Autonotif digunakan untuk menyiapkan template pesan notifikasi. Template
yang sudah dikonfigurasi dapat digunakan kembali ketika transaksi baru
diterima.

### 4. Integration API and Notif Transaction

Proses otomatisasi transaksi pada diagram menggunakan Laravel Scheduler
dengan interval pengambilan data setiap menit:

1.  Scheduler menjalankan proses pengambilan data.
2.  Aplikasi mengambil data dari Internet Banking.
3.  Data transaksi baru disimpan ke database.
4.  Sistem mengirimkan notifikasi melalui SMS Gateway.
5.  Data juga dapat diteruskan ke API User sesuai integrasi yang
    dikonfigurasi.

> Interval satu menit merupakan konfigurasi alur pada backend sistem.

## Web Flow

Diagram berikut merangkum alur pengelolaan bank, pengambilan data
Internet Banking, Autonotif, serta integrasi API dan SMS Gateway.

![GoodDay E-Statement Web Flow](docs_github/images/web-flow.webp)

## System Architecture

GoodDay menggunakan satu codebase yang dapat dijalankan melalui dua mode
deployment alternatif.

![GoodDay System Architecture](docs_github/images/system-architecture.webp)

### Mode 1 --- Docker Compose

Docker Compose menjalankan komponen aplikasi pada satu host menggunakan
Docker network dan persistent volume.

Komponen yang digunakan pada deployment ini:

- Aplikasi Laravel.
- Database MySQL 8.
- phpMyAdmin untuk administrasi database.
- Docker network untuk komunikasi antar-container.
- Persistent volume untuk menyimpan data MySQL.

Konfigurasi aktual service dan web server mengikuti `docker-compose.yml`
serta `Dockerfile` pada repository.

### Mode 2 --- Kubernetes (Kind)

Kubernetes (Kind) digunakan untuk menjalankan aplikasi dalam cluster
lokal dengan dua Node:

| Node   | Peran         | Workload                                           |
| ------ | ------------- | -------------------------------------------------- |
| Node 1 | Control Plane | Laravel Pod (Replica 1)                            |
| Node 2 | Worker        | Laravel Pod (Replica 2), MySQL Pod, phpMyAdmin Pod |

Tabel di atas adalah kondisi pada server mini-lab. Pada cluster Kind baru,
kedua Laravel Pod dapat berjalan di Worker sesuai keputusan Kubernetes Scheduler.

Pada deployment ini, komponen aplikasi diatur sebagai berikut:

- Setiap Laravel Pod terdiri dari dua container, yaitu Nginx sebagai web server dan PHP-FPM untuk menjalankan aplikasi Laravel.
- Deployment Laravel menggunakan dua replica.
- Service Kubernetes menyediakan endpoint stabil untuk aplikasi.
- MySQL dijalankan sebagai satu replica dan diakses melalui Service
  `mysql`.
- PVC `mysql-data` digunakan untuk penyimpanan data MySQL.
- phpMyAdmin dijalankan sebagai Deployment dan Service tersendiri pada Node Worker menggunakan image phpmyadmin:5.2-apache, yang sudah menyertakan Apache sebagai web server tanpa memerlukan Nginx tambahan.
- NodePort `30080` digunakan sebagai port akses aplikasi pada Node.
  Pada konfigurasi Kind, port host `8080` dipetakan ke port Node
  `30080`.

**Catatan:** Kind menjalankan Node Kubernetes sebagai container. Karena
itu, container aplikasi yang dikelola Kubernetes berjalan melalui
container runtime di dalam Node Kind dan tidak selalu terlihat sebagai
container aplikasi terpisah pada `docker ps` di host.

## Technology Stack

| Komponen                | Teknologi                      |
| ----------------------- | ------------------------------ |
| Backend                 | Laravel 8                      |
| Runtime                 | PHP 8.0 (PHP-FPM)              |
| Database                | MySQL 8.0                      |
| Web Server              | Nginx                          |
| Database Management     | phpMyAdmin (Apache)            |
| Containerization        | Docker dan Docker Compose      |
| Container Orchestration | Kubernetes (Kind)              |
| Database Storage        | Docker Volume / Kubernetes PVC |

### Application Runtime Specifications

Spesifikasi berikut diperoleh dari pemeriksaan environment aplikasi pada server GoodDay Mini-Lab.

| Component         | Version    |
| ----------------- | ---------- |
| Laravel Framework | 8.83.27    |
| PHP               | 8.0.28     |
| Composer          | 2.2.34     |
| MySQL             | 8.0        |
| phpMyAdmin        | 5.2-apache |

### Docker Image Specifications

Daftar berikut menunjukkan Docker Image yang tersedia pada host saat pemeriksaan, beserta base operating system dan arsitekturnya.

| Docker Image            | Base Operating System     | OS Version | Architecture |
| ----------------------- | ------------------------- | ---------- | ------------ |
| `goodday-app:latest`    | Alpine Linux              | 3.16.5     | `amd64`      |
| `goodday-app:local`     | Alpine Linux              | 3.24.4     | `amd64`      |
| `goodday-fpm:local`     | Alpine Linux              | 3.16.5     | `amd64`      |
| `goodday-nginx:latest`  | Alpine Linux              | 3.24.4     | `amd64`      |
| `mysql:8.0`             | Oracle Linux Server       | 9.7        | `amd64`      |
| `phpmyadmin:5.2-apache` | Debian GNU/Linux (Trixie) | 13         | `amd64`      |

### Kubernetes and Kind Specifications

| Component              | Version / Specification        |
| ---------------------- | ------------------------------ |
| Kind                   | v0.24.0                        |
| Kubernetes Server      | v1.31.0                        |
| kubectl Client         | v1.38.0                        |
| Kustomize              | v5.8.3                         |
| Node Container Runtime | containerd 1.7.18              |
| Node Operating System  | Debian GNU/Linux 12 (Bookworm) |
| Node Architecture      | `linux/amd64`                  |

**Cluster Nodes:**

| Node                    | Role          | Kubernetes Version | Status |
| ----------------------- | ------------- | ------------------ | ------ |
| `goodday-control-plane` | Control Plane | v1.31.0            | Ready  |
| `goodday-worker`        | Worker        | v1.31.0            | Ready  |

**Workload Snapshot:**

| Workload            | Running Pods |              Containers per Pod | Status saat pemeriksaan |
| ------------------- | -----------: | ------------------------------: | ----------------------- |
| Laravel Application |            2 | 2 (`app` / PHP-FPM dan `nginx`) | Running                 |
| MySQL               |            1 |                               1 | Running                 |
| phpMyAdmin          |            1 |                               1 | Running                 |

Pada saat pemeriksaan, satu Laravel Pod berjalan pada `goodday-control-plane` dan satu Laravel Pod berjalan pada `goodday-worker`. Pod MySQL dan phpMyAdmin berjalan pada `goodday-worker`. Penempatan Pod dapat berubah sesuai keputusan Kubernetes Scheduler.

## Repository Structure

```text
GoodDay/
├── app/                  # Logic aplikasi Laravel
├── bootstrap/            # Bootstrap aplikasi
├── config/               # Konfigurasi Laravel
├── database/             # Database migrations dan seeders
├── k8s/                  # Manifest Kubernetes
├── nginx/                # Konfigurasi Nginx
├── public/               # Public assets dan entry point
├── resources/             # Views dan frontend resources
├── routes/               # Definisi route
├── scripts/              # Script pendukung
├── storage/              # Log, cache, dan file aplikasi
├── Dockerfile            # Build image aplikasi
├── docker-compose.yml    # Konfigurasi Docker Compose
└── init.sql              # Inisialisasi database
```

## Run Project

### Prerequisites

- Linux, atau Windows dengan WSL2 (Ubuntu)
- Git, `curl`, dan `openssl`
- Docker Engine dengan Docker Compose v2
- Untuk Kubernetes: [Kind](https://kind.sigs.k8s.io/docs/user/quick-start/) dan [kubectl](https://kubernetes.io/docs/tasks/tools/)

```bash
git clone https://github.com/23fajar23/GoodDay.git
cd GoodDay
```

### Manual Installation (Laravel) (Without Docker & Kubernetes)

Gunakan langkah ini jika ingin menjalankan aplikasi secara langsung pada environment lokal tanpa Docker atau Kubernetes.

#### 1. Database Setup

1. Pastikan MySQL berjalan, lalu buat database dengan nama `mutasi`.
2. Siapkan user MySQL yang memiliki akses ke database tersebut.

#### 2. Application Setup

1. Jalankan semua perintah dari root repository `GoodDay`.

2. Salin file environment contoh:

   ```bash
   cp .env.example .env
   ```

3. Sesuaikan konfigurasi database pada `.env`:

   ```dotenv
   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=mutasi
   DB_USERNAME=your_database_username
   DB_PASSWORD=your_database_password
   ```

4. Install dependency aplikasi:

   ```bash
   composer install
   ```

5. Generate application key:

   ```bash
   php artisan key:generate
   ```

#### 3. Database Migration

Buat struktur tabel aplikasi, lalu tabel `items` beserta data contohnya:

```bash
php artisan migrate --seed
mysql -u your_database_username -p mutasi < init.sql
```

#### 4. Run Application

Jalankan development server Laravel:

```bash
php artisan serve
```

Secara default, aplikasi dapat diakses melalui:

```text
http://127.0.0.1:8000
```

### Docker Compose

**1. Siapkan environment.** Jalankan sekali saja. Password dibuat acak, jadi
menjalankannya lagi membuat password tidak cocok dengan database yang sudah ada.

```bash
cp .env.example .env
cp .env.mysql.example .env.mysql
DB_PASS=$(openssl rand -hex 16)
sed -i -e "s|^APP_KEY=.*|APP_KEY=base64:$(openssl rand -base64 32)|" \
       -e "s|CHANGE_ME_DB_PASSWORD|$DB_PASS|" .env
sed -i -e "s|CHANGE_ME_ROOT_PASSWORD|$(openssl rand -hex 16)|" \
       -e "s|CHANGE_ME_DB_PASSWORD|$DB_PASS|" .env.mysql
```

Jangan commit `.env` dan `.env.mysql` yang sudah berisi password.

**2. Siapkan volume database.** Aman dijalankan walaupun volume sudah ada.

```bash
docker volume create goodday_mysql_data
```

**3. Jalankan.** Port 80 harus kosong.

```bash
docker compose up -d --build
docker compose ps
```

**4. Tes.** Tunggu sampai `goodday-mysql` berstatus `healthy`.

```bash
curl -i http://localhost/health
curl http://localhost/items
```

Periksa log jika ada service yang belum berjalan:

```bash
docker compose logs -f
```

Hentikan stack (data tetap tersimpan):

```bash
docker compose down
```

### Kubernetes (Kind)

Mode Kubernetes menggunakan manifest pada folder `k8s/`. Buat cluster
sesuai konfigurasi Kind, siapkan Secret dan ConfigMap, lalu deploy
komponen sesuai urutan dependensinya.

**1. Buat cluster.** Port 8080 harus kosong.

```bash
kind create cluster --config k8s/kind-config.yaml
kubectl wait --for=condition=Ready node --all --timeout=120s
```

**2. Build kedua image dan muat ke cluster.** `goodday-fpm` menjalankan Laravel,
sedangkan `goodday-app` berisi Nginx.

```bash
docker build --target app -t goodday-fpm:local .
docker build --target nginx -t goodday-app:local .
kind load docker-image goodday-fpm:local goodday-app:local --name goodday
```

**3. Buat secret.** File `k8s/secret.yaml` diabaikan Git.

```bash
sed -e "s|GANTI_APP_KEY|base64:$(openssl rand -base64 32)|" \
    -e "s|GANTI_DB_PASSWORD|$(openssl rand -hex 16)|" \
    -e "s|GANTI_ROOT_PASSWORD|$(openssl rand -hex 16)|" \
    k8s/secret.example.yaml > k8s/secret.yaml
```

**4. Deploy.** Jangan memakai `kubectl apply -f k8s/`, karena `secret.example.yaml` ikut diterapkan.

```bash
kubectl create configmap mysql-init --from-file=init.sql
kubectl apply -f k8s/secret.yaml -f k8s/configmap.yaml -f k8s/nginx-configmap.yaml
kubectl apply -f k8s/mysql.yaml -f k8s/phpmyadmin.yaml
kubectl rollout status deployment/mysql --timeout=10m
kubectl apply -f k8s/deployment.yaml -f k8s/service.yaml
kubectl rollout status deployment/goodday-app --timeout=10m
```

**5. Tes.**

```bash
kubectl get pods,svc,pvc
curl -i http://localhost:8080/health
curl http://localhost:8080/items
```

**6. Hentikan.**

```bash
docker stop goodday-control-plane goodday-worker     # data tetap tersimpan
docker start goodday-control-plane goodday-worker    # nyalakan lagi
kind delete cluster --name goodday                   # cluster dan data terhapus
```

Contoh perintah pemeriksaan:

```bash
kubectl get nodes -o wide
kubectl get pods -o wide
kubectl get services
kubectl get pvc
```

## Endpoint

| Method | Path      | Hasil                                              |
| ------ | --------- | -------------------------------------------------- |
| `GET`  | `/health` | `200` jika database terhubung, `500` jika tidak    |
| `GET`  | `/items`  | `200` dan daftar item                              |
| `POST` | `/items`  | `201` dan item baru, atau `422` jika `name` kosong |

Contoh menambah data. Untuk Docker Compose, ganti alamatnya menjadi `http://localhost/items`.

```bash
curl -i -X POST http://localhost:8080/items \
  -H "Content-Type: application/json" -H "Accept: application/json" \
  -d '{"name":"contoh","description":"dari curl"}'
```

## Script Health Check

`scripts/healthcheck.sh` mengecek node, Deployment, Pod, dan Service Kubernetes, lalu memanggil `GET /health`. Jalankan setelah aplikasi berjalan di cluster Kind.

```bash
./scripts/healthcheck.sh                             # default: http://localhost:8080
echo $?                                              # 0 = sehat, 1 = ada yang gagal
./scripts/healthcheck.sh http://ALAMAT_SERVER:8080   # alamat lain
```

Tiap pengecekan menampilkan `PASS` atau `FAIL`, lalu hasil akhirnya di baris `RESULT`. Untuk mencoba kondisi gagal:

```bash
kubectl scale deployment/goodday-app --replicas=0
./scripts/healthcheck.sh; echo $?                    # RESULT: FAIL, lalu 1
kubectl scale deployment/goodday-app --replicas=2
```

## Design Decision

- **Konfigurasi dari environment variable.** Password tidak ditulis di kode aplikasi, tetapi dibaca dari `.env` (Compose) atau Kubernetes Secret.
- **Aplikasi menunggu database.** Compose memakai healthcheck MySQL dan `depends_on`, sedangkan Kubernetes memakai startup dan readiness probe.
- **Probe ke `/health`.** Endpoint ini juga mengecek database, jadi trafik hanya dikirim ke pod yang benar-benar siap.
- **Kind untuk cluster lokal.** Kind berjalan di atas Docker, dan konfigurasi cluster-nya tersimpan di repo.
- **PVC untuk MySQL.** Data tetap ada walaupun pod MySQL dihapus.

## Config & Security

- Simpan password database, APP_KEY, token, dan kredensial integrasi
  di environment variable atau Kubernetes Secret.
- Jangan memasukkan file `.env`, Secret aktual, token, maupun
  kredensial Internet Banking ke repository.
- Batasi akses ke phpMyAdmin dan endpoint administrasi.
- Gunakan HTTPS dan pengaturan akses jaringan yang sesuai ketika
  aplikasi dipasang pada server.
- Lindungi proses scraping dan integrasi eksternal dari penyalahgunaan
  serta perubahan halaman/endpoint pihak ketiga.

## Notes Deployment

Docker Compose dan Kubernetes (Kind) pada repository ini merupakan dua
alternatif cara menjalankan aplikasi. Pastikan hanya mode yang dipilih
yang menggunakan port host terkait agar tidak terjadi konflik port.

Konfigurasi pada diagram merupakan gambaran arsitektur deployment. Untuk
detail implementasi, selalu rujuk file `Dockerfile`,
`docker-compose.yml`, folder `nginx/`, dan manifest pada `k8s/` karena
konfigurasi aktual dapat berubah mengikuti environment.

## Troubleshooting

| Gejala                       | Solusi                                                                                                 |
| ---------------------------- | ------------------------------------------------------------------------------------------------------ |
| `port is already allocated`  | Matikan program lain yang memakai port 80 atau 8080                                                    |
| `/health` menghasilkan `500` | Database belum siap. Tunggu, lalu cek `docker compose logs mysql` atau `kubectl logs deployment/mysql` |
| Tabel `items` tidak ada      | `init.sql` hanya dijalankan saat volume database masih kosong                                          |
| Pod `ErrImageNeverPull`      | Ulangi `kind load docker-image goodday-fpm:local goodday-app:local --name goodday`                     |
