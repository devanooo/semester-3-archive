import tkinter as tk
import requests

# ThingSpeak
WRITE_API_KEY = "Q9QCTFG7E5QZ2W07"  # Write API Key channel kamu
THINGSPEAK_URL = "https://api.thingspeak.com/update"

def send_servo_command(value):
    params = {
        "api_key": WRITE_API_KEY,
        "field5": value  # kita pakai field5 sebagai kontrol servo
    }
    try:
        r = requests.get(THINGSPEAK_URL, params=params, timeout=5)
        if r.status_code == 200 and r.text.strip() != "0":
            status_var.set(f"Berhasil kirim command {value} (entry {r.text.strip()})")
        else:
            status_var.set(f"Gagal / rate limit (respon: {r.text.strip()})")
    except Exception as e:
        status_var.set(f"Error: {e}")

def servo_on():
    send_servo_command(1)   # 1 = ON

def servo_off():
    send_servo_command(0)   # 0 = OFF

# === GUI Tkinter ===
root = tk.Tk()
root.title("Kontrol Servo via ThingSpeak")

frame = tk.Frame(root, padx=20, pady=20)
frame.pack()

label = tk.Label(frame, text="Kontrol Servo (Node 1)", font=("Segoe UI", 12, "bold"))
label.pack(pady=(0, 10))

btn_on = tk.Button(frame, text="Servo ON", width=20, command=servo_on)
btn_on.pack(pady=5)

btn_off = tk.Button(frame, text="Servo OFF", width=20, command=servo_off)
btn_off.pack(pady=5)

status_var = tk.StringVar(value="Status: menunggu aksi...")
status_label = tk.Label(frame, textvariable=status_var, wraplength=260, justify="left")
status_label.pack(pady=(10, 0))

root.mainloop()
