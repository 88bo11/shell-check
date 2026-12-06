# opscheck

> Go 运维巡检工具：并发 TCP 端口探测（磁盘巡检模块开发中）

## 项目背景
途牛运维开发实习求职项目。目标：为 Linux 服务器提供轻量巡检能力，
输出可被监控系统采集的结构化结果。

## 功能
- 并发探测指定主机的多个 TCP 端口，输出 UP / DOWN
- 单端口探测超时 1s，goroutine 并发，总耗时 ≈ 1s（串行则 N 秒）

## 环境
- WSL2 Ubuntu 26.04 / Go 1.26
- GOPROXY: goproxy.cn

## 用法
go build -o opscheck .
./opscheck -host 127.0.0.1 -ports 8080,9999,80

## 真实输出
（把你 Day1 验收时的 8 行输出粘进来，UP/DOWN 对照那组）

## 实现要点
- goroutine + sync.WaitGroup + 带缓冲 channel 收集结果
- net.DialTimeout("tcp", addr, 1s)，defer Close 防 fd 泄漏
- 结果按完成顺序返回（并发生效的证据）

