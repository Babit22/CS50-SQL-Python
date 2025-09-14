from cs50 import SQL

db = SQL("sqlite:///dont-panic.db")

password = input("Enter a password: ")
db.execute(
    """
    Update "Users"
    Set "password" = ?
    WHERE "username" = 'admin'
    """,
    password
    )
