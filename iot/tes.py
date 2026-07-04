import tkinter as tk
import random
import paho.mqtt.client as mqtt

broker = "broker.hivemq.com"
topic = "IoT-IF-Undip"

# --- MQTT ---
client = mqtt.Client()
client.connect(broker, 1883, 60)
client.loop_start()

# --- Function generate soal ---
def generate_question():
    global correct_answer, wrong_answer

    a = random.randint(1, 10)
    b = random.randint(1, 10)
    operator = random.choice(["+", "-", "x", "/"])

    # Hitung hasil benar
    if operator == "+":
        correct_answer = a + b
    elif operator == "-":
        correct_answer = a - b
    elif operator == "x":
        correct_answer = a * b
    elif operator == "/":   
        # untuk menghindari pembagian desimal panjang
        a = a * b  # biar habis dibagi
        correct_answer = a // b  

    # Buat jawaban salah (harus beda dengan jawaban benar)
    wrong_answer = correct_answer
    while wrong_answer == correct_answer:
        wrong_answer = correct_answer + random.choice([-3, -2, -1, 1, 2, 3])

    # Update tampilan soal
    question_label.config(text=f"{a} {operator} {b} = ?")
    # acak posisi benar/salah agar lebih menantang
    if random.choice([True, False]):
        on_btn.config(text=str(correct_answer), command=send_on)
        off_btn.config(text=str(wrong_answer), command=send_off)
    else:
        on_btn.config(text=str(wrong_answer), command=send_off)
        off_btn.config(text=str(correct_answer), command=send_on)

def send_on():
    client.publish(topic, "1")
    status_label.config(text=f"Status: TRUE (Jawaban: {correct_answer})")
    generate_question()  # next question

def send_off():
    client.publish(topic, "0")
    status_label.config(text="Status: FALSE (Jawaban salah)")
    generate_question()

def send_end():
    client.publish(topic, "x")
    status_label.config(text="Status: END")

# --- GUI ---
root = tk.Tk()
root.title("Question Box")

frame = tk.Frame(root, padx=20, pady=20)
frame.pack()

question_label = tk.Label(frame, text="", font=("Arial", 14))
question_label.grid(row=0, column=0, columnspan=2, pady=(0, 15))

on_btn = tk.Button(frame, text="", bg="red", fg="white")
on_btn.grid(row=1, column=0, padx=10, pady=5)

off_btn = tk.Button(frame, text="", bg="red", fg="white")
off_btn.grid(row=1, column=1, padx=10, pady=5)

end_btn = tk.Button(frame, text="End", command=send_end, bg="gray", fg="white", width=22)
end_btn.grid(row=2, column=0, columnspan=2, pady=(15, 5))

status_label = tk.Label(frame, text="Status: -")
status_label.grid(row=3, column=0, columnspan=2, pady=(15,0))

# generate soal pertama
generate_question()

root.mainloop()