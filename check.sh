#!/bin/bash

threshold=80
LOAD_THRESHOLD=4 

report() {
    echo "[$1] $2: $3"
}

check_disk() {
    # df 磁盘信息；--output=pcent 只输出磁盘使用率那一列
    usage=$(df --output=pcent / | tail -1 | tr -d ' %')
    if [ "$usage" -gt "$threshold" ] ; then
        report "WARN" "disk" "$usage%"
    else
        report "OK" "disk" "$usage%"
    fi
}

check_mem() {
    # 查看内存、交换分区使用情况
    usage=$(free | awk '/^Mem:/ {printf "%d", $3/$2*100}')
    if [ "$usage" -gt "$threshold" ] ; then
        report "WARN" "mem" "$usage%"
    else
        report "OK" "mem" "$usage%"
    fi
}

check_load() {
    # 查看开机时长、1/5/15 分钟系统平均负载
    load=$(uptime | awk '{sub(/^.*load average: /,""); sub(/,.*/,""); print}' | xargs)
        if (( $(echo "$load > $LOAD_THRESHOLD" | bc  -l) )) ; then
        report "WARN" "load" "$load"
    else
        report "OK" "load" "$load"
    fi

}

check_cpu() {
# top 非交互模式（-b），只输出一次（-n1），获取瞬时资源占用
    cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2+$4)}')
        if (( $(echo "$cpu > $threshold" | bc  -l) )) ; then
        report "WARN" "cpu" "$cpu%"
    else
        report "OK" "cpu" "$cpu%"
    fi
}

check_tcp() {
# ss 查看套接字；-t TCP；只展示状态为 established 已建立连接
    count=$(ss -t state established | tail -n +2 | wc -l)
    report "OK" "tcp_conn" "$count"  #自己看连接数就行
}

check_nginx() {
    # 统计 nginx 进程数，丢弃标准错误，不额外 echo
    count=$(pgrep -c nginx 2>/dev/null)
    if [ "$count" -eq 0 ]; then
        report "WARN" "nginx_process" "not running"
    else
        report "OK" "nginx_process" "$count"
    fi
}


check_port() {
    ss -tln | grep -q ':80 ' && status=UP || status=DOWN  #布尔判断
    if [ "$status" = "DOWN" ]; then
        report "WARN" "port_80" "DOWN"
    else
        report "OK" "port_80" "UP"
    fi
}

check_time() {
    sync=$(timedatectl | grep -c "synchronized: yes")
    if [ "$sync" -eq 0 ]; then
        report "WARN" "time_sync" "not synced"
    else
        report "OK" "time_sync" "synced"
    fi
}


check_disk

check_mem

check_load

check_cpu

check_tcp

check_nginx

check_port

check_time

