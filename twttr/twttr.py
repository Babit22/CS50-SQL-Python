text = input("enter text? ")

for i in text:
    if i.lower() not in ["a","o"]:
        print (i, end="")

print()
