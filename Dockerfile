FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r /app/requirements.txt
COPY runtime/workplace /app/workplace
COPY runtime/web /app/web
COPY data /app/project/data
COPY project.json /app/project/project.json
ENV APP_KIND=meter APP_ROOT=/app/project
EXPOSE 8000
CMD ["uvicorn","workplace.api:app","--host","0.0.0.0","--port","8000"]
