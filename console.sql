-- 1, Select Clubs with a budget over 100m Euros (Where)
SELECT *
FROM CLUB
WHERE BUDGET > 100000000;

--2, Select clubs with a budget over the Average Budget of All Clubs (subquery+where)
SELECT c.Name, c.Budget
FROM Club c
WHERE c.Budget > (SELECT AVG(Budget) FROM Club);

--3,Shows every teams' fans (Corralated subquery)
SELECT Name,
       (SELECT COUNT(*)
        FROM Supporting
        WHERE Supporting.Club_ID = ID) AS Num_Fans
FROM Club;

--4, Shows the club with the MAX budget ( Group by + MAX )
SELECT Name AS Club_Name, Budget AS Max_Budget
FROM Club
GROUP BY Name, Budget
HAVING Budget = (
  SELECT MAX(Budget)
  FROM Club
);

--5, This counts how many players are in one position ( Count and Group BY )
SELECT Position, COUNT(*) AS PlayerCount
FROM Footballer
GROUP BY Position;

--6, Shows which player is in which team ( Also I use WHERE)
-- (This is extra I tried to somehow do this, used a little help as well)
SELECT t.Name AS Team_Name, h.Name, h.Surname, h.Age, h.Gender
FROM Footballer f
JOIN Human h ON f.ID = h.ID
JOIN Transfers_Team_Relation tr ON f.ID = tr.Footballer_ID
JOIN Team t ON tr.Team = t.ID
WHERE h.Age > 30;

------
--This Before trigger makes end_of_career null.
CREATE OR REPLACE TRIGGER update_end_of_career
BEFORE INSERT ON Footballer
FOR EACH ROW
BEGIN
  :NEW.End_of_career := NULL;
END;
--
INSERT INTO HUMAN(ID, NAME, SURNAME, AGE, GENDER) VALUES (55,'Helva','Kebab',45,'M');
INSERT INTO Footballer (ID,POSITION,START_OF_CAREER,END_OF_CAREER) VALUES (55, 'Forward','04-FEB-04','05-FEB-14');
--
SELECT *
FROM Footballer
WHERE ID > 54;

------

--This causes an error If the net worth of the Owner you're trying to insert
--is lower than 1000000, In this case it is lower than 1m euros.
CREATE OR REPLACE TRIGGER trg_before_insert_owner
BEFORE INSERT ON Owner
FOR EACH ROW
BEGIN
    IF :NEW.NET_WORTH < 1000000 THEN
        RAISE_APPLICATION_ERROR(-20001, 'The Owner must be a millionaire');

END IF;
    END;
/
--
INSERT INTO HUMAN(ID, NAME, SURNAME, AGE, GENDER) VALUES (60,'Sirdan','Yazici',49,'M');
INSERT INTO OWNER(ID, NET_WORTH) VALUES (60,700000);

------
--This Trigger Outputs a message after a new team is added into the database.
CREATE OR REPLACE TRIGGER after_insert_team
AFTER INSERT ON Team
FOR EACH ROW
BEGIN
    DBMS_OUTPUT.PUT_LINE('A new team has been inserted!');
END;
/
--
INSERT INTO TEAM(ID, NAME, LEAGUE_ID) VALUES (11,'Besiktas Football',1);

------

-- It's basically the same one with just rules getting inserted but now it also
-- prints the ID of the Rule
CREATE OR REPLACE TRIGGER Rules_After_Insert
AFTER INSERT ON Rules
FOR EACH ROW
BEGIN
    DBMS_OUTPUT.PUT_LINE('New rule inserted with ID: ' || :NEW.ID);
    -- Add your desired actions here
END;
/
--
INSERT INTO RULES(ID, DESCRIPTION) VALUES (6,'You can only transfer 1 player from Asia');


















