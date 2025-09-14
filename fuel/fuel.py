

While true:
Try:
    Fraction = input("Factor: ")
    num, den = Fraction.split('/')
    Percentage = (int(num)/ int(den))*100


Except Value Error:
    pass
Except ZeroDivisionError:
    pass


print(f"{Percentage:.2f}%")


