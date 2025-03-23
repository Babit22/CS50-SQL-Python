greeting = input ("Customer says? ")

if greeting.lower().strip() == "Hello":
    print("$0")

elif greeting.lower().strip()[:1] == "h":
    print ("$20")

else: print ("$100")


