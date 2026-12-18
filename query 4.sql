Alter table line_productivity
modify column date datetime null

UPDATE manufacturing.line_productivity
SET
    Start_time = TIMESTAMP(`Date`, TIME(Start_time)),
    End_time = TIMESTAMP(`Date`, TIME(End_time));
    
Alter table line_productivity
modify column start_time datetime null,
modify column end_time datetime null