

while True:

    try:
        Fraction = input("Factor: ")
        num, den = Fraction.split('/')
        Percentage = (int(num)/ int(den))*100
        print(f"{Percentage:.2f}%")

    except ValueError:
        pass
    except ZeroDivisionError:
        pass
    except num < 0 or den < 0:
        pass
    else:
        break




