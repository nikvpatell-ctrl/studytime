#!/bin/bash

while true
do
    echo "===== StudyTime ====="
    echo "1. Add a class"
    echo "2. View study schedule"
    echo "3. View total study time"
    echo "4. Change study time"
    echo "5. Exit"

    read -p "Enter your choice: " choice

    case "$choice" in
        1)
            read -p "Enter class name: " class
            read -p "Enter study time in minutes: " minutes

            if [[ -z "$class" || "$class" == *,* ]]; then
                echo "Invalid class name."
            elif [[ ! "$minutes" =~ ^[0-9]+$ ]]; then
                echo "Invalid study time."
            elif awk -F, -v name="$class" '$1 == name {found=1} END {exit !found}' studydata.csv; then
                echo "Class already exists."
            else
                echo "$class,$minutes" >> studydata.csv
                echo "Class saved successfully!"
            fi
            ;;
        2)
            echo "===== Study Schedule ====="

            if [[ ! -s studydata.csv ]]; then
                echo "No classes saved."
            else
                awk -F, '{print $1 ": " $2 " minutes"}' studydata.csv
            fi
            ;;
        3)
            awk -F, '{total += $2} END {print "Total study time:", total+0, "minutes"}' studydata.csv
            ;;
        4)
            read -p "Enter class name: " class
            read -p "Enter new study time: " minutes

            if [[ ! "$minutes" =~ ^[0-9]+$ ]]; then
                echo "Invalid study time."
            elif awk -F, -v name="$class" '$1 == name {found=1} END {exit !found}' studydata.csv; then
                awk -F, -v OFS=, -v name="$class" -v time="$minutes" '$1 == name {$2 = time} {print}' studydata.csv > temp.csv

                mv temp.csv studydata.csv
                echo "Study time updated!"
            else
                echo "Class not found."
            fi
            ;;
        5)
            break
            ;;
        *)
            echo "Invalid choice."
            ;;
    esac
done
X
