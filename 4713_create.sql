-- ΑΕΜ 4713 | Project 2: Ο Εκπαιδευτικός Όμιλος | Κ = 3
-- Εκτέλεση με τη σειρά: create -> insert -> queries

PRAGMA foreign_keys = ON;

CREATE TABLE ΣΧΟΛΗ (
  IDσχολής INTEGER NOT NULL,
  Τίτλος VARCHAR(60) NOT NULL,
  Πόλη VARCHAR(30) NOT NULL,
  Οδός VARCHAR(40) NOT NULL,
  Αριθμός VARCHAR(10) NOT NULL,
  ΤΚ VARCHAR(5) NOT NULL,
  PRIMARY KEY (IDσχολής)
);

CREATE TABLE ΤΗΛΕΦΩΝΟ_ΣΧΟΛΗΣ (
  IDσχολής INTEGER NOT NULL,
  Τηλέφωνο VARCHAR(14) NOT NULL,
  PRIMARY KEY (IDσχολής, Τηλέφωνο),
  FOREIGN KEY (IDσχολής) REFERENCES ΣΧΟΛΗ (IDσχολής)
    ON DELETE CASCADE ON UPDATE NO ACTION
);

CREATE TABLE ΥΠΑΛΛΗΛΟΣ (
  IDυπαλλήλου INTEGER NOT NULL,
  Όνομα VARCHAR(30) NOT NULL,
  Επώνυμο VARCHAR(30) NOT NULL,
  Θέση VARCHAR(40) NOT NULL,
  Πόλη VARCHAR(30) NOT NULL,
  Οδός VARCHAR(40) NOT NULL,
  Αριθμός VARCHAR(10) NOT NULL,
  ΤΚ VARCHAR(5) NOT NULL,
  ΑΦΜ VARCHAR(9) NOT NULL UNIQUE,
  ΑΤ VARCHAR(10) NOT NULL UNIQUE,
  Τηλέφωνο VARCHAR(14) NOT NULL,
  ΗμΠρόσληψης DATE NOT NULL,
  IDσχολής INTEGER NOT NULL,
  PRIMARY KEY (IDυπαλλήλου),
  FOREIGN KEY (IDσχολής) REFERENCES ΣΧΟΛΗ (IDσχολής)
    ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE ΚΑΘΗΓΗΤΗΣ (
  IDκαθηγητή INTEGER NOT NULL,
  Όνομα VARCHAR(30) NOT NULL,
  Επίθετο VARCHAR(30) NOT NULL,
  Ειδικότητα VARCHAR(40) NOT NULL,
  Πόλη VARCHAR(30) NOT NULL,
  Οδός VARCHAR(40) NOT NULL,
  Αριθμός VARCHAR(10) NOT NULL,
  ΤΚ VARCHAR(5) NOT NULL,
  Τηλέφωνο VARCHAR(14) NOT NULL,
  PRIMARY KEY (IDκαθηγητή)
);

CREATE TABLE ΕΡΓΑΖΕΤΑΙ (
  IDκαθηγητή INTEGER NOT NULL,
  IDσχολής INTEGER NOT NULL,
  Ωράριο VARCHAR(60) NOT NULL,
  PRIMARY KEY (IDκαθηγητή, IDσχολής),
  FOREIGN KEY (IDκαθηγητή) REFERENCES ΚΑΘΗΓΗΤΗΣ (IDκαθηγητή)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  FOREIGN KEY (IDσχολής) REFERENCES ΣΧΟΛΗ (IDσχολής)
    ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE ΤΜΗΜΑ (
  IDτμήματος INTEGER NOT NULL,
  Τίτλος VARCHAR(20) NOT NULL,
  ΑριθμόςΤμήματος INTEGER NOT NULL,
  ΠλήθοςΜαθητών INTEGER NOT NULL DEFAULT 0 CHECK (ΠλήθοςΜαθητών >= 0),
  IDσχολής INTEGER NOT NULL,
  PRIMARY KEY (IDτμήματος),
  FOREIGN KEY (IDσχολής) REFERENCES ΣΧΟΛΗ (IDσχολής)
    ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE ΜΑΘΗΤΗΣ (
  IDμαθητή INTEGER NOT NULL,
  Όνομα VARCHAR(30) NOT NULL,
  Επίθετο VARCHAR(30) NOT NULL,
  ΌνομαΜητέρας VARCHAR(30) NOT NULL,
  ΌνομαΠατέρα VARCHAR(30) NOT NULL,
  ΗμΓέννησης DATE NOT NULL,
  Πόλη VARCHAR(30) NOT NULL,
  Οδός VARCHAR(40) NOT NULL,
  Αριθμός VARCHAR(10) NOT NULL,
  ΤΚ VARCHAR(5) NOT NULL,
  Σταθερό VARCHAR(14),
  Κινητό VARCHAR(14),
  Απουσίες INTEGER NOT NULL DEFAULT 0 CHECK (Απουσίες >= 0),
  IDτμήματος INTEGER NOT NULL,
  PRIMARY KEY (IDμαθητή),
  FOREIGN KEY (IDτμήματος) REFERENCES ΤΜΗΜΑ (IDτμήματος)
    ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE ΜΑΘΗΜΑ (
  IDμαθήματος INTEGER NOT NULL,
  Τίτλος VARCHAR(50) NOT NULL,
  Περιγραφή VARCHAR(200),
  PRIMARY KEY (IDμαθήματος)
);

CREATE TABLE ΔΙΔΑΣΚΕΙ (
  IDκαθηγητή INTEGER NOT NULL,
  IDμαθήματος INTEGER NOT NULL,
  PRIMARY KEY (IDκαθηγητή, IDμαθήματος),
  FOREIGN KEY (IDκαθηγητή) REFERENCES ΚΑΘΗΓΗΤΗΣ (IDκαθηγητή)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  FOREIGN KEY (IDμαθήματος) REFERENCES ΜΑΘΗΜΑ (IDμαθήματος)
    ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE ΠΑΡΑΔΙΔΕΙ (
  IDμαθήματος INTEGER NOT NULL,
  IDτμήματος INTEGER NOT NULL,
  IDκαθηγητή INTEGER NOT NULL,
  PRIMARY KEY (IDμαθήματος, IDτμήματος),
  FOREIGN KEY (IDμαθήματος) REFERENCES ΜΑΘΗΜΑ (IDμαθήματος)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  FOREIGN KEY (IDτμήματος) REFERENCES ΤΜΗΜΑ (IDτμήματος)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  FOREIGN KEY (IDκαθηγητή) REFERENCES ΚΑΘΗΓΗΤΗΣ (IDκαθηγητή)
    ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE ΒΑΘΜΟΣ (
  IDμαθητή INTEGER NOT NULL,
  IDμαθήματος INTEGER NOT NULL,
  Βαθμός DECIMAL(4,1) NOT NULL CHECK (Βαθμός >= 0 AND Βαθμός <= 20),
  PRIMARY KEY (IDμαθητή, IDμαθήματος),
  FOREIGN KEY (IDμαθητή) REFERENCES ΜΑΘΗΤΗΣ (IDμαθητή)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  FOREIGN KEY (IDμαθήματος) REFERENCES ΜΑΘΗΜΑ (IDμαθήματος)
    ON DELETE NO ACTION ON UPDATE NO ACTION
);
