expression = input("expression?" )

first, middle, last = expression.split()

if middle == "+":
    print(round(float(float(first) + float(last)),1))


