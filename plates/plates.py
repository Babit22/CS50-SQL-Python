def main():
    plate = input("Plate: ")
    if is_valid(plate):
        print("Valid")
    else:
        print("Invalid")


def is_valid(s):
    if int(str(s)[0:2]) in list(range(0,9)):
        return True
    else: False


main()
