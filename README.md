# GoodDay Mini-Lab

Mini-lab untuk Training Practice Evaluation (Divisi CTO). Repo ini berisi web service Laravel dengan database MySQL yang bisa dijalankan lewat Docker Compose atau Kubernetes lokal (Kind).

## Arsitektur

```mermaid
flowchart LR
    client[Browser atau curl]
    subgraph compose[Docker Compose, port 80]
        app1[app: Laravel dan Apache] --> db1[(mysql: MySQL 8.0)]
    end
    subgraph kind[Kubernetes Kind, port 8080]
        svc[Service NodePort] --> app2[Pod goodday-app] --> db2[(Pod mysql dan PVC)]
    end
    client --> app1
    client --> svc
```

Kedua cara memakai `Dockerfile` dan `init.sql` yang sama. `init.sql` membuat tabel `items` beserta 3 baris contoh saat database pertama kali dibuat.

| Bagian | File |
|---|---|
| Endpoint | `routes/web.php` |
| Tabel dan data contoh | `init.sql` |
| Contoh environment variable | `.env.example`, `.env.db.example`, `.env.mysql.example` |
| Image aplikasi | `Dockerfile`, `.dockerignore` |
| Docker Compose | `docker-compose.yml` |
| Script health check | `scripts/healthcheck.sh` |
| Manifest Kubernetes | `k8s/` |

## Prasyarat

- Linux, atau Windows dengan WSL2 (Ubuntu)
- Git, `curl`, dan `openssl`
- Docker Engine dengan Docker Compose v2
- Untuk Kubernetes: [Kind](https://kind.sigs.k8s.io/docs/user/quick-start/) dan [kubectl](https://kubernetes.io/docs/tasks/tools/)

```bash
git clone https://github.com/23fajar23/GoodDay.git
cd GoodDay
```

## Menjalankan dengan Docker Compose

**1. Siapkan environment.** Jalankan sekali saja. Perintah ini membuat password acak, jadi menjalankannya lagi akan membuat password tidak cocok dengan database yang sudah ada.

```bash
cp .env.example .env
cp .env.db.example .env.db
cp .env.mysql.example .env.mysql
sed -i -e "s|^APP_KEY=.*|APP_KEY=base64:$(openssl rand -base64 32)|" \
       -e "s|^DB_PASSWORD=.*|DB_PASSWORD=$(openssl rand -hex 16)|" .env
sed -i "s/change_me/$(openssl rand -hex 16)/" .env.db .env.mysql
```

**2. Jalankan.** Port 80 dan 8081 harus kosong.

```bash
docker compose up -d --build
docker compose ps
```

Tunggu sampai `goodday-mysql` berstatus `healthy` dan `goodday-app` berstatus `Up`.

**3. Tes.**

```bash
curl -i http://localhost/health
curl http://localhost/items
```

**4. Hentikan.**

```bash
docker compose down        # data tetap tersimpan
docker compose down -v     # data ikut terhapus
```

## Menjalankan dengan Kubernetes (Kind)

**1. Buat secret.** File `k8s/secret.yaml` diabaikan Git.

```bash
sed -e "s|GANTI_APP_KEY|base64:$(openssl rand -base64 32)|" \
    -e "s|GANTI_DB_PASSWORD|$(openssl rand -hex 16)|" \
    -e "s|GANTI_ROOT_PASSWORD|$(openssl rand -hex 16)|" \
    k8s/secret.example.yaml > k8s/secret.yaml
```

**2. Buat cluster.** Port 8080 harus kosong.

```bash
kind create cluster --config k8s/kind-config.yaml
kubectl wait --for=condition=Ready node --all --timeout=120s
```

**3. Build image dan muat ke cluster.**

```bash
docker build -t goodday-app:local .
kind load docker-image goodday-app:local --name goodday
```

**4. Deploy.** Jangan memakai `kubectl apply -f k8s/`, karena `secret.example.yaml` ikut diterapkan.

```bash
kubectl create configmap mysql-init --from-file=init.sql
kubectl apply -f k8s/secret.yaml -f k8s/configmap.yaml -f k8s/mysql.yaml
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
docker stop goodday-control-plane     # data tetap tersimpan
docker start goodday-control-plane    # nyalakan lagi
kind delete cluster --name goodday    # cluster dan data terhapus
```

## Endpoint

| Method | Path | Hasil |
|---|---|---|
| `GET` | `/health` | `200` jika database terhubung, `500` jika tidak |
| `GET` | `/items` | `200` dan daftar item |
| `POST` | `/items` | `201` dan item baru, atau `422` jika `name` kosong |

Contoh menambah data. Untuk Docker Compose, ganti alamatnya menjadi `http://localhost/items`.

```bash
curl -i -X POST http://localhost:8080/items \
  -H "Content-Type: application/json" -H "Accept: application/json" \
  -d '{"name":"contoh","description":"dari curl"}'
```

## Script otomatisasi

`scripts/healthcheck.sh` mengecek status semua container di `docker-compose.yml` dan memanggil `GET /health`. Jalankan setelah stack Docker Compose menyala.

```bash
./scripts/healthcheck.sh                      # default: http://localhost
./scripts/healthcheck.sh http://ALAMAT_SERVER # alamat lain
echo $?                                       # 0 = sehat, 1 = ada yang gagal
```

Tiap pengecekan menampilkan `PASS` atau `FAIL`, lalu hasil akhirnya di baris `RESULT`. Untuk mencoba kondisi gagal:

```bash
docker compose stop app
./scripts/healthcheck.sh; echo $?             # RESULT: FAIL, lalu 1
docker compose start app
```

## Keputusan desain

- **Konfigurasi dari environment variable.** Password tidak ditulis di kode, dan file `.env` serta `k8s/secret.yaml` tidak masuk Git.
- **Aplikasi menunggu database.** Compose memakai healthcheck MySQL dan `depends_on`, sedangkan Kubernetes memakai startup dan readiness probe.
- **Probe ke `/health`.** Endpoint ini juga mengecek database, jadi trafik hanya dikirim ke pod yang benar-benar siap.
- **Kind untuk cluster lokal.** Kind berjalan di atas Docker, dan konfigurasi cluster-nya tersimpan di repo.
- **PVC untuk MySQL.** Data tetap ada walaupun pod MySQL dihapus.

## Pemecahan masalah

| Gejala | Solusi |
|---|---|
| `port is already allocated` | Matikan program lain yang memakai port 80, 8081, atau 8080 |
| `/health` menghasilkan `500` | Database belum siap. Tunggu, lalu cek `docker compose logs mysql` atau `kubectl logs deployment/mysql` |
| Tabel `items` tidak ada | `init.sql` hanya dijalankan saat volume database masih kosong |
| Pod `ErrImageNeverPull` | Ulangi `kind load docker-image goodday-app:local --name goodday` |

Setup ini untuk lab, bukan production. Endpoint `/items` tidak memakai login.
