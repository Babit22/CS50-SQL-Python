

while True:

    try:
        Fraction = input("Factor: ")
        num, den = Fraction.split('/')
        Percentage = round((int(num)/ int(den))*100, 0)
        if int(num) < 0 or int(den) < 0:
            continue
        elif Percentage == 100:
            print ("F")
        elif Percentage == 0:
            print ("E")
        elif Percentage > 100:
            continue
        else:
            print(f"{Percentage:.0f}%")

    except ValueError:
        pass
    except ZeroDivisionError:
        pass

    else:
        break




