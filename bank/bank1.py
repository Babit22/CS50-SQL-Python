greeting = input ("Customer says? ").lower().strip()

if greeting == "Hello":
    print("$0")

elif greeting[:1] == "h":
    print ("$20")

else: print ("$100")


