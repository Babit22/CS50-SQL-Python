answer = input("What is the answer?").lower().strip()

match answer:
    case "42"| "forty two"| "forty-two":
        print("yes")
    case _:
        print("No")