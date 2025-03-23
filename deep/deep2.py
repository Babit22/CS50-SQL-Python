x = input("what's the great answer? ")

if x.strip() == "42" or "forty two" or "forty-two":
    print("yes")

elif x.strip().lower()== "forty two":
    print("yes")

elif x.strip().lower()== "forty-two":
    print("yes")

else:
    print ("what?")

