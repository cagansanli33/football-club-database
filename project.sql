-- Created by Vertabelo (http://vertabelo.com)
-- Last modification date: 2023-06-15 21:10:20.98

-- tables
-- Table: Club
CREATE TABLE Club (
    ID integer  NOT NULL,
    Name varchar2(20)  NOT NULL,
    Budget number(20,1)  NOT NULL,
    Date_of_establishment date  NOT NULL,
    Date_of_closing date  NULL,
    Team_ID integer  NOT NULL,
    Owner_ID integer  NOT NULL,
    CONSTRAINT Club_pk PRIMARY KEY (ID)
) ;

-- Table: Fan
CREATE TABLE Fan (
    ID integer  NOT NULL,
    Ticket_Place varchar2(10)  NULL,
    CONSTRAINT Fan_pk PRIMARY KEY (ID)
) ;

-- Table: Footballer
CREATE TABLE Footballer (
    ID integer  NOT NULL,
    Position varchar2(20)  NOT NULL,
    Start_of_career date  NOT NULL,
    End_of_career date  NULL,
    CONSTRAINT Footballer_pk PRIMARY KEY (ID)
) ;

-- Table: Human
CREATE TABLE Human (
    ID integer  NOT NULL,
    Name varchar2(20)  NOT NULL,
    Surname varchar2(20)  NOT NULL,
    Age number(3,1)  NOT NULL,
    Gender varchar2(1)  NOT NULL,
    CONSTRAINT Human_pk PRIMARY KEY (ID)
) ;

-- Table: League
CREATE TABLE League (
    ID integer  NOT NULL,
    Name varchar2(20)  NOT NULL,
    Rules_ID integer  NOT NULL,
    CONSTRAINT League_pk PRIMARY KEY (ID)
) ;

-- Table: Match
CREATE TABLE Match (
    ID integer  NOT NULL,
    Team_1 integer  NOT NULL,
    Team_2 integer  NOT NULL,
    CONSTRAINT Match_pk PRIMARY KEY (ID)
) ;

-- Table: Owner
CREATE TABLE Owner (
    ID integer  NOT NULL,
    Net_Worth number(10,1)  NOT NULL,
    CONSTRAINT Owner_pk PRIMARY KEY (ID)
) ;

-- Table: Rules
CREATE TABLE Rules (
    ID integer  NOT NULL,
    Description varchar2(200)  NOT NULL,
    CONSTRAINT Rules_pk PRIMARY KEY (ID)
) ;

-- Table: Supporting
CREATE TABLE Supporting (
    Club_ID integer  NOT NULL,
    Fan_ID integer  NOT NULL,
    Start_of_Supporting date  NOT NULL,
    CONSTRAINT Supporting_pk PRIMARY KEY (Club_ID,Fan_ID)
) ;

-- Table: Team
CREATE TABLE Team (
    ID integer  NOT NULL,
    Name varchar2(20)  NOT NULL,
    League_ID integer  NOT NULL,
    CONSTRAINT Team_pk PRIMARY KEY (ID)
) ;

-- Table: Transfers_Team_Relation
CREATE TABLE Transfers_Team_Relation (
    Team integer  NOT NULL,
    Footballer_ID integer  NOT NULL,
    Cost_of_Transfer number(10,1)  NOT NULL,
    Start_Date date  NOT NULL,
    End_Date date  NULL,
    CONSTRAINT Transfers_Team_Relation_pk PRIMARY KEY (Team,Footballer_ID)
) ;

-- foreign keys
-- Reference: Club_Owner (table: Club)
ALTER TABLE Club ADD CONSTRAINT Club_Owner
    FOREIGN KEY (Owner_ID)
    REFERENCES Owner (ID);

-- Reference: Club_Team (table: Club)
ALTER TABLE Club ADD CONSTRAINT Club_Team
    FOREIGN KEY (Team_ID)
    REFERENCES Team (ID);

-- Reference: Fan_Human (table: Fan)
ALTER TABLE Fan ADD CONSTRAINT Fan_Human
    FOREIGN KEY (ID)
    REFERENCES Human (ID);

-- Reference: Footballer_Human (table: Footballer)
ALTER TABLE Footballer ADD CONSTRAINT Footballer_Human
    FOREIGN KEY (ID)
    REFERENCES Human (ID);

-- Reference: Footballer_Team_Team (table: Transfers_Team_Relation)
ALTER TABLE Transfers_Team_Relation ADD CONSTRAINT Footballer_Team_Team
    FOREIGN KEY (Team)
    REFERENCES Team (ID);

-- Reference: League_Rules (table: League)
ALTER TABLE League ADD CONSTRAINT League_Rules
    FOREIGN KEY (Rules_ID)
    REFERENCES Rules (ID);

-- Reference: Match_Team1 (table: Match)
ALTER TABLE Match ADD CONSTRAINT Match_Team1
    FOREIGN KEY (Team_1)
    REFERENCES Team (ID);

-- Reference: Match_Team2 (table: Match)
ALTER TABLE Match ADD CONSTRAINT Match_Team2
    FOREIGN KEY (Team_2)
    REFERENCES Team (ID);

-- Reference: Owner_Human (table: Owner)
ALTER TABLE Owner ADD CONSTRAINT Owner_Human
    FOREIGN KEY (ID)
    REFERENCES Human (ID);

-- Reference: Supporting_Club (table: Supporting)
ALTER TABLE Supporting ADD CONSTRAINT Supporting_Club
    FOREIGN KEY (Club_ID)
    REFERENCES Club (ID);

-- Reference: Supporting_Fan (table: Supporting)
ALTER TABLE Supporting ADD CONSTRAINT Supporting_Fan
    FOREIGN KEY (Fan_ID)
    REFERENCES Fan (ID);

-- Reference: Team_League (table: Team)
ALTER TABLE Team ADD CONSTRAINT Team_League
    FOREIGN KEY (League_ID)
    REFERENCES League (ID);

-- Reference: Transfers_Footballer (table: Transfers_Team_Relation)
ALTER TABLE Transfers_Team_Relation ADD CONSTRAINT Transfers_Footballer
    FOREIGN KEY (Footballer_ID)
    REFERENCES Footballer (ID);

-- End of file.


    INSERT ALL
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (1, 'Dries', 'Mertens', 36, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (2, 'Mauro', 'Icardi', 30, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (3, 'Fernando', 'Muslera', 37, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (4, 'Arda', 'Guler', 18, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (5, 'Michy', 'Batshuayi', 29, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (6, 'Altay', 'Bayindir', 24, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (7, 'Sergio', 'Ramos', 35, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (8, 'Kylian', 'Mbappe', 22, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (9, 'Lionel', 'Messi', 34, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (10, 'Cristiano', 'Ronaldo', 36, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (11, 'Neymar', 'Jr.', 29, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (12, 'Kevin', 'De Bruyne', 30, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (13, 'Robert', 'Lewandowski', 32, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (14, 'Mohamed', 'Salah', 29, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (15, 'Harry', 'Kane', 28, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (16, 'Luka', 'Modric', 36, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (17, 'Eden', 'Hazard', 31, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (18, 'Gareth', 'Bale', 32, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (19, 'Toni', 'Kroos', 31, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (20, 'Virgil', 'van Dijk', 30, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (21, 'Sergio', 'Aguero', 33, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (22, 'Antoine', 'Griezmann', 30, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (23, 'Paul', 'Pogba', 28, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (24, 'Romelu', 'Lukaku', 28, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (25, 'Thomas', 'Muller', 31, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (26, 'Sadio', 'Mane', 29, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (27, 'Marc-Andre', 'ter Stegen', 29, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (28, 'Manuel', 'Neuer', 35, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (29, 'Thibaut', 'Courtois', 29, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (30, 'Jan', 'Oblak', 28, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (31, 'Ali Cagan', 'Sanli', 19, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (32, 'Ahmet', 'Kaya', 51, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (33, 'Merve', 'Dizdar', 26, 'F')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (34, 'Cem', 'Yilmaz', 55, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (35, 'Ryan', 'Reynolds', 53, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (36, 'Ayse', 'Hanimeli', 62, 'F')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (37, 'Lana', 'Del Rey', 33, 'F')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (38, 'Chris', 'Paul', 36, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (39, 'Larry', 'Bird', 57, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (40, 'Manrie', 'Lall', 71, 'F')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (41, 'Holly', 'Dash', 31, 'F')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (42, 'John', 'Cena', 38, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (43, 'Simon', 'Minter', 29, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (44, 'JJ', 'Olajide', 35, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (45, 'Dursun', 'Ozbek', 66, 'M')
    INTO Human (ID, Name, Surname, Age, Gender) VALUES (46, 'Sinan', 'Soganevladi', 53, 'M')
SELECT 1 FROM DUAL;
--
INSERT ALL
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (1, 'Forward', TO_DATE('01-JAN-05', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (2, 'Forward', TO_DATE('01-JAN-10', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (3, 'Goalkeeper', TO_DATE('01-JAN-04', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (4, 'Midfielder', TO_DATE('01-JAN-21', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (5, 'Forward', TO_DATE('01-JAN-10', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (6, 'Goalkeeper', TO_DATE('01-JAN-17', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (7, 'Defender', TO_DATE('01-JAN-04', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (8, 'Forward', TO_DATE('01-JAN-15', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (9, 'Forward', TO_DATE('01-JAN-04', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (10, 'Forward', TO_DATE('01-JAN-03', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (11, 'Forward', TO_DATE('01-JAN-09', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (12, 'Midfielder', TO_DATE('01-JAN-08', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (13, 'Forward', TO_DATE('01-JAN-05', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (14, 'Forward', TO_DATE('01-JAN-12', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (15, 'Forward', TO_DATE('01-JAN-11', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (16, 'Midfielder', TO_DATE('01-JAN-03', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (17, 'Forward', TO_DATE('01-JAN-05', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (18, 'Forward', TO_DATE('01-JAN-06', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (19, 'Midfielder', TO_DATE('01-JAN-04', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (20, 'Defender', TO_DATE('01-JAN-08', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (21, 'Forward', TO_DATE('01-JAN-04', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (22, 'Forward', TO_DATE('01-JAN-10', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (23, 'Midfielder', TO_DATE('01-JAN-09', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (24, 'Forward', TO_DATE('01-JAN-11', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (25, 'Forward', TO_DATE('01-JAN-09', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (26, 'Midfielder', TO_DATE('01-JAN-14', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (27, 'Goalkeeper', TO_DATE('01-JAN-10', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (28, 'Goalkeeper', TO_DATE('01-JAN-05', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (29, 'Goalkeeper', TO_DATE('01-JAN-10', 'DD-MON-YY'), NULL)
    INTO Footballer (ID, Position, Start_of_career, End_of_career) VALUES (30, 'Goalkeeper', TO_DATE('01-JAN-12', 'DD-MON-YY'), NULL)

SELECT 1 FROM DUAL;

--
    INSERT ALL
    INTO Owner (ID, Net_Worth) VALUES (31, 1000000)
    INTO Owner (ID, Net_Worth) VALUES (32, 5000000)
    INTO Owner (ID, Net_Worth) VALUES (33, 2000000)
    INTO Owner (ID, Net_Worth) VALUES (34, 3000000)
    INTO Owner (ID, Net_Worth) VALUES (35, 7000000)
    INTO Owner (ID, Net_Worth) VALUES (36, 4000000)
SELECT 1 FROM DUAL;
--
INSERT ALL
    INTO Fan (ID, Ticket_Place) VALUES (37, 'Upper Tier')
    INTO Fan (ID, Ticket_Place) VALUES (38, 'Lower Tier')
    INTO Fan (ID, Ticket_Place) VALUES (39, 'VIP Box')
    INTO Fan (ID, Ticket_Place) VALUES (40, 'Lower Tier')
    INTO Fan (ID, Ticket_Place) VALUES (41, 'Lower Tier')
    INTO Fan (ID, Ticket_Place) VALUES (42, 'Lower Tier')
    INTO Fan (ID, Ticket_Place) VALUES (43, 'VIP Box')
    INTO Fan (ID, Ticket_Place) VALUES (44, 'Upper Tier')
    INTO Fan (ID, Ticket_Place) VALUES (45, 'Upper Tier')
    INTO Fan (ID, Ticket_Place) VALUES (46, 'VIP Box')
SELECT 1 FROM DUAL;
--
INSERT ALL
    INTO Rules (ID, Description) VALUES (1, 'Maximum of three non-domestic players allowed per team')
    INTO Rules (ID, Description) VALUES (2, 'Transfer window opens on July 1st and closes on August 31st')
    INTO Rules (ID, Description) VALUES (3, 'Teams can make a maximum of two loan signings during the season')
    INTO Rules (ID, Description) VALUES (4, 'Minimum release clause of €50 million for players under the age of 23')
    INTO Rules (ID, Description) VALUES (5, 'Teams are allowed to sign a maximum of one free agent per season')
SELECT 1 FROM DUAL;
--
INSERT ALL
    INTO League (ID, Name, Rules_ID) VALUES (1, 'Turkish League', 1)
    INTO League (ID, Name, Rules_ID) VALUES (2, 'English League', 2)
    INTO League (ID, Name, Rules_ID) VALUES (3, 'La Liga', 3)
    INTO League (ID, Name, Rules_ID) VALUES (4, 'Bundesliga', 4)
    INTO League (ID, Name, Rules_ID) VALUES (5, 'Ligue 1', 5)
SELECT 1 FROM DUAL;
--
INSERT ALL
    INTO Team (ID, Name, League_ID) VALUES (1, 'Galatasaray Football', 1)
    INTO Team (ID, Name, League_ID) VALUES (2, 'Fenerbahce Football', 1)
    INTO Team (ID, Name, League_ID) VALUES (3, 'RealMadrid Football', 3)
    INTO Team (ID, Name, League_ID) VALUES (4, 'Barcelona Football', 3)
    INTO Team (ID, Name, League_ID) VALUES (5, 'ManU Football', 2)
    INTO Team (ID, Name, League_ID) VALUES (6, 'FC BAYERN Football', 4)
    INTO Team (ID, Name, League_ID) VALUES (7, 'Tottenham Football', 2)
    INTO Team (ID, Name, League_ID) VALUES (8, 'Liverpool Football', 2)
    INTO Team (ID, Name, League_ID) VALUES (9, 'PSG Football', 5)
    INTO Team (ID, Name, League_ID) VALUES (10, 'Lyon Football', 5)
SELECT 1 FROM DUAL;
--
INSERT ALL
    INTO Club (ID, Name, Budget, Date_of_establishment, Date_of_closing, Team_ID, Owner_ID)
    VALUES (1, 'Galatasaray', 100000000, TO_DATE('30-MAY-1905', 'DD-MON-YYYY'), NULL, 1, 31)
    INTO Club (ID, Name, Budget, Date_of_establishment, Date_of_closing, Team_ID, Owner_ID)
    VALUES (2, 'Fenerbahce', 90000000, TO_DATE('03-MAY-1907', 'DD-MON-YYYY'), NULL, 2, 32)
    INTO Club (ID, Name, Budget, Date_of_establishment, Date_of_closing, Team_ID, Owner_ID)
    VALUES (3, 'Real Madrid', 200000000, TO_DATE('06-MAR-1902', 'DD-MON-YYYY'), NULL, 3, 33)
    INTO Club (ID, Name, Budget, Date_of_establishment, Date_of_closing, Team_ID, Owner_ID)
    VALUES (4, 'Barcelona', 180000000, TO_DATE('29-NOV-1899', 'DD-MON-YYYY'), NULL, 4, 34)
    INTO Club (ID, Name, Budget, Date_of_establishment, Date_of_closing, Team_ID, Owner_ID)
    VALUES (5, 'Manchester United', 150000000, TO_DATE('01-APR-1878', 'DD-MON-YYYY'), NULL, 5, 35)
    INTO Club (ID, Name, Budget, Date_of_establishment, Date_of_closing, Team_ID, Owner_ID)
    VALUES (6, 'Bayern Munich', 140000000, TO_DATE('27-FEB-1900', 'DD-MON-YYYY'), NULL, 6, 36)
    INTO Club (ID, Name, Budget, Date_of_establishment, Date_of_closing, Team_ID, Owner_ID)
    VALUES (7, 'Tottenham', 120000000, TO_DATE('01-NOV-1897', 'DD-MON-YYYY'), NULL, 7, 36)
    INTO Club (ID, Name, Budget, Date_of_establishment, Date_of_closing, Team_ID, Owner_ID)
    VALUES (8, 'Liverpool', 110000000, TO_DATE('03-JUN-1892', 'DD-MON-YYYY'), NULL, 8, 36)
    INTO Club (ID, Name, Budget, Date_of_establishment, Date_of_closing, Team_ID, Owner_ID)
    VALUES (9, 'Paris Saint-Germain', 100000000, TO_DATE('12-AUG-1970', 'DD-MON-YYYY'), NULL, 9, 36)
    INTO Club (ID, Name, Budget, Date_of_establishment, Date_of_closing, Team_ID, Owner_ID)
    VALUES (10, 'Lyon', 90000000, TO_DATE('16-DEC-1899', 'DD-MON-YYYY'), NULL, 10, 36)
SELECT 1 FROM DUAL;

INSERT ALL
    INTO Supporting (Club_ID, Fan_ID, Start_of_Supporting)
    VALUES (1, 37, TO_DATE('01-JAN-10', 'DD-MON-YY'))
    INTO Supporting (Club_ID, Fan_ID, Start_of_Supporting)
    VALUES (2, 38, TO_DATE('01-MAY-05', 'DD-MON-YY'))
    INTO Supporting (Club_ID, Fan_ID, Start_of_Supporting)
    VALUES (3, 39, TO_DATE('15-SEP-12', 'DD-MON-YY'))
    INTO Supporting (Club_ID, Fan_ID, Start_of_Supporting)
    VALUES (4, 40, TO_DATE('10-JUL-00', 'DD-MON-YY'))
    INTO Supporting (Club_ID, Fan_ID, Start_of_Supporting)
    VALUES (5, 41, TO_DATE('25-DEC-08', 'DD-MON-YY'))
    INTO Supporting (Club_ID, Fan_ID, Start_of_Supporting)
    VALUES (6, 42, TO_DATE('20-MAR-15', 'DD-MON-YY'))
    INTO Supporting (Club_ID, Fan_ID, Start_of_Supporting)
    VALUES (7, 43, TO_DATE('11-NOV-11', 'DD-MON-YY'))
    INTO Supporting (Club_ID, Fan_ID, Start_of_Supporting)
    VALUES (8, 44, TO_DATE('05-SEP-03', 'DD-MON-YY'))
    INTO Supporting (Club_ID, Fan_ID, Start_of_Supporting)
    VALUES (9, 45, TO_DATE('18-JUN-07', 'DD-MON-YY'))
    INTO Supporting (Club_ID, Fan_ID, Start_of_Supporting)
    VALUES (10, 46, TO_DATE('01-DEC-18', 'DD-MON-YY'))
SELECT 1 FROM DUAL;
--
INSERT ALL
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (1, 1, 1250000.0, TO_DATE('01-JUL-13', 'DD-MON-YY'), TO_DATE('30-JUN-24', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (2, 2, 1750000.0, TO_DATE('01-AUG-14', 'DD-MON-YY'), TO_DATE('31-JUL-25', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (3, 3, 2250000.0, TO_DATE('01-SEP-15', 'DD-MON-YY'), TO_DATE('31-AUG-26', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (4, 4, 2750000.0, TO_DATE('01-OCT-16', 'DD-MON-YY'), TO_DATE('30-SEP-27', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (5, 5, 3250000.0, TO_DATE('01-NOV-17', 'DD-MON-YY'), TO_DATE('31-OCT-28', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (6, 6, 3750000.0, TO_DATE('01-DEC-18', 'DD-MON-YY'), TO_DATE('30-NOV-29', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (7, 7, 4250000.0, TO_DATE('01-JAN-19', 'DD-MON-YY'), TO_DATE('31-DEC-30', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (8, 8, 4750000.0, TO_DATE('01-FEB-20', 'DD-MON-YY'), TO_DATE('31-JAN-24', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (9, 9, 5250000.0, TO_DATE('01-MAR-21', 'DD-MON-YY'), TO_DATE('28-FEB-25', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (10, 10, 5750000.0, TO_DATE('01-APR-22', 'DD-MON-YY'), TO_DATE('31-MAR-26', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (1, 11, 6250000.0, TO_DATE('01-MAY-13', 'DD-MON-YY'), TO_DATE('30-APR-24', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (2, 12, 6750000.0, TO_DATE('01-JUN-14', 'DD-MON-YY'), TO_DATE('31-MAY-25', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (3, 13, 7250000.0, TO_DATE('01-JUL-15', 'DD-MON-YY'), TO_DATE('30-JUN-26', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (4, 14, 7750000.0, TO_DATE('01-AUG-16', 'DD-MON-YY'), TO_DATE('31-JUL-27', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (5, 15, 8250000.0, TO_DATE('01-SEP-17', 'DD-MON-YY'), TO_DATE('31-AUG-28', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (6, 16, 8750000.0, TO_DATE('01-OCT-18', 'DD-MON-YY'), TO_DATE('30-SEP-29', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (7, 17, 9250000.0, TO_DATE('01-NOV-19', 'DD-MON-YY'), TO_DATE('31-OCT-30', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (8, 18, 9750000.0, TO_DATE('01-DEC-20', 'DD-MON-YY'), TO_DATE('30-NOV-24', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (9, 19, 10250000.0, TO_DATE('01-JAN-21', 'DD-MON-YY'), TO_DATE('31-DEC-25', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (10, 20, 10750000.0, TO_DATE('01-FEB-22', 'DD-MON-YY'), TO_DATE('31-JAN-26', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (2, 21, 3500000.0, TO_DATE('01-MAY-13', 'DD-MON-YY'), TO_DATE('30-APR-24', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (3, 22, 4000000.0, TO_DATE('01-JUN-14', 'DD-MON-YY'), TO_DATE('31-MAY-25', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (4, 23, 4500000.0, TO_DATE('01-JUL-15', 'DD-MON-YY'), TO_DATE('30-JUN-26', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (5, 24, 5000000.0, TO_DATE('01-AUG-16', 'DD-MON-YY'), TO_DATE('31-JUL-27', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (6, 25, 5500000.0, TO_DATE('01-SEP-17', 'DD-MON-YY'), TO_DATE('31-AUG-28', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (7, 26, 6000000.0, TO_DATE('01-OCT-18', 'DD-MON-YY'), TO_DATE('30-SEP-29', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (8, 27, 6500000.0, TO_DATE('01-NOV-19', 'DD-MON-YY'), TO_DATE('31-OCT-30', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (9, 28, 7000000.0, TO_DATE('01-DEC-20', 'DD-MON-YY'), TO_DATE('30-NOV-24', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (10, 29, 7500000.0, TO_DATE('01-JAN-21', 'DD-MON-YY'), TO_DATE('31-DEC-25', 'DD-MON-YY'))
    INTO Transfers_Team_Relation (Team, Footballer_ID, Cost_of_Transfer, Start_Date, End_Date) VALUES (1, 30, 8000000.0, TO_DATE('01-FEB-22', 'DD-MON-YY'), TO_DATE('31-JAN-26', 'DD-MON-YY'))
SELECT 1 FROM DUAL;


INSERT ALL
    INTO Match (ID, Team_1, Team_2) VALUES (1, 1, 2)
    INTO Match (ID, Team_1, Team_2) VALUES (2, 3, 4)
    INTO Match (ID, Team_1, Team_2) VALUES (3, 5, 6)
    INTO Match (ID, Team_1, Team_2) VALUES (4, 7, 8)
    INTO Match (ID, Team_1, Team_2) VALUES (5, 9, 10)
    INTO Match (ID, Team_1, Team_2) VALUES (6, 1, 3)
    INTO Match (ID, Team_1, Team_2) VALUES (7, 2, 4)
    INTO Match (ID, Team_1, Team_2) VALUES (8, 5, 7)
    INTO Match (ID, Team_1, Team_2) VALUES (9, 6, 8)
    INTO Match (ID, Team_1, Team_2) VALUES (10, 9, 1)
SELECT 1 FROM DUAL;

commit;











