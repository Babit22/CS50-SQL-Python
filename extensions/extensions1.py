file = input("enter file name? ").lower().strip()

first, last = file.split(".")

if last == "jpeg" or "png":
    print("image/",last)

else: print ("out")




