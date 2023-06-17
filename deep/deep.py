answer = input("What is the answer to the greatest question of Life, the Universe and Everything ?")

#"What is the answer to the greatest question of Life, the Universe and Everything ?")

if answer.strip() == "42":
    print("yes")
elif answer.lower().strip() == "forty two":
    print("yes")
elif answer.lower().strip() == "forty-two":
    print("yes")
else:
    print("No")