def main():
    meal_time = input("whats time?").strip()
    x = float(convert(meal_time))
    if 7 <= x <= 8:
        print ("breakfast time")
    elif 12 <= x <= 13:
        print("lunch time")
    elif 18 <= x <= 19:
        print("dinner time")

def convert(time):
    hour, minutes = time.split(":")
    return (round(int(hour)+float(int(minutes)/60),2))

if __name__ == "__main__":
    main()
