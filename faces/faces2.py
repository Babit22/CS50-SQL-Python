def main():
    say = input()
    print (smile(say))


def smile(x):
    x = x.replace(":)", "🙂").replace(":(", "🙁")
    return x


main()

