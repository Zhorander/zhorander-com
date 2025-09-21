FROM docker.io/nginx:stable-alpine as prod

COPY nginx /etc/nginx/conf.d

COPY dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
