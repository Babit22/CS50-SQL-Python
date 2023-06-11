expression= input("Expression: ")
x, y, z = expression.split()

if y == "+":
    answer= int(x)+int(z)

elif y == "-":
    answer= (int(x)-int(z))

elif y == "*":
    answer= (int(x)*int(z))


elif y == "/":
    answer= (int(x)/int(z))

print(f"{answer:.1f}")