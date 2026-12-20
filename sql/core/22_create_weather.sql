CREATE TABLE core.weather (
    address_id TEXT NOT NULL,
    year BIGINT NOT NULL,
    hail_days DOUBLE PRECISION,
    wind_exposure_index DOUBLE PRECISION,
    freezing_days DOUBLE PRECISION,
    dry_summer_index DOUBLE PRECISION,
    wildfire_index DOUBLE PRECISION,
    rainfall_mm DOUBLE PRECISION,
    mean_temperature_c DOUBLE PRECISION,

    CONSTRAINT pk_weather
        PRIMARY KEY (address_id, year),

    CONSTRAINT fk_weather_address
        FOREIGN KEY (address_id)
        REFERENCES core.addresses(address_id)
);