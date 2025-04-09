def main():
    plate = input("Plate: ")
    if is_valid(plate):
        print("Valid")
    else:
        print("Invalid")


def is_valid(s):
    Num = ["0","1","2","3","4","5","6","7","8","9"]
    if str(s)[0] not in Num and len(s) <=6:
       return True
    else: return False


main()
