
-- Create the core addresses table

CREATE TABLE core.addresses (
    address_id TEXT PRIMARY KEY,
    region TEXT,
    urban_density TEXT,
    flood_zone DOUBLE PRECISION,
    distance_to_river_km DOUBLE PRECISION,
    elevation_m DOUBLE PRECISION,
    soil_type TEXT,
    year_built BIGINT,
    property_type TEXT,
    roof_type TEXT,
    basement BOOLEAN,
    trees_within_5m BOOLEAN,
    listed_building BOOLEAN,
    bedrooms BIGINT,
    energy_rating TEXT,
    solar_panels BOOLEAN
);
