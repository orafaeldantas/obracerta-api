CREATE TABLE constructions (
    id                  UUID         PRIMARY KEY,
    name                VARCHAR(120) NOT NULL,
    postal_code         VARCHAR(8)   NOT NULL,
    street              VARCHAR(150) NOT NULL,
    number              VARCHAR(10)  NOT NULL,
    complement          VARCHAR(60),
    district            VARCHAR(80)  NOT NULL,
    city                VARCHAR(80)  NOT NULL,
    state               VARCHAR(2)   NOT NULL,
    planned_start_date  DATE         NOT NULL,
    planned_end_date    DATE         NOT NULL,
    status              VARCHAR(20)  NOT NULL,
    created_at          TIMESTAMPTZ  NOT NULL,

    CONSTRAINT ck_constructions_name_not_blank       CHECK (btrim(name) <> ''),
    CONSTRAINT ck_constructions_street_not_blank     CHECK (btrim(street) <> ''),
    CONSTRAINT ck_constructions_number_not_blank     CHECK (btrim(number) <> ''),
    CONSTRAINT ck_constructions_complement_not_blank CHECK (complement IS NULL OR btrim(complement) <> ''),
    CONSTRAINT ck_constructions_district_not_blank   CHECK (btrim(district) <> ''),
    CONSTRAINT ck_constructions_city_not_blank       CHECK (btrim(city) <> ''),
    CONSTRAINT ck_constructions_postal_code_format   CHECK (postal_code ~ '^[0-9]{8}$'),
    CONSTRAINT ck_constructions_state CHECK (state IN (
        'AC', 'AL', 'AP', 'AM', 'BA', 'CE', 'DF', 'ES', 'GO', 'MA', 'MT', 'MS', 'MG', 'PA',
        'PB', 'PR', 'PE', 'PI', 'RJ', 'RN', 'RS', 'RO', 'RR', 'SC', 'SP', 'SE', 'TO'
    )),
    CONSTRAINT ck_constructions_planned_dates        CHECK (planned_end_date >= planned_start_date),
    CONSTRAINT ck_constructions_status CHECK (status IN ('PLANNED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED'))
);
