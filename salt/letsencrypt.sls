# Certificate issuance and renewal. The 'nginx' macro in lib.sls does the
# initial issuance; this keeps it renewed.

certbot:
  pkg.installed

/var/www/html/.well-known/acme-challenge:
  file.directory:
    - user: www-data
    - group: www-data
    - makedirs: True

# Renewal reuses the webroot method the certificate was issued with. nginx only
# reads certificates at start or reload, so reload it after each renewal.
/etc/letsencrypt/renewal-hooks/deploy/reload-nginx:
  file.managed:
    - mode: 755
    - makedirs: True
    - contents: |
        #!/bin/sh
        systemctl reload nginx
    - require:
      - pkg: certbot

cron-letsencrypt-renew:
  cron.present:
    - identifier: letsencrypt-renew
    - name: certbot renew --no-self-upgrade >/dev/null 2>&1
    - user: root
    - minute: random
    - hour: 7
    - require:
      - pkg: certbot
