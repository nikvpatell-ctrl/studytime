# StudyTime

## Project Description

StudyTime is a Bash program that helps students manage their study time across different classes. Users can create their own study schedules and make changes based on their priorities.

## Project Goal

As a student, I sometimes have trouble managing how much time I spend studying for each class. The goal of StudyTime is to make it easier to organize study time and adjust schedules when needed.

## MVP Features

- Add classes and study times.
- Save schedules in a CSV file.
- View saved study schedules.
- Calculate total study time.
- Change study times for existing classes.
- Prevent duplicate classes and invalid inputs.
- Access saved schedules after closing the program.

## Tech Stack

- Bash
- Ubuntu Linux
- CSV file storage
- awk
- Git and GitHub

## How to Run

Clone the repository:

```bash
git clone https://github.com/nikvpatell-ctrl/studytime.git
cd studytime
```

Run the program:

```bash
chmod +x studytime.sh
./studytime.sh
```

Select an option from the menu to manage your study schedule.

## Data Storage

StudyTime stores class names and study times in studydata.csv. Study times are stored in minutes to make calculations easier. The program uses awk to read, calculate, and update the stored data.

## Future Plans

- Add a study session timer.
- Allow users to mark study sessions as completed.
- Display weekly study summaries.
- Add reminders to take breaks.
