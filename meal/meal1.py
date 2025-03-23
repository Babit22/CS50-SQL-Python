def main ():
    meal_time = input()
    x = int(convert(meal_time))
    if 7<=x and 8>=x:
        print("breakfast")

def convert(time):
    first , last = time.split(":")
    return (round(int(first) + float(int(last)/60,),2))


if __name__ == "__main__":
    main()
