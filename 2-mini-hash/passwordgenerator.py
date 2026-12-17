import secrets
import string
import hashlib

passwordcount = 10 #antal lösenord
passwordlength = 11 #längd för lösenord
filename = "my_passwords.txt"

def generatepassword(passwordcount: int = passwordcount):
    return "".join(secrets.choice(string.digits) for y in range(passwordlength))

def md5_hash(a):
    return hashlib.md5(a.encode()).hexdigest()

with open(filename, "w", encoding="utf-8") as file: #skapar eller öppnar my_passwords.txt
    for x in range(passwordcount):
        password = generatepassword()
        file.write(md5_hash(password) + "\n")

    

