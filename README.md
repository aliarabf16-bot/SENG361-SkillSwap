# SkillSwap – Peer Learning System

## Course

SENG 361 – Team Project

## Project Overview

SkillSwap is a web application developed using Ruby on Rails for a peer learning centre. It enables students to offer skills, request learning assistance, and participate in learning sessions coordinated by the centre.

## Features

- Student management.
- Skill management.
- Learning assistance requests.
- Matching students based on requested topics.
- Learning session scheduling.
- Automatic request status updates.
- Completed session tracking.
- Dashboard and statistics.
- Server-side data validation.

## Technologies

- Ruby 3.4.13
- Ruby on Rails 8.1.4.1
- SQLite
- HTML and CSS
- Embedded Ruby (ERB)
- Git and GitHub

## Database

The application uses four related models:

- Student
- Skill
- HelpRequest
- LearningSession

## Installation and Setup

1. Install Ruby, Rails, and Bundler.
2. Clone the repository.
3. Open a terminal inside the project directory.
4. Install dependencies:

    bundle install

5. Prepare the database:

    ruby bin/rails db:prepare

6. Load demonstration data:

    ruby bin/rails db:seed

7. Start the server:

    ruby bin/rails server -b 127.0.0.1 -p 3001

8. Open http://127.0.0.1:3001

## Testing

Manual testing covered student management, skill management, help requests, session scheduling, automatic status updates, dashboard statistics, and matching validation. All 13 manual test scenarios passed.

## Current Limitations

The application is a local demonstration prototype. Authentication, role-based access control, and production deployment are not implemented.

## AI Usage Declaration

ChatGPT was used as a learning and development assistant, providing generated code, programming guidance, assistance with Ruby on Rails, terminal commands, database configuration, localhost, troubleshooting, and GitHub. The guidance was applied locally and the application was manually tested by the student.