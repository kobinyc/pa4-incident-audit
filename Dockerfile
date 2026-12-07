FROM python:3.12-slim
ARG SEED=9
LABEL org.bytown.seed=$SEED
LABEL org.bytown.course=NET2008
WORKDIR /app
COPY linkwatch.py ./
COPY server.py ./
COPY data/ ./data/
EXPOSE 8809
CMD ["python", "server.py"]
