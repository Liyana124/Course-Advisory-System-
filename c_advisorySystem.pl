%---Student Database---
% student(StudentName, StudentID)
student(yana, am231).
student(thaqif, am333).
student(danish, am478).

%--- Enrollment History (Completed Courses)---
% enrolled(StudentID, CourseCode). 
enrolled(am231, swc3524).
enrolled(am333, swc3524).
enrolled(am478, swc3524).
enrolled(am478, sta2133).

%---Course Structure---
% prerequisite(CourseCode, PrereqCourseCode).
% prerequisite(Course, firstphasecourse)
prerequisite(swc3524, swc2493).
prerequisite(mat2123, sta2133).

% Courses needed to graduate
required_course(swc3524).
required_course(sta2133).

% Rule 1: Is student eligible?
% eligible only if they haven't taken the course and finish prerequisite
is_eligible(StudentID, Course):-
	student(_, StudentID),
	\+ enrolled(StudentID, Course),
	( \+ prerequisite(Course, _) 
	; (prerequisite(Course, Pre), 
	enrolled(StudentID, Pre)) ).

% Rule 2: Reccomendation
% Recommend a course if the student is eligible
recommend(StudentName, Course) :-
	student(StudentName, ID),
	is_eligible(ID, Course).

% Rule 3: Graduation
% Can graduate if there is no required courses haven't taken
can_graduate(StudentName) :-
	student(StudentName, ID),
	forall(required_course(C), enrolled(ID,C)).