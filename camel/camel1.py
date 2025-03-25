camel_case = input("name? ")

for c in camel_case:
    if (c.isupper()):
        print("_",c.lower(),end="", sep="")
    else:
        print(c, end = "")

print ()
