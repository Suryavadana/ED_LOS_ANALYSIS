#Create Database for Emergency Department Analytics

CREATE DATABASE ed_analytics;
USE ed_analytics;

# Create tables

CREATE TABLE encounters(
	encounter_id INT PRIMARY KEY,
    arrival_time DATETIME,
    discharge_time DATETIME,
    acquity VARCHAR(10),
    disposition VARCHAR(20)
);
 
CREATE TABLE events(
	encounter_id INT,
    triage_time DATETIME,
    provider_time DATETIME,
    imaging_order DATETIME,
    imaging_result DATETIME,
    FOREIGN KEY (encounter_id) REFERENCES encounters(encounter_id)
);


#Insert sample values

INSERT INTO encounters VALUES
(1, '2025-01-01 08:10:00', '2025-01-01 12:30:00', 'ESI 3', 'Discharged'),
(2, '2025-01-01 09:05:00', '2025-01-01 15:10:00', 'ESI 2', 'Admitted'),
(3, '2025-01-01 10:20:00', '2025-01-01 13:00:00', 'ESI 4', 'Discharged'),
(4, '2025-01-01 11:00:00', '2025-01-01 18:45:00', 'ESI 3', 'Admitted'),
(5, '2025-01-01 12:30:00', '2025-01-01 14:00:00', 'ESI 5', 'Discharged');

INSERT INTO events VALUES
(1, '2025-01-01 08:20:00', '2025-01-01 09:00:00', '2025-01-01 09:30:00', '2025-01-01 10:30:00'),
(2, '2025-01-01 09:15:00', '2025-01-01 10:00:00', '2025-01-01 11:00:00', '2025-01-01 13:00:00'),
(3, '2025-01-01 10:30:00', '2025-01-01 11:00:00', NULL, NULL),
(4, '2025-01-01 11:10:00', '2025-01-01 12:30:00', '2025-01-01 13:00:00', '2025-01-01 15:30:00'),
(5, '2025-01-01 12:40:00', '2025-01-01 13:00:00', NULL, NULL);

# create los metrics
#create a view

CREATE VIEW ed_los_metrics AS
SELECT
    e.encounter_id,
    e.acquity,
    e.disposition,

    TIMESTAMPDIFF(MINUTE, e.arrival_time, ev.triage_time) AS arrival_to_triage_min,
    TIMESTAMPDIFF(MINUTE, ev.triage_time, ev.provider_time) AS triage_to_provider_min,
    TIMESTAMPDIFF(MINUTE, ev.provider_time, ev.imaging_order) AS provider_to_imaging_min,
    TIMESTAMPDIFF(MINUTE, ev.imaging_order, ev.imaging_result) AS imaging_turnaround_min,
    TIMESTAMPDIFF(MINUTE, e.arrival_time, e.discharge_time) AS total_los_min

FROM encounters e
LEFT JOIN events ev
ON e.encounter_id = ev.encounter_id;

SELECT * FROM ed_los_metrics;



