FROM public.ecr.aws/docker/library/python:3.11-alpine
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .
RUN adduser -D appuser
USER appuser
EXPOSE 5000
CMD ["python", "app.py"]