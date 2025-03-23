def main ():
    meal_time = input()
    x = int(convert(meal_time))
    if 7<=x and 8>=x:
        "breakfast"

def convert(time):
    first, last = time.split(":")
    return float(int(first) + round(float(last/60,),2))

main()
