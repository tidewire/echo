# echo

[![ci](https://github.com/tidewire/echo/actions/workflows/ci.yml/badge.svg)](https://github.com/tidewire/echo/actions/workflows/ci.yml)

SIP echo test service of the [tidewire SIP server](https://github.com/tidewire/sip-server), reached by dialling `*43`. [SIPp](https://github.com/SIPp/sipp) answers the call with the scenario `echo.xml` and echoes RTP back to the sender.

Image: `ghcr.io/tidewire/echo` with tags `latest` and `sha-<commit>`.

## Usage
In the stack SIP listens on `127.0.0.1:5090` (only kamailio talks to it), RTP is echoed on `PUBLIC_IP`:48000:

```
sipp -sf /etc/sipp/echo.xml -i 127.0.0.1 -p 5090 -mi $PUBLIC_IP -mp 48000 -rtp_echo -nostdin
```

## Build
`docker build -t ghcr.io/tidewire/echo .`
