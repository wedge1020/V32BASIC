' CATCH.BAS - sound and saves: catch the falling coins; the memory card keeps the best score
'$TITLE: 'V32BASIC catch'
'$VERSION: '1.0'
'$SAVEID: 'V32BASIC catch'
CONST SHEET = TEXTURE("gfx/sheet.png")     ' the square is the basket, the ball a coin
CONST COIN = SOUNDFILE("sfx/coin.wav")     ' 16-bit 44100 Hz WAV files
CONST THUD = SOUNDFILE("sfx/jump.wav")
SPRITEDEF 1, SHEET, (0, 0)-(31, 31), (16, 16)
SPRITEDEF 2, SHEET, (32, 0)-(63, 31), (16, 16)

card = CARDSTATE                           ' 0 none, 1 ours, 2 blank, 3 another game's
IF FILEEXISTS("best") THEN LOADDATA "best", best, games

RANDOMIZE 11
px = 320: cx = 60 + RND * 520: cy = -16: speed = 4
score = 0: lives = 3
COLOR 15, RGB(10, 20, 60)
DO
    CLS
    IF PAD(0) AND px > 16 THEN px = px - 6
    IF PAD(1) AND px < 624 THEN px = px + 6
    cy = cy + speed
    IF cy > 314 AND cy < 346 AND ABS(cx - px) < 30 THEN
        score = score + 1
        PLAYSOUND COIN
        cy = -16: cx = 60 + RND * 520: speed = speed + .25
    ELSEIF cy > 376 THEN
        lives = lives - 1
        PLAYSOUND THUD, , , .5                 ' half speed: a low thud
        cy = -16: cx = 60 + RND * 520
    END IF
    SPRITE 2, (cx, cy), .75
    SPRITE 1, (px, 330)
    LOCATE 1, 1: PRINT "Score:"; score; "  Lives:"; lives; "  Best:"; best
    VSYNC
LOOP UNTIL lives = 0 OR PAD(10)

CLS
PRINT "Game over. Score:"; score
games = games + 1
SELECT CASE card
CASE 1, 2
    IF score > best THEN best = score: PRINT "A new best score!"
    SAVEDATA "best", best, games
    PRINT "Saved: best"; best; "after"; games; "games"
CASE 0
    PRINT "No memory card, so the best score is not kept"
CASE 3
    PRINT "This memory card belongs to another game"
END SELECT
END
