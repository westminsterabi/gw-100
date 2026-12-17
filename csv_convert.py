import csv 
import json

with open("godot game - events.csv", mode='r', newline='') as csvfile: 
    data = list(csv.DictReader(csvfile))

with open("events.json", mode='w', encoding="utf-8") as jsonfile:
    json.dump(data, jsonfile, indent=4)
