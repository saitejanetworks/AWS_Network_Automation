
from prometheus_client import start_http_server, Gauge
import psutil
import time

CPU_USAGE = Gauge('cpu_usage_percent', 'CPU Usage Percentage')
MEM_USAGE = Gauge('memory_usage_percent', 'Memory Usage Percentage')
NET_SENT = Gauge('network_sent_bytes', 'Network Sent Bytes')
NET_RECV = Gauge('network_received_bytes', 'Network Received Bytes')

def collect_metrics():
    CPU_USAGE.set(psutil.cpu_percent())
    MEM_USAGE.set(psutil.virtual_memory().percent)
    net_io = psutil.net_io_counters()
    NET_SENT.set(net_io.bytes_sent)
    NET_RECV.set(net_io.bytes_recv)

if __name__ == "__main__":
    print("Starting Prometheus exporter on port 8000...")
    start_http_server(8000)
    while True:
        collect_metrics()
        time.sleep(5)
