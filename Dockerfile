FROM python:3.14-alpine

WORKDIR /app

COPY requirements.txt .

# ffmpeg 제거: Lavalink가 오디오 디코딩/인코딩을 담당하므로 봇 컨테이너에 불필요
RUN apk add --no-cache libsodium \
    && apk add --no-cache --virtual .build-deps gcc musl-dev libffi-dev libsodium-dev \
    && pip install --no-cache-dir -r requirements.txt \
    && apk del .build-deps

COPY . .

# 코드(/app)는 root 소유라 봇이 못 고친다. 봇은 상대 경로로 db/, 로그, .cache를 쓰므로 작업 폴더를 /data로 둔다
RUN adduser -D -u 10001 app && mkdir /data && chown app:app /data
USER app
WORKDIR /data

CMD ["python3", "/app/main.py"]
