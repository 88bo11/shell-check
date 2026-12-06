# shell-check

> Linux 巡检脚本：8 项指标 + 阈值告警 + crontab 定时执行

## 检查项
磁盘 / 内存 / 负载 / CPU / TCP 连接数 / nginx 进程 / 80 端口 / 时间同步

## 用法
chmod +x check.sh && ./check.sh

## 定时执行
crontab -e
*/5 * * * * /home/xxx/code/sh/check.sh >> ~/ops.log 2>&1

## 输出格式
[OK]/[WARN] 统一格式，WARN 即告警，日志留痕供排查

## 真实输出
[OK] disk: 1%
[OK] mem: 53%
[OK] load: 0.16
[OK] cpu: 17%
[OK] tcp_conn: 10
[OK] nginx_process: 7
[OK] port_80: UP
[OK] time_sync: synced

