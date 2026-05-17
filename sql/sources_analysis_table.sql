CREATE VIEW sources_analysis_table AS 
SELECT
	province_name,
    town_name,
    type_of_water_source,
    number_of_people_served,
    location_type,
    time_in_queue,
    well.results

FROM 
	visits 
 LEFT JOIN 
	well_pollution well
    ON well.source_id = visits.source_id
JOIN  
	location
	ON visits.location_id = location.location_id
JOIN
	water_source sources
	ON sources.source_id = visits.source_id

WHERE
	visits.visit_count = 1	
LIMIT 100000
