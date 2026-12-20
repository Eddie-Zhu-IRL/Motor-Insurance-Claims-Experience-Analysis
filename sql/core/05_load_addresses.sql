
-- Load address records from the public schema

INSERT INTO core.addresses (
    address_id,
    region,
    urban_density,
    flood_zone,
    distance_to_river_km,
    elevation_m,
    soil_type,
    year_built,
    property_type,
    roof_type,
    basement,
    trees_within_5m,
    listed_building,
    bedrooms,
    energy_rating,
    solar_panels
)
SELECT
    address_id,
    region,
    urban_density,
    flood_zone,
    distance_to_river_km,
    elevation_m,
    soil_type,
    year_built,
    property_type,
    roof_type,
    basement,
    trees_within_5m,
    listed_building,
    bedrooms,
    energy_rating,
    solar_panels
FROM public.addresses;
