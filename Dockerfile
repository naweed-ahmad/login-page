# استفاده از نسخه PHP همراه Apache
FROM php:8.2-apache

# کپی کردن همه فایل‌ها به پوشه وب سرور داخل کانتینر
COPY . /var/www/html/

# تنظیم دسترسی مناسب برای فایل‌ها
RUN chown -R www-data:www-data /var/www/html

# باز کردن پورت 80
EXPOSE 80

# اجرای Apache در حالت foreground
CMD ["apache2-foreground"]
