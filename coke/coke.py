i = 50
while i <= 50 and i > 0:
    coin = int(input("Enter coin?="))
    if coin in [5, 10, 25]:
        i = i - coin
        if i < 0:
            print("Change owed by machine =", abs(i))
        elif i > 0:
            print ("Balance due =", abs(i))
