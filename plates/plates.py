def main():
    plate = input("Plate: ")
    if is_valid(plate):
        print("Valid")
    else:
        print("Invalid")


def is_valid(s):
    Num = [0,1,2,3,4,5]
    if int(str(s)[0:2]) in Num:
        return True
    else: return False


main()
