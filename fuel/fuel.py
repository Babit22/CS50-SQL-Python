

while True:

try:
    Fraction = input("Factor: ")
    num, den = Fraction.split('/')
    Percentage = (int(num)/ int(den))*100
    print(f"{Percentage:.2f}%")



Except Value Error:
    pass
Except ZeroDivisionError:
    pass





