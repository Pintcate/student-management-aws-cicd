FROM public.ecr.aws/nginx/nginx:latest
COPY app /usr/share/nginx/html/
EXPOSE 80
