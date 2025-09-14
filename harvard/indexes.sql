
create index "student_id"
On "students"("id");

create index "course_id"
ON "courses"("id");

create index "department"
ON "Courses" ("department");

create index "course_number"
ON "Courses" ("number");

create index "course_semester"
ON "Courses" ("semester");

create index "requirement"
ON "Satisfies" ("course_id");

Create index "title"
ON "courses"("title");
