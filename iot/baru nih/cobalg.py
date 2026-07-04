# === Monitoring & Prediksi Suhu (HiveMQ + Tkinter) ===
# Fitur:
# - Subscribed ke MQTT (HiveMQ public)
# - Plot data suhu (garis)
# - Prediksi (moving average + linear trend) ditampilkan sebagai titik & garis
# - Log koneksi dan payload untuk debugging

import tkinter as tk
from tkinter import ttk
import numpy as np
import matplotlib
matplotlib.use("TkAgg")  # penting: set backend GUI SEBELUM import pyplot
import matplotlib.pyplot as plt
from matplotlib.backends.backend_tkagg import FigureCanvasTkAgg
import paho.mqtt.client as mqtt

# -------------------------
# Konfigurasi MQTT
# -------------------------
BROKER = "broker.hivemq.com"
PORT   = 1883
TOPIC  = "esp32/dht22/suhu"   # ganti sesuai topik kamu
# Atau pakai wildcard biar kelihatan kalau topik beda tipis:
# TOPIC  = "esp32/dht22/#"

# -------------------------
# Fungsi prediksi
# -------------------------
def moving_average(series, window=3):
    if len(series) == 0:
        return 0.0
    if len(series) < window:
        return float(np.mean(series))
    return float(np.mean(series[-window:]))

def linear_trend(series):
    if len(series) == 0:
        return 0.0
    if len(series) < 2:
        return float(series[-1])
    x = np.arange(len(series), dtype=float)
    y = np.array(series, dtype=float)
    m, b = np.polyfit(x, y, 1)
    return float(m * len(series) + b)

# -------------------------
# Tkinter GUI
# -------------------------
root = tk.Tk()
root.title("Monitoring & Prediksi Suhu (HiveMQ + Tkinter)")

data = []           # history suhu aktual
pred_history = []   # history prediksi (untuk garis prediksi)

frame_top = ttk.Frame(root)
frame_top.pack(fill="x", padx=8, pady=8)

label_status = ttk.Label(frame_top, text="MQTT: (belum tersambung)", font=("Arial", 10))
label_status.pack(anchor="w")

label_suhu = ttk.Label(root, text="Suhu: -- °C", font=("Arial", 14))
label_suhu.pack(pady=4)

label_pred = ttk.Label(root, text="Prediksi: -- °C", font=("Arial", 14))
label_pred.pack(pady=4)

# Matplotlib Figure
fig, ax = plt.subplots(figsize=(7, 3.5))
ax.set_title("Grafik Suhu")
ax.set_xlabel("Waktu (step)")
ax.set_ylabel("Suhu (°C)")

# Garis data aktual
line, = ax.plot([], [], marker="o", linestyle="-", label="Data Suhu")

# Titik prediksi terbaru
pred_point, = ax.plot([], [], "o", label="Prediksi (titik)")

# Garis prediksi (riwayat)
pred_line, = ax.plot([], [], "--", label="Prediksi (garis)")

ax.legend(loc="best")
fig.tight_layout()

canvas = FigureCanvasTkAgg(fig, master=root)
canvas.get_tk_widget().pack(fill="both", expand=True, padx=8, pady=8)
canvas.draw()  # render awal supaya kanvas tidak kosong

# -------------------------
# Update GUI & Grafik
# -------------------------
def update_gui(suhu, prediksi):
    label_suhu.config(text=f"Suhu: {suhu:.2f} °C")
    label_pred.config(text=f"Prediksi: {prediksi:.2f} °C")

    # Update data aktual
    x_data = np.arange(len(data))
    line.set_data(x_data, data)

    # Update titik prediksi terbaru
    idx = len(data) - 1
    if idx >= 0:
        pred_point.set_data([idx], [prediksi])

    # Update garis prediksi (riwayat)
    pred_history.append(prediksi)
    x_pred = np.arange(len(pred_history))
    pred_line.set_data(x_pred, pred_history)

    ax.relim()
    ax.autoscale_view()
    canvas.draw_idle()

# -------------------------
# MQTT Callback
# -------------------------
def on_connect(client, userdata, flags, rc, properties=None):
    label_status.config(text=f"MQTT: connected (rc={rc})")
    print("[on_connect] rc:", rc)
    client.subscribe(TOPIC)
    print("[on_connect] subscribed to:", TOPIC)

def on_message(client, userdata, msg):
    try:
        payload = msg.payload.decode().strip()
        print(f"[on_message] topic={msg.topic} payload={repr(payload)}")
        suhu = float(payload)  # pastikan payload angka murni seperti "27.35"
        data.append(suhu)

        # Prediksi sederhana (kombinasi MA + Linear Trend)
        pred_ma  = moving_average(data, window=3)
        pred_lin = linear_trend(data)
        prediksi = (pred_ma + pred_lin) / 2.0

        # Update GUI dari main thread
        root.after(0, update_gui, suhu, prediksi)

    except Exception as e:
        print("[on_message][ERROR]", e)

def on_disconnect(client, userdata, rc, properties=None):
    label_status.config(text=f"MQTT: disconnected (rc={rc})")
    print("[on_disconnect] rc:", rc)

# -------------------------
# MQTT Setup & Mainloop
# -------------------------
# Catatan:
# - Jika memakai paho-mqtt v2 dan callback error, ganti instansiasi menjadi:
#   client = mqtt.Client(mqtt.CallbackAPIVersion.v5)
client = mqtt.Client()
client.on_connect = on_connect
client.on_message = on_message
client.on_disconnect = on_disconnect

client.connect(BROKER, PORT, 60)
client.loop_start()  # jalankan jaringan MQTT di thread terpisah

root.mainloop()

# (opsional) Saat jendela ditutup, kamu bisa berhentikan loop:
# client.loop_stop(); client.disconnect()
