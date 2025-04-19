def main():
    plate = input("Plate: ")
    if is_valid(plate):
        print("Valid")
    else:
        print("Invalid")


def is_valid(s):
    if not s.isalnum():
        return False
    elif len(s) < 3 or len(s)>7:
        return False
    elif not (s[0].isalpha() and s[1].isalpha()):
        return False
    number_started = False
    for i, char in enumerate(s):
        if char.isdigit():
            if not number_started:
                number_started = True
                if char == "0":
                    return False
            else:
                continue
        elif number_started:
            return False
    return True







#    for char in (s):
 #       if char.isdigit():
  #          if char == '0':
   #             return False






    #else:
     #   return True

#    if not (2<= len(s) <=6):
 #       return False
# if not (s[0].isalpha() and s[1].isalpha()):
 #   return False








#    Num = ["0","1","2","3","4","5","6","7","8","9"]
#   if str(s)[0] not in Num and len(s) <=6 and str(s)[len(s)-1] in Num:
#       return True
#    else: return False


main()
