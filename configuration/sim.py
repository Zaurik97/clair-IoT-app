# SIMSMS1.py
import serial
import time, sys
import datetime


SERIAL_PORT = "/dev/serial0"

ser = serial.Serial(SERIAL_PORT, baudrate = 9600, timeout = 5)
ser.write(str.encode("AT+CMGF=1\r")) # set to text mode
time.sleep(3)
ser.write(str.encode('AT+CMGDA="DEL ALL"\r')) # delete all SMS
time.sleep(3)
reply = ser.read(ser.inWaiting()) # Clean buf
print ("Listening for incomming SMS...")
while True:
    reply = ser.read(ser.inWaiting())
    if reply != "":
        ser.write(str.encode("AT+CMGR=1\r")) 
        time.sleep(3)
        reply = ser.read(ser.inWaiting())
        print ("SMS received. Content:")
        print (reply.decode())
        getStatus = "getStatus".encode()
        if getStatus in reply:
            t = str(datetime.datetime.now())
            ser.write(str.encode('AT+CMGS="+393492745282"\r'))
            time.sleep(3)
            msg = "Sending status at " + t + ":--"
            print ("Sending SMS with status info:") + msg
            ser.write(msg + chr(26))
        time.sleep(3)
        ser.write(str.encode('AT+CMGDA="DEL ALL"\r')) # delete all
        time.sleep(3)
        ser.read(ser.inWaiting()) # Clear buf
    time.sleep(5)  