def main():
    plate = input("Plate: ")
    if is_valid(plate):
        print("Valid")
    else:
        print("Invalid")


def is_valid(s):
    Num = list(range(0,9))
    if int(str(s)[0:2]) in Num:
        return True
    if len(s) in list(range(2,6)):
        return True
    else: False


main()
