-- buat tabel
CREATE TABLE patients (
    id INT PRIMARY KEY,
    name TEXT,
    age INT
);

CREATE TABLE visits (
    id INT PRIMARY KEY,
    patient_id INT,
    department TEXT,
    visit_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(id)
);

CREATE TABLE symptoms (
    id INT PRIMARY KEY,
    visit_id INT,
    symptom TEXT,
    FOREIGN KEY (visit_id) REFERENCES visits(id)
);

-- masukkan data patients
INSERT INTO patients (id, name, age) VALUES
(1, 'Andi', 45),
(2, 'Budi', 29),
(3, 'Citra', 62),
(4, 'Dita', 30),
(5, 'Eka', 18),
(6, 'Fitra', 49),
(7, 'Gio', 49),
(8, 'Harianto', 33),
(9, 'Idul', 88),
(10, 'Jaka', 54);

-- data kunjungan
INSERT INTO visits (id, patient_id, department, visit_date) VALUES
(1, 1, 'General', '2025-01-01'),
(2, 2, 'General', '2025-01-01'),
(3, 3, 'General', '2025-01-01'),
(4, 4, 'General', '2025-01-01'),
(5, 5, 'General', '2025-01-01'),
(6, 6, 'General', '2025-01-01'),
(7, 7, 'General', '2025-01-01'),
(8, 8, 'General', '2025-01-01'),
(9, 9, 'General', '2025-01-01'),
(10, 10, 'General', '2025-01-01');

INSERT INTO visits (id, patient_id, department, visit_date) VALUES
(101, 3, 'Neurology', '2025-02-10'),
(102, 9, 'Neurology', '2025-02-15'),
(103, 10, 'Neurology', '2025-03-01');


-- data penyakit
INSERT INTO symptoms (id, visit_id, symptom) VALUES
(1, 1, 'demam'),
(2, 1, 'batuk'),
(3, 1, 'sesak napas'),
(4, 2, 'mual'),
(5, 2, 'sakit perut'),
(6, 3, 'pusing'),
(7, 3, 'kehilangan keseimbangan'),
(8, 4, 'susah tidur'),
(9, 5, 'gusi berdarah'),
(10, 6, 'pusing'),
(11, 6, 'sakit perut'),
(12, 7, 'menggigil'),
(13, 7, 'batuk'),
(14, 7, 'sakit kepala'),
(15, 8, 'memar di tangan'),
(16, 9, 'susah tidur'),
(17, 10, 'sesak nafas');

INSERT INTO symptoms (id, visit_id, symptom) VALUES
(201, 101, 'pusing'),
(202, 101, 'kehilangan keseimbangan'),
(203, 101, 'mual'),
(204, 102, 'susah tidur'),
(205, 102, 'migrain'),
(206, 102, 'pusing'),
(207, 103, 'sesak nafas'),
(208, 103, 'sakit kepala'),
(209, 103, 'pusing');

SELECT 
    p.name,
    p.age,
    v.visit_date,
    COUNT(s.id) AS symptom_count
FROM visits v
JOIN patients p ON p.id = v.patient_id
JOIN symptoms s ON s.visit_id = v.id
WHERE 
    v.department = 'Neurology'
    AND p.age > 50
GROUP BY 
    p.name, p.age, v.visit_date
HAVING 
    COUNT(s.id) >= 3
ORDER BY 
    v.visit_date DESC
LIMIT 5;



