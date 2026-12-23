# Game mechanics

Read from the code. Random bytes run from 0 to 255.

## Scoring

| Item | Points |
|---|---|
| Each survivor | 500 good, 400 fair, 300 poor, 200 very poor health |
| Wagon | 50 |
| Ox | 4 |
| Spare part | 2 |
| Set of clothing | 2 |
| 50 bullets | 1 |
| 25 pounds of food | 1 |
| $5 | 1 |

The total is multiplied for the occupation. Ratings change at 3,001 and
6,001 points.

## Shopping

Matt charges $40 a yoke, $10 per set of clothing, $2 per box of 20 bullets,
$0.20 per pound of food, $10 per part. Limits: 20 oxen, 99 sets of clothing,
99 boxes, 3 of each part, 2,000 pounds of food. Forts charge more
(`FortPriceTable`).

## Miles per day

1. Pace: steady 20, strenuous 30, grueling 40.
2. Mountains: half.
3. Fewer than 5 oxen: x (oxen x 10) / 40, less a penalty when `baseSpeed` is set.
4. Someone injured: x 9/10.
5. Snow: x 3/4, or x 1/4 and three days lost.
6. At most 40.

**Bug:** the snow depth limits should have been 120,000, 240,000 and 300,000
but only their low 16 bits are compared (54,464, 43,392, 37,856). The order is
upside down as a result, and the middle step (half speed) can never happen.
The full values are inferred from how the leftovers fit round numbers.

## Health

`healthPoints` is worked out from zero every day (`UpdateHealth`), from 0 (best)
to 250: temperature against clothing, rations (0/2/4, or a hunger table when the
food is gone), pace (0/2/4/6), one point for each sick and each injured person,
then a factor for cold (`HealthColdFactor`). Up to 35 is good, 66 fair, 105 poor,
above that very poor.

Outside good health there is a daily chance of a death or illness, taken from a
table by health class and by how many days it has been going on (`CheckDeath`).

## Rivers

Depth is counted in hundredths of a foot.

| Way | Result |
|---|---|
| Ford | under 2.5 ft fine unless the bottom is muddy or rough; under 5 ft goods get wet; deeper is worse |
| Caulk | under 1.5 ft too shallow; from 2.5 ft 52 in 256 to tip; from 5 ft 103 in 256 |
| Ferry | $5.00; from 4.5 ft 13 in 256 for an accident |

Caulking costs a day. With fewer than two people left, tipping never happens.

## Hunting

30 seconds; at most 100 pounds can be carried back.

## Other prices

Shoshoni guide: 2 sets of clothing. Barlow Toll Road: $8.50.
