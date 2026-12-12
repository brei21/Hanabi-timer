FROM python:3.13-slim

WORKDIR /app
COPY index.html ./index.html
ENV PYTHONDONTWRITEBYTECODE=1
EXPOSE 8080
CMD ["sh", "-c", "python3 -m http.server \"${PORT:-8080}\" --bind 0.0.0.0 --directory /app"]
