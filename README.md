#外壳检查

> Linux 巡检脚本：8 项指标 + 阈值告警 + crontab 定时执行

##shell检查
磁盘 / 内存 / 负载 / CPU / TCP 连接数 / nginx 进程 / 80 端口 / 时间同步

## 用法
chmod +x check.sh & ./check.sh

## 定时执行
crontab -e
*/5 * * * * /home/xxx/code/sh/check.sh >> ~/ops.log 2>&1

## 输出格式
[OK]/[WARN] 统一格式，WARN 即告警，日志留痕供排查

## 真实输出
[确定]磁盘:1%
[OK]内存:53%
[OK]负载:0.16
[OK]CPU:17%
[OK]tcp_conn:10
[OK]nginx_process:7
[OK]port_80:向上
[OK]time_sync:已同步

