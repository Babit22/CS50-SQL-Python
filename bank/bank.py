greeting = input("Greeting: ").lower().strip()
all_words = greeting.split()
first_word = all_words[0]
first_alphabet = first_word[0]

if first_word == "hello" or first_word == "hello,":
    print("$0")
elif first_alphabet == "h":
    print("$20")
else:
    print("$100")