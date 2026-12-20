INSERT INTO core.weather (
    address_id,
    year,
    hail_days,
    wind_exposure_index,
    freezing_days,
    dry_summer_index,
    wildfire_index,
    rainfall_mm,
    mean_temperature_c
)
SELECT
    address_id,
    year,
    hail_days,
    wind_exposure_index,
    freezing_days,
    dry_summer_index,
    wildfire_index,
    rainfall_mm,
    mean_temperature_c
FROM public.weather;