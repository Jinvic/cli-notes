# systemd

docker用习惯了，想用类似方法管理二进制服务。systemd是一个可选项，但和系统耦合过深，似乎并不是一个好的选择。

## 配置文件

配置文件都放在`/etc/systemd/system`目录下，命名为<服务名>.service。更新后需要用`systemctl daemon-reload`命令重载。

一个示例的配置文件如下，主要修改`Description`,`ExecStart`,`WorkingDirectory`字段。

```conf
[Unit]
Description=Ech0-to-Next
After=network.target

[Service]
Type=simple
ExecStart=/home/ubuntu/docker/Ech0/e2en/e2en-linux-amd64
Restart=no
User=ubuntu
Group=ubuntu
WorkingDirectory=/home/ubuntu/docker/Ech0/e2en
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
```

## justfile

一个示例的justfile如下，包括启停，日志查看，状态查看，配置查看等命令。

```just
set default-list := true

srv := 'ech0'
cfg := '/etc/systemd/system/'+srv+'.service'

up:
    sudo systemctl start {{srv}}

down:
    sudo systemctl stop {{srv}}

restart:
    sudo systemctl restart {{srv}}

status:
    sudo systemctl status {{srv}} --no-pager

log n="10":
    sudo journalctl -u {{srv}} -n {{n}} --no-pager

logf:
    sudo journalctl -u {{srv}} -f

reload:
    sudo systemctl daemon-reload

config:
    micro {{cfg}}

# e.g. just cat "| grep 'ExecStart'"
cat args="":
    cat {{cfg}} {{args}}
```