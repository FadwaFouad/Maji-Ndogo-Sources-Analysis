CREATE TEMPORARY TABLE town_aggregated_water_access
WITH province_totals AS (-- This CTE calculates the population of each province
SELECT
	province_name,
	town_name, 
	SUM(people_served) AS total_ppl_serv
FROM
	combined_analysis_table
GROUP BY
	province_name,
	town_name
)
-- This query caculate percentages of sources of water per province
SELECT 
	sources.province_name,
    sources.town_name,
    total_ppl_serv,
    ROUND(SUM( case WHEN type_of_water_source = 'river' 
	THEN number_of_people_served else 0 END)/total_ppl_serv * 100) as river,
	ROUND((SUM(CASE WHEN type_of_water_source = 'shared_tap'
	THEN number_of_people_served ELSE 0 END) * 100.0 / total_ppl_serv), 0) AS shared_tap,
	ROUND((SUM(CASE WHEN type_of_water_source = 'tap_in_home'
	THEN number_of_people_served ELSE 0 END) * 100.0 / total_ppl_serv), 0) AS tap_in_home,
	ROUND((SUM(CASE WHEN type_of_water_source = 'tap_in_home_broken'
	THEN number_of_people_served ELSE 0 END) * 100.0 / total_ppl_serv), 0) AS tap_in_home_broken,
	ROUND((SUM(CASE WHEN type_of_water_source = 'well'
	THEN number_of_people_served ELSE 0 END) * 100.0 / total_ppl_serv), 0) AS well	
FROM 
	sources_analysis_table sources
JOIN 
	province_totals province
    ON sources.province_name = province.province_name
    AND sources.town_name = province.town_name
GROUP BY 
	province_name,
    town_name
ORDER BY 
	province_name