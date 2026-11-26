ARG NGINX_IMAGE=nginx:stable-alpine
FROM ${NGINX_IMAGE}
LABEL ravi.project="attendance" ravi.role="assets"
COPY dist/ /usr/share/nginx/html/attendance/dist/
COPY LICENSE /usr/share/licenses/orangehrm/LICENSE
