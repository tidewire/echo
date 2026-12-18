FROM alpine:latest
LABEL org.opencontainers.image.source="https://github.com/tidewire/echo" \
      org.opencontainers.image.description="SIPp echo test service: answers calls and echoes RTP" \
      org.opencontainers.image.licenses="MIT"

# SIP echo test service: answers calls and echoes RTP back to the sender
RUN apk add --no-cache sipp && sipp -v | head -2
COPY echo.xml /etc/sipp/echo.xml
