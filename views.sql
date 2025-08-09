use StudentManagement;

go

CREATE VIEW VIEW_MONHOC
as
select c.course_id, c.course_name, u.name+'-ID:'+convert(varchar, u.user_id) as lecturer   from Courses as c
inner join Users as u
on c.lecturer_id = u.user_id;
go

CREATE VIEW VIEW_DIEM
as 
select 
	g.grade_id,
	u.name + '-ID:'+CONVERT(varchar, u.user_id) as student,
	c.course_name+ '-ID:'+CONVERT(varchar, c.course_id) as course,
	g.grade from Users as u
inner join Grades as g
on u.user_id = g.student_id
inner join Courses as c
on g.course_id = c.course_id;
go

 create view NEWS_VIEW
 as
 select n.id,n.title,n.description,n.content,n.created_at,u.name+'-ID:'+convert(varchar,u.user_id) as author from news as n
 inner join Users as u
 on n.user_id = u.user_id;
 go

 select * from NEWS_VIEW;