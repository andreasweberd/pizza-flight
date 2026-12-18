==============================================================================
PIZZA FLIGHT - DATABASE & SQL LEARNING PROJECT
==============================================================================

Welcome to Pizza Flight!

In this multi-step project, you will design and query a database for a
fictional 24/7 automated pizza vending machine company called "Pizza Flight".
Their smart vending machines are installed at train stations, universities,
and airports, baking fresh pizzas on demand in about three minutes.

You will progress step by step - from modeling the ordering workflow, to
designing an Entity-Relationship Model (ERM) and a Relational Model, and
finally to writing real ANSI SQL queries against an H2 database in DBeaver.


PROJECT ROADMAP
------------------------------------------------------------------------------
#  | Folder                         | Topic                          | File
---+--------------------------------+--------------------------------+----------
1  | task-01-flowchart/             | Program Flowchart              | Photo
2  | task-02-erm/                   | ERM (Chen Notation)            | Photo
3  | task-03-relational-model/      | Relational Model (Tables/PK/FK)| Photo
4  | task-04-sql-basics/            | Basic SQL Queries (SELECT)     | solutions
4b | task-04b-intro-to-joins/       | Lab: Intro to Aliases & Joins  | workbook
5  | task-05-sql-joins/             | SQL Joins (INNER / LEFT JOIN)  | solutions
5b | task-05b-intro-to-aggregations/| Lab: Intro to GROUP BY/HAVING  | workbook
6  | task-06-sql-aggregations/      | Aggregations (GROUP BY/HAVING) | solutions
7  | task-07-sql-crud/              | CRUD (INSERT / UPDATE / DELETE)| solutions
8  | task-08-sql-ddl/               | DDL (CREATE / ALTER TABLE)     | solutions

Each folder contains a TASK.txt file with full instructions (and Tasks 5-8
also include a GUIDE.txt cheat sheet with worked examples). Read with:
    less task-04b-intro-to-joins/TASK.txt

IMPORTANT FOR TASKS 1-3:
Do NOT look inside the database/ folder before completing Tasks 2 and 3!
Design your own ERM and Relational Model first based on the requirements in
each TASK.txt.


GIT WORKFLOW RULES (READ CAREFULLY!)
------------------------------------------------------------------------------
Every pupil works on THEIR OWN BRANCH. The "master" branch is protected -
you CANNOT push directly to "master".

1. Clone the repository (first time only):

       git clone https://github.com/andreasweberd/pizza-flight.git
       cd pizza-flight

2. Create and switch to your own branch using your name in lowercase with an
   underscore (example: max_mustermann):

       git checkout -b firstname_lastname

   Verify you are on your own branch (the "*" must be next to your name,
   NOT "master"):

       git branch

3. Save and upload your work after each task:

       git status
       git add .
       git commit -m "Complete task 01: flowchart"
       git push -u origin firstname_lastname

   For later commits on the same branch, "git push" is enough.


RULES FOR HAND-DRAWN SUBMISSIONS (TASKS 1-3)
------------------------------------------------------------------------------
- Diagrams MUST be drawn by hand on paper (do NOT use a diagram tool).
- Take a clear, well-lit, upright photo (.jpg or .png) and save it inside
  the corresponding task folder with the filename specified in TASK.txt.
- Your handwriting, symbols, and labels MUST be easily readable. Blurry,
  dark, rotated, or unreadable photos will not be accepted.


SETTING UP DBEAVER & THE SAMPLE DATABASE (TASKS 4-8)
------------------------------------------------------------------------------
When you reach Task 4, read database/README.txt for step-by-step instructions
on connecting DBeaver to the provided H2 database file:
    database/pizza_flight.mv.db
