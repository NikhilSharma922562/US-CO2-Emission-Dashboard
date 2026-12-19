SELECT
county_state_name,
population,
CAST(REPLACE(`GHG emissions mtons CO2e`, ',', '') AS DOUBLE) AS total_emissions_mtons,
CAST(REPLACE(`GHG emissions mtons CO2e`, ',', '') AS DOUBLE) / population AS emissions_mtons_per_person
FROM emissions.default.emissions_data
ORDER BY emissions_mtons_per_person DESC
LIMIT 10


SELECT
  state_abbr,
  SUM(population) AS population,
  ROUND(SUM(CAST(REPLACE(`GHG emissions mtons CO2e`, ',', '') AS DOUBLE)), 2) AS total_emissions
FROM emissions.default.emissions_data
GROUP BY state_abbr
ORDER BY total_emissions DESC
LIMIT 10

SELECT 
latitude, longitude, `GHG emissions mtons CO2e` as Emissions  
FROM emissions.default.emissions_data


SELECT
  county_state_name,
  population,
  CAST(REPLACE(`GHG emissions mtons CO2e`, ',', '') AS DOUBLE) AS total_emissions_mtons,
  CAST(REPLACE(`GHG emissions mtons CO2e`, ',', '') AS DOUBLE) / population AS emissions_mtons_per_person
FROM emissions.default.emissions_data
ORDER BY emissions_mtons_per_person DESC


-- Top 10 states by emissions, with each state's population.

SELECT
  state_abbr,
  SUM(population) AS population,
  ROUND(SUM(CAST(REPLACE(`GHG emissions mtons CO2e`, ',', '') AS DOUBLE)), 2) AS total_emissions
FROM emissions.default.emissions_data
GROUP BY state_abbr
ORDER BY total_emissions DESC
LIMIT 10
