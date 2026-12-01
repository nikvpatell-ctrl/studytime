# StudyTime Testing

## Things I Tested

- Adding classes and checking if they saved to the CSV file
- Viewing the saved study schedule
- Checking if the total study time was correct
- Changing the study time for a class
- Entering negative numbers or letters for study time
- Adding a class that already exists
- Trying to change a class that doesn't exist
- Entering an invalid menu option
- Exiting the program

## Problems

One problem I noticed was that I could enter -30 as a study time and the program would still save it. I added an if statement to check the input before saving it.

I also used bash -n whenever I ran into syntax errors and cat to check what was being saved in my CSV file.
