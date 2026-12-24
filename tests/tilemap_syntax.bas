' TILEMAP: how it is written, and where
TILEMAP ground "maps/level.tmx"
TILEMAP ground, maps
TILEMAP ground, "maps/level.tmx",
IF 1 THEN
    TILEMAP inside, "maps/level.tmx"
END IF
IF 1 THEN TILEMAP inline, "maps/level.tmx"
SUB s
    TILEMAP insub, "maps/level.tmx"
END SUB
