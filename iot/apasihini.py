
import paho.mqtt.client as mqtt


BROKER = "10.137.152.235" # ganti ke IP broker
PORT = 1883
TOPIC = "sensor/suhu"


# callback v1 (kompatibel paho-mqtt 1.6.1)
def on_connect(client, userdata, flags, rc):        
    if rc == 0:
        print("[SUB] Terhubung ke broker")
        client.subscribe(TOPIC)
        print(f"[SUB] Subscribe ke: {TOPIC}")
    else:
        print(f"[SUB] Gagal connect, rc={rc}")


def on_message(client, userdata, msg):
    print(f"[SUB] Topik={msg.topic} | Payload={msg.payload.decode('utf-8', errors='ignore')}")


client = mqtt.Client(client_id="sub-monitor-1")
client.on_connect = on_connect
client.on_message = on_message


client.connect(BROKER, PORT, keepalive=60)
client.loop_forever()