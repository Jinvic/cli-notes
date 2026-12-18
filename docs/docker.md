# docker

## 容器启停

```bash
docker compose pull
docker compose up -d
docker compose down
docker compose restart
```

`-d (--detach)`: 后台运行。不加`-d`时，容器在前台运行，日志直接打印到终端，按`Ctrl+C`会停止容器。

## 状态确认

```bash
docker compose ps
docker compose logs -f
```

logs命令常用选项：

- `-f (--follow)`: 跟踪日志，持续实时输出新产生的日志。
- `-t (--timestamps)`：显示时间戳。
- `--tail N`：只显示最后 N 行。
- `--no-log-prefix`：不显示服务名前缀。

## 直接操作

```bash
docker compose exec -it <container_name>
```

- `-i (--interactive)`：保持标准输入（stdin）打开，让容器能接收你的键盘输入。
- `-t (--tty)`：分配伪终端（pseudo-TTY），提供正常的终端体验（如提示符、颜色、行编辑）。
