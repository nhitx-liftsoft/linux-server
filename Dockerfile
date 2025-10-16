FROM ubuntu:22.04

# Cập nhật và cài đặt các công cụ cơ bản + SSH
RUN apt-get update && apt-get install -y \
    curl wget git vim nano htop net-tools iputils-ping openssh-server sudo && \
    apt-get clean

# Tạo thư mục SSH
RUN mkdir /var/run/sshd

# Thiết lập mật khẩu cho root
RUN echo "root:root" | chpasswd

# Tạo user dev có quyền sudo và mật khẩu dev
RUN useradd -m -s /bin/bash dev && echo "dev:dev" | chpasswd && adduser dev sudo

# Cho phép đăng nhập root và password auth
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config && \
    sed -i 's/UsePAM yes/UsePAM no/' /etc/ssh/sshd_config

# Mở port 22
EXPOSE 22

# Lệnh khởi động
CMD ["/usr/sbin/sshd", "-D"]