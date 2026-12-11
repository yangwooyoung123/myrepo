# base image
FROM quay.io/centos/centos:9

# install web package
RUN yum -q -y install httpd && yum clean all

# Webservice
COPY . /var/www/html

CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]

EXPOSE 80
