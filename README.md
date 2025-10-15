# Linux Server (Ubuntu 22.04)

Đây là môi trường Linux cơ bản chạy trong container Ubuntu, có thể deploy lên Railway, Render, Fly.io, hoặc Docker local.

## 🧰 Gồm các tool:
- curl, wget, git, vim, nano
- net-tools, iputils-ping
- openssh-server (port 22)

## 🚀 Deploy lên Railway:
1. Đăng nhập [https://railway.app](https://railway.app)
2. Chọn **New Project → Deploy from GitHub Repo**
3. Chọn repo này
4. Railway sẽ build Dockerfile và khởi động container Linux
5. Mở **Deployments → Shell** để truy cập terminal Linux

## 🔑 SSH (tùy chọn)
- SSH user: `root`
- Password: `root`
- Port: 22