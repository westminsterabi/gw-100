import csv 
import json

events_file = "/Users/abihunter/Downloads/godot game - events.csv"

with open(events_file, mode='r', newline='') as csvfile: 
    data = list(csv.DictReader(csvfile))

with open("events.json", mode='w', encoding="utf-8") as jsonfile:
    json.dump(data, jsonfile, indent=4)
