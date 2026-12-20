SELECT Countries.name AS country_name
FROM Cities
JOIN Regions ON Cities.regionid = Regions.id
JOIN Countries ON Regions.countryid = Countries.id
WHERE Cities.name = 'Salzburg';
