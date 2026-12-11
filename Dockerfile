# 베이스 이미지
FROM quay.io/centos/centos:10

# 웹 패키지 설치
RUN dnf -q -y install httpd && dnf clean all

# 웹 서비스 설정
COPY . /var/www/html

# 웹 서비스 기동
CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]

# 웹 서비스 포트 지정
EXPOSE 80
