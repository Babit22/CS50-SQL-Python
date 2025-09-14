

while True:

    try:
        Fraction = input("Factor: ")
        num, den = Fraction.split('/')
        Percentage = round((int(num)/ int(den))*100, 0)
        if int(num) < 0 or int(den) < 0:
            continue
        elif Percentage == 100 or Percentage ==99:
            print ("F")
        elif Percentage == 0 or Percentage == 1:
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




