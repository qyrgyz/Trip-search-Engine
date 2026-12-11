CREATE TYPE companion_type AS ENUM (
    'solo',
    'couple',
    'family_young_kids',
    'family_teens',
    'friends_group',
    'seniors'
);

CREATE TABLE destination_suitability (
    destination_id    UUID NOT NULL REFERENCES destinations (id) ON DELETE CASCADE,
    companion_type    companion_type NOT NULL,
    suitability_score SMALLINT NOT NULL CHECK (suitability_score BETWEEN 0 AND 100),
    highlights        TEXT[] NOT NULL DEFAULT '{}',
    PRIMARY KEY (destination_id, companion_type)
);
