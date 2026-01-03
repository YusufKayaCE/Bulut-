# Ubuntu imajını baz alıyoruz (Hocanın isteği)
FROM ubuntu:latest

# Paketleri güncelle ve Nginx kur (Web sunucusu için)
RUN apt-get update && apt-get install -y nginx

# Kendi html dosyamızı nginx'in varsayılan klasörüne kopyala
COPY index.html /var/www/html/index.nginx-debian.html

# Portu dışarı aç
EXPOSE 80

# Nginx'i başlat (Daemon off modunda ki container kapanmasın)
CMD ["nginx", "-g", "daemon off;"]