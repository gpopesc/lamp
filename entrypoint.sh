#!/bin/sh
# .htaccess implicit doar la instalare noua (fisier lipsa).
# Nu se suprascrie: aplicatia isi aduce propriul .htaccess (reguli de securitate, cache).
if [ ! -f /var/www/html/.htaccess ]; then
cat << 'EOF' > /var/www/html/.htaccess
RewriteEngine On

# Append ".html" extension if the file exists
RewriteCond %{DOCUMENT_ROOT}%{REQUEST_URI}.html -f
RewriteRule !\.\w{2,4}$ %{REQUEST_URI}.html [L]

# Otherwise append ".php" extension if the file exists
RewriteCond %{DOCUMENT_ROOT}%{REQUEST_URI}.php -f
RewriteRule !\.\w{2,4}$ %{REQUEST_URI}.php [L]
EOF
fi

# cron: joburile se iau din /conf/crontab (volum ./conf), daca exista; altfel cron porneste fara joburi
if [ -f /conf/crontab ]; then
    crontab /conf/crontab && echo "crontab incarcat din /conf/crontab"
fi
service cron start

exec apache2-foreground
