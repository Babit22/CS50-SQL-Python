def main():
    plate = input("Plate: ")
    if is_valid(plate):
        print("Valid")
    else:
        print("Invalid")


def is_valid(s):
    Num = list(range(0,999))
    if int(str(s)[0:2]) in Num:
        return True
    else: return False


main()
