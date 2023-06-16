#ask input
answer = input("What is the answer to the greatest question of Life, the Universe and Everything ?").lower().strip()

match answer:
    case "42"| "forty two"| "forty-two":
        print("Yes")
    case _:
        print("No")