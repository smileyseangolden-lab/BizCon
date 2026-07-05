# BizCon.com — static landing page served by nginx
FROM nginx:1.27-alpine

# Drop the default nginx config and replace with ours
RUN rm /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy site files into the web root
COPY index.html /usr/share/nginx/html/index.html
COPY favicon.svg /usr/share/nginx/html/favicon.svg
COPY robots.txt /usr/share/nginx/html/robots.txt
COPY sitemap.xml /usr/share/nginx/html/sitemap.xml
COPY og-share.png /usr/share/nginx/html/og-share.png
COPY assets/ /usr/share/nginx/html/assets/

EXPOSE 80

# nginx default CMD already starts the server in the foreground
