CREATE TABLE destinations (
    id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name                TEXT NOT NULL,
    country             TEXT NOT NULL,
    city                TEXT NOT NULL,
    coordinates         GEOGRAPHY(Point, 4326) NOT NULL,
    base_daily_cost_eur INT NOT NULL CHECK (base_daily_cost_eur >= 0),
    tags                TEXT[] NOT NULL DEFAULT '{}',
    metadata            JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX destinations_coordinates_gist ON destinations USING GIST (coordinates);
