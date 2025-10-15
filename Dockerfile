# Sử dụng Ubuntu làm base image
FROM ubuntu:22.04

# Cập nhật và cài đặt các công cụ Linux cơ bản
RUN apt-get update && apt-get install -y \
    curl wget git vim nano htop net-tools iputils-ping openssh-server && \
    apt-get clean

# Tạo thư mục cần thiết cho SSH
RUN mkdir /var/run/sshd

# Thiết lập user root có thể đăng nhập SSH (mặc định Railway không khuyến khích)
RUN echo 'root:root' | chpasswd

# Cho phép SSH login
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# Mở port SSH
EXPOSE 22

# Lệnh mặc định khi container chạy
CMD ["/usr/sbin/sshd", "-D"]