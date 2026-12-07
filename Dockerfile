FROM python:3.12-slim
LABEL org.bytown.seed=$SEED
ARG SEED=9
LABEL org.bytown.course=NET2008
WORKDIR /app
COPY linkwatch.py ./
COPY data/ ./data/
EXPOSE 8809
CMD ["python", "server.py"]
