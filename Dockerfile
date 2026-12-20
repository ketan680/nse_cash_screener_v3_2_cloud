FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt /app/
RUN pip install --no-cache-dir -r requirements.txt
COPY . /app
ENV HOST=0.0.0.0
ENV PORT=8765
ENV MPLBACKEND=Agg
ENV SYNC_LOOKBACK_DAYS=320
ENV AUTO_SYNC_ON_START=1
EXPOSE 8765
CMD ["python", "server.py"]
