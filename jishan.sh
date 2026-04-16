#!/bin/bash

attempts=3

while [ $attempts -gt 0 ]
do
        echo "Enter Username"
        read username

        echo "Enter Password"
        read password
        echo " "

        if grep -q "^$username:$password$" user.txt
        then
                echo "Login Succesfully"
                exit 0
        else
                attempts=$((attempts-1))
                echo "Wrong Credentals"
                echo "Attempts left : $attempts"
        fi
done

echo "Account Locked (Too Many Attempts) "

