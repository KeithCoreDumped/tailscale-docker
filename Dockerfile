FROM tailscale/tailscale:latest

RUN apk add --no-cache \
    --repositories-file /dev/null \
    --repository=https://mirrors.ustc.edu.cn/alpine/v3.22/main \
    --repository=https://mirrors.ustc.edu.cn/alpine/v3.22/community \
    socat

COPY entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
