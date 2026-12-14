services:
  data-brokers:
    image: python:3.13-slim
    container_name: data-brokers

    working_dir: /app
    user: "65534:65534"

    command:
      - python
      - /app/fuck_data_brokers.py

    stdin_open: true
    tty: true

    network_mode: none
    read_only: true
    privileged: false

    cap_drop:
      - ALL

    security_opt:
      - no-new-privileges:true

    environment:
      FDB_HOME: /data
      HOME: /data
      PYTHONDONTWRITEBYTECODE: "1"

    volumes:
      - ./:/app:ro

    tmpfs:
      - /tmp:rw,noexec,nosuid,nodev,size=64m
      - /data:rw,noexec,nosuid,nodev,size=64m,mode=1777

    mem_limit: 256m
    cpus: 0.5
    pids_limit: 64

    restart: "no"
