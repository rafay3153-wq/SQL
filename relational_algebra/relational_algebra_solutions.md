# Lab 01: Relational Algebra

## Task 1 (IMDB-sample database)

**1. First and last names of all female actors**
```
π first_name, last_name (σ gender = 'F' (actors))
```

**2. Movie names with director names for movies with rank > 8.5**
```
π movies.name, directors.first_name, directors.last_name (
  σ rank > 8.5 ∧ movies.id = movies_directors.movie_id ∧ movies_directors.director_id = directors.id (
    movies ⨯ movies_directors ⨯ directors))
```

**3. Titles of Action movies released after 2000 with rank > 8**
```
π name (σ year > 2000 ∧ rank > 8 ∧ genre = 'Action' ∧ id = movie_id (movies ⨯ movies_genres))
```

**4. Actors (and roles) in Reservoir Dogs**
```
π actors.first_name, actors.last_name, roles.role (
  σ movies.name = 'Reservoir Dogs' ∧ movies.id = roles.movie_id ∧ roles.actor_id = actors.id (
    movies ⨯ roles ⨯ actors))
```

**5. Actors in Tarantino's movies but not in Kubrick's**
```
T = π actors.id (σ directors.first_name = 'Quentin' ∧ directors.last_name = 'Tarantino'
      ∧ directors.id = movies_directors.director_id
      ∧ movies_directors.movie_id = roles.movie_id
      ∧ roles.actor_id = actors.id
      (directors ⨯ movies_directors ⨯ roles ⨯ actors))

K = π actors.id (σ directors.first_name = 'Stanley' ∧ directors.last_name = 'Kubrick'
      ∧ directors.id = movies_directors.director_id
      ∧ movies_directors.movie_id = roles.movie_id
      ∧ roles.actor_id = actors.id
      (directors ⨯ movies_directors ⨯ roles ⨯ actors))

π first_name, last_name (actors ⨝ (T − K))
```

---

## Task 2 (University database)

**1. Title of the course that is a prerequisite of 'Database System Concepts'**
```
π c2.title (σ c1.title = 'Database System Concepts' ∧ c1.course_id = prereq.course_id
            ∧ prereq.prereq_id = c2.course_id
            (ρ c1 (course) ⨯ prereq ⨯ ρ c2 (course)))
```

**2. Semester and year in which 'Einstein' taught 'Physical Principles'**
```
π semester, year (σ instructor.name = 'Einstein' ∧ course.title = 'Physical Principles'
                  ∧ instructor.ID = teaches.ID ∧ teaches.course_id = course.course_id
                  (instructor ⨯ teaches ⨯ course))
```

**3. ID and title of all courses taken by 'Shankar' in 'Fall 2009'**
```
π course.course_id, course.title (σ student.name = 'Shankar' ∧ takes.semester = 'Fall' ∧ takes.year = 2009
     ∧ student.ID = takes.ID ∧ takes.course_id = course.course_id
     (student ⨯ takes ⨯ course))
```

**4. Students who did not take any course in 'Fall 2009'**
```
π ID, name (student)
−
π student.ID, student.name (σ takes.semester = 'Fall' ∧ takes.year = 2009 ∧ student.ID = takes.ID
                            (student ⨯ takes))
```

**5. Classrooms in which student 'Tanaka' took all his classes**
```
S = π building, room_number (σ student.name = 'Tanaka' ∧ student.ID = takes.ID
      ∧ takes.course_id = section.course_id ∧ takes.sec_id = section.sec_id
      ∧ takes.semester = section.semester ∧ takes.year = section.year
      (student ⨯ takes ⨯ section))

Other = π S1.building, S1.room_number (σ S1.building ≠ S2.building ∨ S1.room_number ≠ S2.room_number
                                        (ρ S1 (S) ⨯ ρ S2 (S)))

π building, room_number, capacity (classroom ⨝ (S − Other))
```
