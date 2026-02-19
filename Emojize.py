import emoji

def main():
    text = input("Input: ")
    print("output: ", emoji.emojize(text, language ="alias"))

if __name__ == "__main__":
    main()
