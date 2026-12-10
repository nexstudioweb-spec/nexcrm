# NexMoney: Firefly III 6.5.9 with Nex Studio branding.
# The base image is pinned to the same version as this code (config/firefly.php),
# so its vendor/ libraries match. Our changed code is copied on top of it.
FROM fireflyiii/core:version-6.5.9

COPY --chown=www-data:www-data app/ /var/www/html/app/
COPY --chown=www-data:www-data config/ /var/www/html/config/
COPY --chown=www-data:www-data resources/ /var/www/html/resources/
COPY --chown=www-data:www-data routes/ /var/www/html/routes/
COPY --chown=www-data:www-data public/ /var/www/html/public/
