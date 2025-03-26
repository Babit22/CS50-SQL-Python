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
#   if str(s)[0] in Num and str(s)[1] in Num and str(s)[2] in Num:
#        return True
    else: return False


main()
