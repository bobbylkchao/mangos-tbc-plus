ALTER TABLE db_version CHANGE COLUMN required_s2496_01_mangos_progression required_s2497_01_mangos_progression_phase_creatures bit;

-- Restore original outdoor Blackrock and Dark Iron respawn times.
-- These rows were previously overwritten and must not stay on the temporary timers.
UPDATE creature SET spawntimesecsmin=90, spawntimesecsmax=180 WHERE guid=248 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=249 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=250 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=251 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=518 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=615 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=685 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=942 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=2120 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3268 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3269 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3272 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3275 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3276 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3277 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3278 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3279 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3330 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3331 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3332 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3333 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3334 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3335 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3336 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3337 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3338 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3339 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3340 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3341 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=3342 AND map=0;
UPDATE creature SET spawntimesecsmin=172800, spawntimesecsmax=259200 WHERE guid=3755 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=4604 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=4605 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=4606 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=4607 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=4608 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=4609 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=4618 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=4620 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=4998 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=4999 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=5105 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=5106 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=5107 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=5108 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=5109 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=5110 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=5111 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=5112 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=5113 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=5165 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=5171 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5214 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5215 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5216 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5217 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5218 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5219 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5263 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5264 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5265 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5266 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5267 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5268 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5269 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5270 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5284 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5286 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5349 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5350 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5351 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5352 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5366 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5368 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5369 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5370 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5446 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5450 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5452 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5453 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5458 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5459 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5460 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5461 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5462 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5463 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5465 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5467 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5470 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5471 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5472 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5491 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5492 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5493 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5504 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5517 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5521 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5525 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5540 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5541 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5554 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5558 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5559 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5560 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5562 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5564 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5608 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5687 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5714 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5753 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5755 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5756 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5757 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5777 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5819 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5821 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5822 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5823 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5824 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5834 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5846 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=5855 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6230 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6231 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6232 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6235 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6236 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6237 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6238 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6239 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6241 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6247 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=6288 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=6726 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=6733 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=6736 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=600 WHERE guid=6737 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=600 WHERE guid=6738 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=6753 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6765 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6766 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6768 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6775 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6776 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6780 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6786 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6788 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6792 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6793 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6795 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6798 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6799 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6802 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6804 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6805 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6806 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6807 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6808 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6809 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6810 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6812 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6813 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6814 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6816 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6817 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6820 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6824 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6826 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6827 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6828 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=6829 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6830 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6831 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6832 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6833 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6834 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6835 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6837 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=6840 AND map=0;
UPDATE creature SET spawntimesecsmin=500, spawntimesecsmax=500 WHERE guid=6842 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=6921 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=6932 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7026 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7027 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7028 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7030 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7032 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7034 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7035 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7045 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7046 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7047 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7048 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7049 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7050 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7051 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7052 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7053 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7054 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=7064 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=7065 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7066 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7067 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=7068 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=7069 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7070 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=7071 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7072 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7073 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7074 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7075 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7076 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7078 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7084 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7085 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7086 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7087 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7088 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7130 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7131 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7133 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7134 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7139 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7140 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7141 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7142 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7143 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7163 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7164 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7165 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=7166 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=7167 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7168 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7186 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7188 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7190 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=7202 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7214 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7215 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7216 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7217 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7218 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7219 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7220 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7221 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7222 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7223 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7224 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7225 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7226 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7227 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7228 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7400 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7458 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7483 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7655 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=7685 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7688 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=600 WHERE guid=7690 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7695 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7696 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7697 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7698 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7699 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7700 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=7714 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=7718 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7725 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7726 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7727 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7728 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7729 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7730 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7731 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7732 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7733 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7734 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7735 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7736 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7737 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7738 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7743 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7764 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7769 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7772 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7800 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7802 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7803 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7804 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7805 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7811 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7812 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7813 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7814 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7815 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7816 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7817 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7818 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7819 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7820 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7821 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7822 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7823 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7824 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7825 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=600 WHERE guid=7826 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7827 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7828 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7829 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=7830 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7831 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7832 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7833 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7978 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=7987 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=8025 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=8026 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=8027 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=8028 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=8029 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=8030 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=8031 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=8032 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=8033 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=8034 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=8041 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=8042 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=8168 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=8176 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=8177 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=8180 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=8183 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=8185 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=8186 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=8187 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=8188 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=8189 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=8190 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=8191 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=8192 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=600 WHERE guid=8193 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=600 WHERE guid=8194 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=8308 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=8310 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=8312 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=8861 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=8927 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=8933 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=8934 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9085 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9223 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9224 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9225 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9226 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=9228 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=1200 WHERE guid=9230 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9628 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9675 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9710 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9711 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9712 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9746 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9747 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9748 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9749 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9750 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9753 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9958 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9959 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9960 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9964 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=9965 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10000 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10001 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10002 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10016 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10018 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10022 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10023 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10025 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10040 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10045 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10138 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10158 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10159 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10167 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10173 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10193 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10250 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10257 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10262 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10266 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10310 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10311 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10312 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10317 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10318 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10342 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10483 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10484 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10485 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10487 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10488 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10489 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10546 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10549 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10550 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10578 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10583 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10585 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10586 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10588 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10589 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10590 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10593 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10594 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10595 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10596 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10597 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10606 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10615 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10616 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10617 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10621 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10625 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10629 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10638 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10647 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10649 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10847 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=10848 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=11000 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=11001 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=11002 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=11003 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=11004 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=11005 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=11006 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=11191 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=11192 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=11195 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=11196 AND map=0;
UPDATE creature SET spawntimesecsmin=400, spawntimesecsmax=400 WHERE guid=11935 AND map=0;
UPDATE creature SET spawntimesecsmin=400, spawntimesecsmax=400 WHERE guid=11958 AND map=0;
UPDATE creature SET spawntimesecsmin=400, spawntimesecsmax=400 WHERE guid=11959 AND map=0;
UPDATE creature SET spawntimesecsmin=400, spawntimesecsmax=400 WHERE guid=11960 AND map=0;
UPDATE creature SET spawntimesecsmin=400, spawntimesecsmax=400 WHERE guid=11961 AND map=0;
UPDATE creature SET spawntimesecsmin=400, spawntimesecsmax=400 WHERE guid=11962 AND map=0;
UPDATE creature SET spawntimesecsmin=400, spawntimesecsmax=400 WHERE guid=12039 AND map=0;
UPDATE creature SET spawntimesecsmin=400, spawntimesecsmax=400 WHERE guid=12042 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=16470 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17087 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17316 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17317 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17321 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17322 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17323 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17324 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17325 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17333 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17334 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17335 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17337 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17562 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17564 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17565 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17572 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17573 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17574 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17575 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17576 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17578 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17871 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17872 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17873 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17875 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17876 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17878 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17879 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17903 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17913 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17958 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=17972 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=18374 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=600 WHERE guid=18382 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=600 WHERE guid=18383 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=18388 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=600 WHERE guid=18389 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=18394 AND map=0;
UPDATE creature SET spawntimesecsmin=600, spawntimesecsmax=600 WHERE guid=18397 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=18435 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=18440 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=18442 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=18443 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=18445 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=18451 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=18452 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=18453 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=18454 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=18456 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=20707 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=20713 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=28331 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=28332 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=28459 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=31824 AND map=0;
UPDATE creature SET spawntimesecsmin=37800, spawntimesecsmax=57600 WHERE guid=69114 AND map=0;
UPDATE creature SET spawntimesecsmin=75600, spawntimesecsmax=115200 WHERE guid=69115 AND map=0;
UPDATE creature SET spawntimesecsmin=37800, spawntimesecsmax=57600 WHERE guid=69116 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=86603 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=89425 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=89426 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=89427 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=89428 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=89429 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=89430 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=89431 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=89433 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=89434 AND map=0;
UPDATE creature SET spawntimesecsmin=180, spawntimesecsmax=180 WHERE guid=89435 AND map=0;
UPDATE creature SET spawntimesecsmin=37800, spawntimesecsmax=57600 WHERE guid=98503 AND map=0;
UPDATE creature SET spawntimesecsmin=37800, spawntimesecsmax=57600 WHERE guid=98504 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98617 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98618 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98619 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98620 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98621 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98622 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98623 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98624 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98625 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98626 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98627 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98628 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98629 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98630 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98631 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98632 AND map=0;
UPDATE creature SET spawntimesecsmin=37800, spawntimesecsmax=57600 WHERE guid=98633 AND map=0;
UPDATE creature SET spawntimesecsmin=37800, spawntimesecsmax=57600 WHERE guid=98634 AND map=0;
UPDATE creature SET spawntimesecsmin=37800, spawntimesecsmax=57600 WHERE guid=98635 AND map=0;
UPDATE creature SET spawntimesecsmin=37800, spawntimesecsmax=57600 WHERE guid=98636 AND map=0;
UPDATE creature SET spawntimesecsmin=37800, spawntimesecsmax=57600 WHERE guid=98637 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98781 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98782 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98783 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98878 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98879 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98880 AND map=0;
UPDATE creature SET spawntimesecsmin=18000, spawntimesecsmax=28800 WHERE guid=98881 AND map=0;
UPDATE creature SET spawntimesecsmin=300, spawntimesecsmax=300 WHERE guid=101460 AND map=0;
UPDATE creature SET spawntimesecsmin=5, spawntimesecsmax=5 WHERE guid=180828 AND map=0;
UPDATE creature SET spawntimesecsmin=5, spawntimesecsmax=5 WHERE guid=180829 AND map=0;

-- Dedicated phase creatures. Only the current phase entries are spawned by the core.
DELETE FROM creature WHERE id BETWEEN 910010 AND 910014;
DELETE FROM creature_template WHERE Entry BETWEEN 910010 AND 910014;

DROP TEMPORARY TABLE IF EXISTS tmp_phase_creature;
CREATE TEMPORARY TABLE tmp_phase_creature LIKE creature_template;
DELETE FROM tmp_phase_creature;
INSERT INTO tmp_phase_creature SELECT * FROM creature_template WHERE Entry=7025;
UPDATE tmp_phase_creature SET Entry=910010, Name='Phase Blackrock', SubName='Phase 1', MinLevel=60, MaxLevel=60, DisplayIdProbability1=100, LootId=0, PickpocketLootId=0, SkinningLootId=0, KillCredit1=0, KillCredit2=0, MinLootGold=0, MaxLootGold=0, NpcFlags=0, ScriptName='';
INSERT INTO creature_template SELECT * FROM tmp_phase_creature;
DELETE FROM tmp_phase_creature;
INSERT INTO tmp_phase_creature SELECT * FROM creature_template WHERE Entry=8566;
UPDATE tmp_phase_creature SET Entry=910011, Name='Phase Dark Iron', SubName='Phase 1', MinLevel=60, MaxLevel=60, DisplayIdProbability1=100, LootId=0, PickpocketLootId=0, SkinningLootId=0, KillCredit1=0, KillCredit2=0, MinLootGold=0, MaxLootGold=0, NpcFlags=0, ScriptName='';
INSERT INTO creature_template SELECT * FROM tmp_phase_creature;
DELETE FROM tmp_phase_creature;
INSERT INTO tmp_phase_creature SELECT * FROM creature_template WHERE Entry=7041;
UPDATE tmp_phase_creature SET Entry=910012, Name='Phase Dragon', SubName='Phase 2', MinLevel=60, MaxLevel=60, DisplayIdProbability1=100, LootId=0, PickpocketLootId=0, SkinningLootId=0, KillCredit1=0, KillCredit2=0, MinLootGold=0, MaxLootGold=0, NpcFlags=0, ScriptName='';
INSERT INTO creature_template SELECT * FROM tmp_phase_creature;
DELETE FROM tmp_phase_creature;
INSERT INTO tmp_phase_creature SELECT * FROM creature_template WHERE Entry=1789;
UPDATE tmp_phase_creature SET Entry=910013, Name='Phase Scourge', SubName='Phase 4', MinLevel=60, MaxLevel=60, DisplayIdProbability1=100, LootId=0, PickpocketLootId=0, SkinningLootId=0, KillCredit1=0, KillCredit2=0, MinLootGold=0, MaxLootGold=0, NpcFlags=0, ScriptName='';
INSERT INTO creature_template SELECT * FROM tmp_phase_creature;
DELETE FROM tmp_phase_creature;
INSERT INTO tmp_phase_creature SELECT * FROM creature_template WHERE Entry=8718;
UPDATE tmp_phase_creature SET Entry=910014, Name='Phase Demon', SubName='Phase 5', MinLevel=60, MaxLevel=60, DisplayIdProbability1=100, LootId=0, PickpocketLootId=0, SkinningLootId=0, KillCredit1=0, KillCredit2=0, MinLootGold=0, MaxLootGold=0, NpcFlags=0, ScriptName='';
INSERT INTO creature_template SELECT * FROM tmp_phase_creature;
DROP TEMPORARY TABLE IF EXISTS tmp_phase_creature;

INSERT INTO creature (guid, id, map, spawnMask, position_x, position_y, position_z, orientation, spawntimesecsmin, spawntimesecsmax, spawndist, MovementType) VALUES
(5900001, 910010, 0, 1, -8098.75, -1883.91, 133.389, 1.406, 2000, 2100, 5, 1),
(5900002, 910010, 0, 1, -8109.45, -1397.99, 132.351, 4.716, 2000, 2100, 5, 1),
(5900003, 910010, 0, 1, -8140.58, -1702.07, 134.998, 1.725, 2000, 2100, 5, 1),
(5900004, 910010, 0, 1, -8154.26, -1587.64, 133.553, 2.547, 2000, 2100, 5, 1),
(5900005, 910010, 0, 1, -8094.66, -1504.88, 133.178, 0.489, 2000, 2100, 5, 1),
(5900006, 910010, 0, 1, -8085.12, -1896.45, 182.643, 3.82, 2000, 2100, 5, 1),
(5900007, 910010, 0, 1, -7666.89, -1438.26, 140.752, 2.385, 2000, 2100, 5, 1),
(5900008, 910010, 0, 1, -7707.27, -1416.5, 140.797, 0.684, 2000, 2100, 5, 1),
(5900009, 910010, 0, 1, -8089.8, -1770.2, 133.044, 1.02, 2000, 2100, 5, 1),
(5900010, 910010, 0, 1, -8085.52, -1768.89, 133.169, 4.326, 2000, 2100, 5, 1),
(5900011, 910010, 0, 1, -8105.85, -1420.07, 132.91, 5.348, 2000, 2100, 5, 1),
(5900012, 910010, 0, 1, -8114.61, -1493.14, 133.023, 4.697, 2000, 2100, 5, 1),
(5900013, 910010, 0, 1, -8074.46, -1902.93, 134.243, 4.849, 2000, 2100, 5, 1),
(5900014, 910010, 0, 1, -8090.87, -1879.81, 147.961, 5.777, 2000, 2100, 5, 1),
(5900015, 910010, 0, 1, -8230.47, -1739.39, 148.666, 0.105, 2000, 2100, 5, 1),
(5900016, 910010, 0, 1, -7599.22, -768.992, 190.921, 4.363, 2000, 2100, 5, 1),
(5900017, 910010, 0, 1, -7616.51, -770.726, 190.877, 5.568, 2000, 2100, 5, 1),
(5900018, 910010, 0, 1, -7616.57, -785.899, 190.854, 0.541, 2000, 2100, 5, 1),
(5900019, 910010, 0, 1, -7589.33, -775.941, 190.968, 3.159, 2000, 2100, 5, 1),
(5900020, 910010, 0, 1, -7599.77, -788.267, 190.905, 1.867, 2000, 2100, 5, 1),
(5900021, 910010, 0, 1, -7568.95, -1308.86, 245.537, 4.263, 2000, 2100, 5, 1),
(5900022, 910010, 0, 1, -7545, -1306.34, 250.251, 0.662, 2000, 2100, 5, 1),
(5900023, 910010, 0, 1, -7530.65, -1274.3, 250.552, 5.027, 2000, 2100, 5, 1),
(5900024, 910010, 0, 1, -7545.88, -1241.13, 285.441, 2.583, 2000, 2100, 5, 1),
(5900025, 910010, 0, 1, -7550.02, -1301.98, 249.36, 0.904, 2000, 2100, 5, 1),
(5900026, 910010, 0, 1, -7566.05, -1324.04, 245.618, 2.723, 2000, 2100, 5, 1),
(5900027, 910010, 0, 1, -7572.59, -1285.42, 278.27, 1.222, 2000, 2100, 5, 1),
(5900028, 910010, 0, 1, -7581.46, -1284.79, 245.394, 2.775, 2000, 2100, 5, 1),
(5900029, 910010, 0, 1, -7580.25, -1238.87, 284.846, 5.166, 2000, 2100, 5, 1),
(5900030, 910010, 0, 1, -7651.13, -1222, 287.74, 5.969, 2000, 2100, 5, 1),
(5900031, 910010, 0, 1, -7648.35, -1226.21, 287.671, 5.637, 2000, 2100, 5, 1),
(5900032, 910010, 0, 1, -7574.5, -1242.92, 284.846, 4.538, 2000, 2100, 5, 1),
(5900033, 910010, 0, 1, -7528.29, -1277.22, 250.551, 2.478, 2000, 2100, 5, 1),
(5900034, 910010, 0, 1, -7548.64, -1237.48, 285.404, 5.376, 2000, 2100, 5, 1),
(5900035, 910010, 0, 1, -7570.09, -1313.32, 245.617, 6.248, 2000, 2100, 5, 1),
(5900036, 910010, 0, 1, -7575.89, -1285.52, 245.605, 3.124, 2000, 2100, 5, 1),
(5900037, 910010, 0, 1, -7571.96, -1282.02, 278.272, 4.66, 2000, 2100, 5, 1),
(5900038, 910010, 0, 1, -7536.21, -1274.36, 273.235, 5.55, 2000, 2100, 5, 1),
(5900039, 910010, 0, 1, -7539.94, -1277.98, 273.24, 0.367, 2000, 2100, 5, 1),
(5900040, 910010, 0, 1, -8095.75, -1873.91, 133.389, 1.406, 2000, 2100, 5, 1),
(5900041, 910010, 0, 1, -8106.45, -1400.49, 132.351, 4.716, 2000, 2100, 5, 1),
(5900042, 910010, 0, 1, -8137.58, -1704.57, 134.998, 1.725, 2000, 2100, 5, 1),
(5900043, 910010, 0, 1, -8151.26, -1590.14, 133.553, 2.547, 2000, 2100, 5, 1),
(5900044, 910010, 0, 1, -8091.66, -1507.38, 133.178, 0.489, 2000, 2100, 5, 1),
(5900045, 910010, 0, 1, -8082.12, -1886.45, 182.643, 3.82, 2000, 2100, 5, 1),
(5900046, 910010, 0, 1, -7663.89, -1440.76, 140.752, 2.385, 2000, 2100, 5, 1),
(5900047, 910010, 0, 1, -7704.27, -1419, 140.797, 0.684, 2000, 2100, 5, 1),
(5900048, 910010, 0, 1, -8086.8, -1772.7, 133.044, 1.02, 2000, 2100, 5, 1),
(5900049, 910010, 0, 1, -8082.52, -1771.39, 133.169, 4.326, 2000, 2100, 5, 1),
(5900050, 910010, 0, 1, -8102.85, -1410.07, 132.91, 5.348, 2000, 2100, 5, 1),
(5900051, 910010, 0, 1, -8111.61, -1495.64, 133.023, 4.697, 2000, 2100, 5, 1),
(5900052, 910010, 0, 1, -8071.46, -1905.43, 134.243, 4.849, 2000, 2100, 5, 1),
(5900053, 910010, 0, 1, -8087.87, -1882.31, 147.961, 5.777, 2000, 2100, 5, 1),
(5900054, 910010, 0, 1, -8227.47, -1741.89, 148.666, 0.105, 2000, 2100, 5, 1),
(5900055, 910010, 0, 1, -7596.22, -758.992, 190.921, 4.363, 2000, 2100, 5, 1),
(5900056, 910010, 0, 1, -7613.51, -773.226, 190.877, 5.568, 2000, 2100, 5, 1),
(5900057, 910010, 0, 1, -7613.57, -788.399, 190.854, 0.541, 2000, 2100, 5, 1),
(5900058, 910010, 0, 1, -7586.33, -778.441, 190.968, 3.159, 2000, 2100, 5, 1),
(5900059, 910010, 0, 1, -7596.77, -790.767, 190.905, 1.867, 2000, 2100, 5, 1),
(5900060, 910010, 0, 1, -7565.95, -1298.86, 245.537, 4.263, 2000, 2100, 5, 1),
(5900061, 910011, 0, 1, -6864.710, -1286.88, 242.891, 1.812, 2000, 2100, 5, 1),
(5900062, 910011, 0, 1, -6832.02, -1230.82, 240.263, 3.168, 2000, 2100, 5, 1),
(5900063, 910011, 0, 1, -6814.91, -1215.62, 240.036, 1.015, 2000, 2100, 5, 1),
(5900064, 910011, 0, 1, -6834.51, -1161.29, 241.167, 1.705, 2000, 2100, 5, 1),
(5900065, 910011, 0, 1, -6859.97, -1169.06, 240.303, 1.814, 2000, 2100, 5, 1),
(5900066, 910011, 0, 1, -7862.09, -2204.17, 133.439, 3.532, 2000, 2100, 5, 1),
(5900067, 910011, 0, 1, -7851.8, -2194.07, 133.189, 4.549, 2000, 2100, 5, 1),
(5900068, 910011, 0, 1, -7781.22, -2302.36, 134.439, 5.95, 2000, 2100, 5, 1),
(5900069, 910011, 0, 1, -7785.15, -2111.88, 133.473, 2.161, 2000, 2100, 5, 1),
(5900070, 910011, 0, 1, -7734.41, -2341.71, 136.35, 1.909, 2000, 2100, 5, 1),
(5900071, 910011, 0, 1, -7735.74, -2123.82, 133.473, 5.95, 2000, 2100, 5, 1),
(5900072, 910011, 0, 1, -7747.8, -1891.73, 133.564, 0.34, 2000, 2100, 5, 1),
(5900073, 910011, 0, 1, -7738.63, -1914, 133.564, 4.679, 2000, 2100, 5, 1),
(5900074, 910011, 0, 1, -7815.5, -2203.96, 133.564, 4.547, 2000, 2100, 5, 1),
(5900075, 910011, 0, 1, -7889.7, -2201.82, 133.507, 0.13, 2000, 2100, 5, 1),
(5900076, 910011, 0, 1, -7838.03, -2186.88, 133.439, 4.911, 2000, 2100, 5, 1),
(5900077, 910011, 0, 1, -7846.21, -2059.13, 136.276, 0.132, 2000, 2100, 5, 1),
(5900078, 910011, 0, 1, -7748.72, -2061.73, 133.564, 3.051, 2000, 2100, 5, 1),
(5900079, 910011, 0, 1, -7810.53, -1845.39, 133.627, 0.02, 2000, 2100, 5, 1),
(5900080, 910011, 0, 1, -7825.94, -2133.96, 134.546, 3.855, 2000, 2100, 5, 1),
(5900081, 910011, 0, 1, -7760.63, -2246.76, 133.567, 3.718, 2000, 2100, 5, 1),
(5900082, 910011, 0, 1, -7817.13, -2089.27, 133.466, 1.55, 2000, 2100, 5, 1),
(5900083, 910011, 0, 1, -7786.35, -2277.33, 136.814, 2.885, 2000, 2100, 5, 1),
(5900084, 910011, 0, 1, -7816.84, -2070.16, 133.466, 1.55, 2000, 2100, 5, 1),
(5900085, 910011, 0, 1, -7735.3, -2214.71, 133.581, 4.416, 2000, 2100, 5, 1),
(5900086, 910011, 0, 1, -7740.65, -2201.21, 133.564, 3.99, 2000, 2100, 5, 1),
(5900087, 910011, 0, 1, -7710.19, -2107.78, 133.442, 0.582, 2000, 2100, 5, 1),
(5900088, 910011, 0, 1, -7815.29, -2222.72, 133.559, 6.193, 2000, 2100, 5, 1),
(5900089, 910011, 0, 1, -7727.33, -1863.4, 133.899, 5.595, 2000, 2100, 5, 1),
(5900090, 910011, 0, 1, -7703.46, -1928.75, 136.564, 0.87, 2000, 2100, 5, 1),
(5900091, 910011, 0, 1, -7766.07, -2011.65, 134.175, 4.71, 2000, 2100, 5, 1),
(5900092, 910011, 0, 1, -7711.49, -2051.64, 133.439, 3.075, 2000, 2100, 5, 1),
(5900093, 910011, 0, 1, -7774.58, -1974.06, 135.969, 4.02, 2000, 2100, 5, 1),
(5900094, 910011, 0, 1, -7817.92, -1895.75, 135.187, 4.905, 2000, 2100, 5, 1),
(5900095, 910011, 0, 1, -7690.34, -1916.38, 135.914, 5.111, 2000, 2100, 5, 1),
(5900096, 910011, 0, 1, -7841.96, -2160.29, 133.538, 3.971, 2000, 2100, 5, 1),
(5900097, 910011, 0, 1, -7866.81, -2049.92, 132.04, 0.845, 2000, 2100, 5, 1),
(5900098, 910011, 0, 1, -7774.19, -1804.87, 132.168, 2.238, 2000, 2100, 5, 1),
(5900099, 910011, 0, 1, -7763.35, -2266.06, 134.875, 1.041, 2000, 2100, 5, 1),
(5900100, 910011, 0, 1, -7719.03, -2050.32, 133.439, 4.885, 2000, 2100, 5, 1),
(5900101, 910011, 0, 1, -6958.71, -1499.57, 242.019, 0, 2000, 2100, 5, 1),
(5900102, 910011, 0, 1, -6868.32, -1077.47, 240.078, 4.909, 2000, 2100, 5, 1),
(5900103, 910011, 0, 1, -6921.87, -1051.08, 240.125, 1.23, 2000, 2100, 5, 1),
(5900104, 910011, 0, 1, -7019.15, -1281.01, 258.441, 4.765, 2000, 2100, 5, 1),
(5900105, 910011, 0, 1, -6632.48, -1228.76, 209.839, 2.977, 2000, 2100, 5, 1),
(5900106, 910011, 0, 1, -6928.49, -1438.64, 240.097, 0, 2000, 2100, 5, 1),
(5900107, 910011, 0, 1, -6969.01, -1483.97, 241.75, 1.029, 2000, 2100, 5, 1),
(5900108, 910011, 0, 1, -7000.47, -1151.25, 241.782, 5.752, 2000, 2100, 5, 1),
(5900109, 910011, 0, 1, -7020, -1104.76, 240.183, 2.221, 2000, 2100, 5, 1),
(5900110, 910011, 0, 1, -6912.08, -1042.83, 240.125, 1.638, 2000, 2100, 5, 1),
(5900111, 910011, 0, 1, -6892.37, -1068.49, 240.138, 5.125, 2000, 2100, 5, 1),
(5900112, 910011, 0, 1, -6970.51, -1505.92, 242.747, 3.334, 2000, 2100, 5, 1),
(5900113, 910011, 0, 1, -6967.87, -1517.71, 245.622, 5.355, 2000, 2100, 5, 1),
(5900114, 910011, 0, 1, -6902.53, -1091.15, 256.74, 0.942, 2000, 2100, 5, 1),
(5900115, 910011, 0, 1, -7032.06, -1271.29, 242.055, 1.385, 2000, 2100, 5, 1),
(5900116, 910011, 0, 1, -7026.76, -1281.01, 242.328, 0.892, 2000, 2100, 5, 1),
(5900117, 910011, 0, 1, -6991.07, -1147.11, 257.58, 1.414, 2000, 2100, 5, 1),
(5900118, 910011, 0, 1, -6927.85, -1419.82, 256.156, 4.852, 2000, 2100, 5, 1),
(5900119, 910011, 0, 1, -7023.993, -1711.35, 241.75, 6.266, 2000, 2100, 5, 1),
(5900120, 910011, 0, 1, -6999.412, -1738.538, 234.223, 0, 2000, 2100, 5, 1),
(5900121, 910012, 0, 1, -7540.740, -2814.85, 151.904, 1.118, 2200, 2400, 5, 1),
(5900122, 910012, 0, 1, -8047.72, -2919.24, 134.439, 4.004, 2200, 2400, 5, 1),
(5900123, 910012, 0, 1, -8210.36, -1916.62, 142.682, 1.763, 2200, 2400, 5, 1),
(5900124, 910012, 0, 1, -8087.07, -2914.97, 134.283, 2.744, 2200, 2400, 5, 1),
(5900125, 910012, 0, 1, -8150.19, -2979.48, 137.458, 3.531, 2200, 2400, 5, 1),
(5900126, 910012, 0, 1, -8108.08, -3021.08, 134.546, 0.003, 2200, 2400, 5, 1),
(5900127, 910012, 0, 1, -8093.19, -2969.64, 135.001, 2.24, 2200, 2400, 5, 1),
(5900128, 910012, 0, 1, -8283.42, -1909.95, 141.512, 1.642, 2200, 2400, 5, 1),
(5900129, 910012, 0, 1, -7738.75, -2855.96, 133.457, 1.952, 2200, 2400, 5, 1),
(5900130, 910012, 0, 1, -7580.55, -2809.06, 134.333, 0.129, 2200, 2400, 5, 1),
(5900131, 910012, 0, 1, -8247.72, -2484.46, 150.727, 5.578, 2200, 2400, 5, 1),
(5900132, 910012, 0, 1, -7777.54, -2918.37, 131.943, 6.003, 2200, 2400, 5, 1),
(5900133, 910012, 0, 1, -7713.38, -2820.81, 145.161, 6.11, 2200, 2400, 5, 1),
(5900134, 910012, 0, 1, -8286.28, -1970.81, 145.301, 2.195, 2200, 2400, 5, 1),
(5900135, 910012, 0, 1, -7546.91, -2673.87, 135.888, 1.322, 2200, 2400, 5, 1),
(5900136, 910012, 0, 1, -7756.19, -2921.65, 131.693, 3.053, 2200, 2400, 5, 1),
(5900137, 910012, 0, 1, -7803.91, -2823.66, 133.564, 5.967, 2200, 2400, 5, 1),
(5900138, 910012, 0, 1, -8226.74, -1935.12, 144.33, 3.089, 2200, 2400, 5, 1),
(5900139, 910012, 0, 1, -7585.57, -2712, 134.192, 4.052, 2200, 2400, 5, 1),
(5900140, 910012, 0, 1, -7558.26, -2763.33, 135.802, 0.85, 2200, 2400, 5, 1),
(5900141, 910012, 0, 1, -8229.13, -2531.21, 138.866, 5.411, 2200, 2400, 5, 1),
(5900142, 910012, 0, 1, -8209.39, -1956.08, 142.58, 0.118, 2200, 2400, 5, 1),
(5900143, 910012, 0, 1, -7758.67, -2852.92, 133.457, 0.373, 2200, 2400, 5, 1),
(5900144, 910012, 0, 1, -8010.03, -2947.3, 131.403, 2.074, 2200, 2400, 5, 1),
(5900145, 910012, 0, 1, -8076.6, -2979.09, 134.251, 2.572, 2200, 2400, 5, 1),
(5900146, 910012, 0, 1, -8064.97, -2960.6, 134.964, 4.976, 2200, 2400, 5, 1),
(5900147, 910012, 0, 1, -8119.01, -2945.75, 133.596, 2.887, 2200, 2400, 5, 1),
(5900148, 910012, 0, 1, -7552.41, -2726.92, 136.111, 2.161, 2200, 2400, 5, 1),
(5900149, 910012, 0, 1, -7552.16, -2745.51, 136.04, 4.796, 2200, 2400, 5, 1),
(5900150, 910012, 0, 1, -7586.87, -2741.88, 132.709, 2.806, 2200, 2400, 5, 1),
(5900151, 910012, 0, 1, -8241.24, -1956.23, 146.655, 0.189, 2200, 2400, 5, 1),
(5900152, 910012, 0, 1, -7720.13, -2881.82, 132.793, 2.539, 2200, 2400, 5, 1),
(5900153, 910012, 0, 1, -8247.27, -2513.37, 140.918, 3.754, 2200, 2400, 5, 1),
(5900154, 910012, 0, 1, -8235.67, -2528.94, 139.964, 0.78, 2200, 2400, 5, 1),
(5900155, 910012, 0, 1, -7762.02, -2866.43, 133.518, 5.315, 2200, 2400, 5, 1),
(5900156, 910012, 0, 1, -8214.43, -1983.39, 143.098, 1.517, 2200, 2400, 5, 1),
(5900157, 910012, 0, 1, -8241.96, -2549.98, 138.524, 4.01, 2200, 2400, 5, 1),
(5900158, 910012, 0, 1, -7807.43, -2855.24, 133.564, 1.348, 2200, 2400, 5, 1),
(5900159, 910012, 0, 1, -8372.6, -1273.78, 208.771, 0.578, 2200, 2400, 5, 1),
(5900160, 910012, 0, 1, -8181.05, -1175.39, 143.215, 4.582, 2200, 2400, 5, 1),
(5900161, 910012, 0, 1, -7955.94, -957.5, 133.423, 4.716, 2200, 2400, 5, 1),
(5900162, 910012, 0, 1, -8414.43, -1223.76, 196.795, 4.456, 2200, 2400, 5, 1),
(5900163, 910012, 0, 1, -8325.19, -1194.95, 183.799, 0.035, 2200, 2400, 5, 1),
(5900164, 910012, 0, 1, -7976.95, -1279.94, 133.456, 5.475, 2200, 2400, 5, 1),
(5900165, 910012, 0, 1, -8325.02, -1225.99, 188.097, 0.122, 2200, 2400, 5, 1),
(5900166, 910012, 0, 1, -8417.2, -1261.81, 211.804, 0.357, 2200, 2400, 5, 1),
(5900167, 910012, 0, 1, -7979.66, -859.867, 133.268, 6.113, 2200, 2400, 5, 1),
(5900168, 910012, 0, 1, -7909.1, -919.873, 136.472, 4.996, 2200, 2400, 5, 1),
(5900169, 910012, 0, 1, -8226.62, -1162.98, 142.639, 1.161, 2200, 2400, 5, 1),
(5900170, 910012, 0, 1, -7906.42, -872.084, 130.869, 1.55, 2200, 2400, 5, 1),
(5900171, 910012, 0, 1, -7975.36, -1328.79, 133.33, 2.841, 2200, 2400, 5, 1),
(5900172, 910012, 0, 1, -7985.26, -1316.29, 133.705, 2.367, 2200, 2400, 5, 1),
(5900173, 910012, 0, 1, -7952.66, -900.751, 131.266, 0.814, 2200, 2400, 5, 1),
(5900174, 910012, 0, 1, -7949.6, -1344.97, 134.1, 2.105, 2200, 2400, 5, 1),
(5900175, 910012, 0, 1, -8224.43, -1182.51, 142.674, 4.491, 2200, 2400, 5, 1),
(5900176, 910012, 0, 1, -8244.08, -1177.07, 143.775, 3.1, 2200, 2400, 5, 1),
(5900177, 910012, 0, 1, -8383.39, -1215.36, 187.901, 4.242, 2200, 2400, 5, 1),
(5900178, 910012, 0, 1, -8390.68, -1253.7, 206.481, 3.055, 2200, 2400, 5, 1),
(5900179, 910012, 0, 1, -7912.74, -847.265, 129.621, 2.1, 2200, 2400, 5, 1),
(5900180, 910012, 0, 1, -7933.66, -889.705, 130.835, 5.018, 2200, 2400, 5, 1),
(5900181, 910012, 0, 1, -8253.26, -1151.35, 146.409, 3.578, 2200, 2400, 5, 1),
(5900182, 910012, 0, 1, -8210.13, -1217.04, 142.682, 3.027, 2200, 2400, 5, 1),
(5900183, 910012, 0, 1, -8244.81, -1219.71, 142.813, 3.416, 2200, 2400, 5, 1),
(5900184, 910012, 0, 1, -7985.74, -1353.88, 132.611, 3.376, 2200, 2400, 5, 1),
(5900185, 910012, 0, 1, -8208.86, -1139.88, 143.389, 3.631, 2200, 2400, 5, 1),
(5900186, 910012, 0, 1, -7557.112, -2701.097, 135.422, 0, 2200, 2400, 5, 1),
(5900187, 910012, 0, 1, -8119.182, -3013.109, 134.711, 0, 2200, 2400, 5, 1),
(5900188, 910012, 0, 1, -8233.176, -2684.231, 135.232, 0, 2200, 2400, 5, 1),
(5900189, 910012, 0, 1, -8300.778, -1951.225, 144.831, 5.829, 2200, 2400, 5, 1),
(5900190, 910012, 0, 1, -8091.042, -2119.883, 133.437, 5.829, 2200, 2400, 5, 1),
(5900191, 910012, 0, 1, -8272.903, -1379.898, 170.149, 5.829, 2200, 2400, 5, 1),
(5900192, 910012, 0, 1, -8187.838, -853.653, 131.45, 5.829, 2200, 2400, 5, 1),
(5900193, 910012, 0, 1, -7887.51, -1013.994, 137.72, 5.829, 2200, 2400, 5, 1),
(5900194, 910012, 0, 1, -7887.51, -1011.494, 137.893, 2.838, 2200, 2400, 5, 1),
(5900195, 910012, 0, 1, -8229.136, -1254.213, 142.825, 5.829, 2200, 2400, 5, 1),
(5900196, 910012, 0, 1, -7537.740, -2814.85, 151.904, 1.118, 2200, 2400, 5, 1),
(5900197, 910012, 0, 1, -8044.72, -2919.24, 134.439, 4.004, 2200, 2400, 5, 1),
(5900198, 910012, 0, 1, -8207.36, -1916.62, 142.682, 1.763, 2200, 2400, 5, 1),
(5900199, 910012, 0, 1, -8084.07, -2914.97, 134.283, 2.744, 2200, 2400, 5, 1),
(5900200, 910012, 0, 1, -8147.19, -2979.48, 137.458, 3.531, 2200, 2400, 5, 1),
(5900201, 910013, 0, 1, 1752.610, -1234.87, 59.776, 1.54, 1650, 1800, 5, 1),
(5900202, 910013, 0, 1, 1828.06, -1225.09, 59.423, 1.885, 1650, 1800, 5, 1),
(5900203, 910013, 0, 1, 1790.79, -1222.26, 59.651, 1.937, 1650, 1800, 5, 1),
(5900204, 910013, 0, 1, 1789.72, -1207.68, 59.526, 4.238, 1650, 1800, 5, 1),
(5900205, 910013, 0, 1, 1743.69, -1247.4, 60.777, 0.063, 1650, 1800, 5, 1),
(5900206, 910013, 0, 1, 1697.79, -1182.14, 59.945, 2.513, 1650, 1800, 5, 1),
(5900207, 910013, 0, 1, 1807.07, -1170.43, 59.777, 0.802, 1650, 1800, 5, 1),
(5900208, 910013, 0, 1, 1694.04, -1200.54, 60.27, 5.455, 1650, 1800, 5, 1),
(5900209, 910013, 0, 1, 1775.04, -1153.76, 59.669, 5.707, 1650, 1800, 5, 1),
(5900210, 910013, 0, 1, 1210.63, -1747, 62.756, 5.523, 1650, 1800, 5, 1),
(5900211, 910013, 0, 1, 1733.4, -1247.95, 60.55, 4.21, 1650, 1800, 5, 1),
(5900212, 910013, 0, 1, 1768.17, -1265.1, 60.152, 1.42, 1650, 1800, 5, 1),
(5900213, 910013, 0, 1, 1668.34, -1186.3, 59.996, 0.918, 1650, 1800, 5, 1),
(5900214, 910013, 0, 1, 1743.17, -1162.68, 59.672, 3.05, 1650, 1800, 5, 1),
(5900215, 910013, 0, 1, 1809.12, -1254.95, 61.815, 4.925, 1650, 1800, 5, 1),
(5900216, 910013, 0, 1, 1693.83, -1138.44, 62.982, 3.916, 1650, 1800, 5, 1),
(5900217, 910013, 0, 1, 1790.7, -1194.12, 59.901, 5.871, 1650, 1800, 5, 1),
(5900218, 910013, 0, 1, 1749.69, -1198.49, 59.675, 1.719, 1650, 1800, 5, 1),
(5900219, 910013, 0, 1, 1818.89, -1229.79, 60.666, 5.379, 1650, 1800, 5, 1),
(5900220, 910013, 0, 1, 1796.12, -1250.36, 59.867, 2.296, 1650, 1800, 5, 1),
(5900221, 910013, 0, 1, 1706.49, -1207.47, 59.66, 4.943, 1650, 1800, 5, 1),
(5900222, 910013, 0, 1, 1715.48, -1161.42, 59.875, 0, 1650, 1800, 5, 1),
(5900223, 910013, 0, 1, 1799.75, -1153.57, 60.575, 0, 1650, 1800, 5, 1),
(5900224, 910013, 0, 1, 1769.04, -1126.67, 62.471, 0, 1650, 1800, 5, 1),
(5900225, 910013, 0, 1, 1736.31, -1110.52, 62.718, 0, 1650, 1800, 5, 1),
(5900226, 910013, 0, 1, 1759.67, -1125.25, 62.478, 2.974, 1650, 1800, 5, 1),
(5900227, 910013, 0, 1, 1750.35, -1115.52, 63.228, 5.123, 1650, 1800, 5, 1),
(5900228, 910013, 0, 1, 1796.55, -1272.58, 60.894, 0.489, 1650, 1800, 5, 1),
(5900229, 910013, 0, 1, 1823.69, -1238.12, 59.69, 4.294, 1650, 1800, 5, 1),
(5900230, 910013, 0, 1, 1820.35, -1191.66, 59.777, 0.996, 1650, 1800, 5, 1),
(5900231, 910013, 0, 1, 1732.7, -1175.43, 59.613, 3.503, 1650, 1800, 5, 1),
(5900232, 910013, 0, 1, 1729.5, -1192.97, 59.738, 5.718, 1650, 1800, 5, 1),
(5900233, 910013, 0, 1, 1725.9, -1140.79, 60.801, 2.679, 1650, 1800, 5, 1),
(5900234, 910013, 0, 1, 1809.01, -1178.22, 59.653, 2.904, 1650, 1800, 5, 1),
(5900235, 910013, 0, 1, 1766.36, -1245.16, 60.653, 0, 1650, 1800, 5, 1),
(5900236, 910013, 0, 1, 1755.94, -1194.94, 59.675, 3.298, 1650, 1800, 5, 1),
(5900237, 910013, 0, 1, 1817.77, -1219.52, 60.343, 6.027, 1650, 1800, 5, 1),
(5900238, 910013, 0, 1, 1663.38, -1198.7, 61.371, 2.966, 1650, 1800, 5, 1),
(5900239, 910013, 0, 1, 1793.06, -1244.17, 59.802, 1.979, 1650, 1800, 5, 1),
(5900240, 910013, 0, 1, 1723.26, -1234.61, 60.05, 1.973, 1650, 1800, 5, 1),
(5900241, 910013, 0, 1, 1806.59, -1211.49, 59.657, 0, 1650, 1800, 5, 1),
(5900242, 910013, 0, 1, 1813.88, -1159.24, 60.186, 1.427, 1650, 1800, 5, 1),
(5900243, 910013, 0, 1, 1880, -1519.93, 59.008, 4.291, 1650, 1800, 5, 1),
(5900244, 910013, 0, 1, 1902.92, -1649.04, 60.305, 3.508, 1650, 1800, 5, 1),
(5900245, 910013, 0, 1, 1939.11, -1631.34, 60.157, 1.78, 1650, 1800, 5, 1),
(5900246, 910013, 0, 1, 1934.37, -1620.42, 65.824, 4.024, 1650, 1800, 5, 1),
(5900247, 910013, 0, 1, 1889.42, -1555.9, 59.1, 1.484, 1650, 1800, 5, 1),
(5900248, 910013, 0, 1, 1922.04, -1556.72, 60.458, 2.618, 1650, 1800, 5, 1),
(5900249, 910013, 0, 1, 1898.44, -1625.11, 60.768, 5.561, 1650, 1800, 5, 1),
(5900250, 910013, 0, 1, 1922.6, -1603.91, 60.86, 0.559, 1650, 1800, 5, 1),
(5900251, 910013, 0, 1, 1920.29, -1648.49, 60.431, 3.76, 1650, 1800, 5, 1),
(5900252, 910013, 0, 1, 1893.6, -1587.87, 59.293, 1.866, 1650, 1800, 5, 1),
(5900253, 910013, 0, 1, 1942.63, -1620.33, 61.061, 3.779, 1650, 1800, 5, 1),
(5900254, 910013, 0, 1, 1952.58, -1563.43, 60.855, 4.688, 1650, 1800, 5, 1),
(5900255, 910013, 0, 1, 1903.8, -1520.58, 60.258, 4.928, 1650, 1800, 5, 1),
(5900256, 910013, 0, 1, 1907.01, -1638.31, 60.354, 2.235, 1650, 1800, 5, 1),
(5900257, 910013, 0, 1, 1954.01, -1617.73, 60.09, 2.18, 1650, 1800, 5, 1),
(5900258, 910013, 0, 1, 1443.48, -1550.49, 56.084, 2.821, 1650, 1800, 5, 1),
(5900259, 910013, 0, 1, 1298.96, -1274, 63.023, 2.19, 1650, 1800, 5, 1),
(5900260, 910013, 0, 1, 1402.84, -1491.11, 55.143, 1.187, 1650, 1800, 5, 1),
(5900261, 910013, 0, 1, 1405.83, -1506.03, 55.777, 1.484, 1650, 1800, 5, 1),
(5900262, 910013, 0, 1, 1396.38, -1500.01, 55.587, 1.309, 1650, 1800, 5, 1),
(5900263, 910013, 0, 1, 1380.44, -1555.22, 58.368, 4.695, 1650, 1800, 5, 1),
(5900264, 910013, 0, 1, 1388.99, -1553.72, 59.555, 4.957, 1650, 1800, 5, 1),
(5900265, 910013, 0, 1, 1367.41, -1500.24, 57.259, 2.531, 1650, 1800, 5, 1),
(5900266, 910013, 0, 1, 1369.16, -1503.69, 56.923, 2.321, 1650, 1800, 5, 1),
(5900267, 910013, 0, 1, 1219.68, -1549.6, 66.234, 2.362, 1650, 1800, 5, 1),
(5900268, 910013, 0, 1, 1423.25, -1750.47, 67.909, 3.975, 1650, 1800, 5, 1),
(5900269, 910013, 0, 1, 1383.62, -1585.75, 60.707, 3.91, 1650, 1800, 5, 1),
(5900270, 910013, 0, 1, 1390.58, -1676.6, 66.312, 1.561, 1650, 1800, 5, 1),
(5900271, 910013, 0, 1, 1488.94, -1317.79, 74.111, 2.126, 1650, 1800, 5, 1),
(5900272, 910013, 0, 1, 1336.77, -1591.65, 60.903, 3.598, 1650, 1800, 5, 1),
(5900273, 910013, 0, 1, 1455.03, -1718.26, 69.634, 5.095, 1650, 1800, 5, 1),
(5900274, 910013, 0, 1, 1357.17, -1677.64, 62.058, 5.279, 1650, 1800, 5, 1),
(5900275, 910013, 0, 1, 1281.72, -1362.85, 49.863, 3.957, 1650, 1800, 5, 1),
(5900276, 910013, 0, 1, 1413.48, -1253.23, 61.986, 5.044, 1650, 1800, 5, 1),
(5900277, 910013, 0, 1, 1364.23, -1421.16, 48.952, 4.948, 1650, 1800, 5, 1),
(5900278, 910013, 0, 1, 1582.64, -1473.1, 68.339, 5.539, 1650, 1800, 5, 1),
(5900279, 910013, 0, 1, 1575.35, -1550.24, 62.485, 2.806, 1650, 1800, 5, 1),
(5900280, 910013, 0, 1, 1373.97, -1669.9, 65.449, 3.452, 1650, 1800, 5, 1),
(5900281, 910013, 0, 1, 1519.14, -1484.79, 64.12, 5.788, 1650, 1800, 5, 1),
(5900282, 910013, 0, 1, 1547.88, -1442.2, 64.789, 4.773, 1650, 1800, 5, 1),
(5900283, 910013, 0, 1, 1593.54, -1382.56, 65.588, 6.18, 1650, 1800, 5, 1),
(5900284, 910013, 0, 1, 1292.89, -1547.69, 59.358, 2.422, 1650, 1800, 5, 1),
(5900285, 910013, 0, 1, 1330.1, -1491.87, 59.027, 2.15, 1650, 1800, 5, 1),
(5900286, 910013, 0, 1, 1389.2, -1620.37, 64.716, 6.17, 1650, 1800, 5, 1),
(5900287, 910013, 0, 1, 1410.93, -1383.97, 54, 3.245, 1650, 1800, 5, 1),
(5900288, 910013, 0, 1, 1433.8, -1290.16, 61.041, 6.002, 1650, 1800, 5, 1),
(5900289, 910013, 0, 1, 1559.33, -1648.26, 68.328, 4.378, 1650, 1800, 5, 1),
(5900290, 910013, 0, 1, 1385.27, -1642.94, 65.836, 2.436, 1650, 1800, 5, 1),
(5900291, 910013, 0, 1, 1222.57, -1421.66, 62.515, 1.326, 1650, 1800, 5, 1),
(5900292, 910013, 0, 1, 1386.46, -1354.08, 53.806, 2.938, 1650, 1800, 5, 1),
(5900293, 910013, 0, 1, 1451.88, -1518.1, 55.699, 1.915, 1650, 1800, 5, 1),
(5900294, 910013, 0, 1, 1331.15, -1251.25, 60.014, 2.186, 1650, 1800, 5, 1),
(5900295, 910013, 0, 1, 1507.93, -1489.04, 57.298, 1.996, 1650, 1800, 5, 1),
(5900296, 910013, 0, 1, 1328.22, -1654.39, 58.776, 1.216, 1650, 1800, 5, 1),
(5900297, 910013, 0, 1, 1361.88, -1249.62, 61.678, 4.429, 1650, 1800, 5, 1),
(5900298, 910013, 0, 1, 1399.88, -1523.36, 58.717, 0.541, 1650, 1800, 5, 1),
(5900299, 910013, 0, 1, 1376.65, -1522.42, 58.759, 2.461, 1650, 1800, 5, 1),
(5900300, 910013, 0, 1, 1562.74, -1463.04, 68.4, 1.227, 1650, 1800, 5, 1),
(5900301, 910013, 0, 1, 1485.84, -1422.99, 67.772, 4.651, 1650, 1800, 5, 1),
(5900302, 910013, 0, 1, 1316.49, -1593.26, 61.859, 2.078, 1650, 1800, 5, 1),
(5900303, 910013, 0, 1, 1310.85, -1322.21, 64.31, 2.397, 1650, 1800, 5, 1),
(5900304, 910013, 0, 1, 1549.77, -1711.12, 67.64, 5.256, 1650, 1800, 5, 1),
(5900305, 910013, 0, 1, 1423.35, -1292.95, 68.522, 0.999, 1650, 1800, 5, 1),
(5900306, 910013, 0, 1, 1315.86, -1614.57, 62.142, 3.414, 1650, 1800, 5, 1),
(5900307, 910013, 0, 1, 1384.63, -1561.18, 58.842, 4.957, 1650, 1800, 5, 1),
(5900308, 910013, 0, 1, 1374.98, -1497.44, 56.914, 2.513, 1650, 1800, 5, 1),
(5900309, 910013, 0, 1, 1325.62, -1412.9, 46.535, 0.362, 1650, 1800, 5, 1),
(5900310, 910013, 0, 1, 1242.74, -1588.33, 68.958, 3.656, 1650, 1800, 5, 1),
(5900311, 910013, 0, 1, 1521.68, -1457.22, 63.015, 2.586, 1650, 1800, 5, 1),
(5900312, 910013, 0, 1, 1323.86, -1301.23, 62.192, 0.453, 1650, 1800, 5, 1),
(5900313, 910013, 0, 1, 1512.05, -1690, 69.389, 3.948, 1650, 1800, 5, 1),
(5900314, 910013, 0, 1, 1465.32, -1393.95, 65.091, 1.941, 1650, 1800, 5, 1),
(5900315, 910013, 0, 1, 1552.16, -1675.13, 71.362, 4.786, 1650, 1800, 5, 1),
(5900316, 910013, 0, 1, 1494.63, -1660.87, 68.99, 0.895, 1650, 1800, 5, 1),
(5900317, 910013, 0, 1, 1224.4, -1452.08, 64.821, 4.375, 1650, 1800, 5, 1),
(5900318, 910013, 0, 1, 1415.56, -1384.74, 54.375, 1.011, 1650, 1800, 5, 1),
(5900319, 910013, 0, 1, 1272.85, -1375.58, 49.895, 1.216, 1650, 1800, 5, 1),
(5900320, 910013, 0, 1, 1223.66, -1375.59, 53.46, 0.934, 1650, 1800, 5, 1),
(5900321, 910013, 0, 1, 1616.55, -1616.32, 74.427, 6.21, 1650, 1800, 5, 1),
(5900322, 910013, 0, 1, 1389.36, -1315.47, 57.871, 6.245, 1650, 1800, 5, 1),
(5900323, 910013, 0, 1, 1312.4, -1570.35, 61.437, 2.103, 1650, 1800, 5, 1),
(5900324, 910013, 0, 1, 1382.7, -1379.35, 55.097, 2.11, 1650, 1800, 5, 1),
(5900325, 910013, 0, 1, 1292.88, -1609.84, 59.705, 1.378, 1650, 1800, 5, 1),
(5900326, 910013, 0, 1, 1223.55, -1355.99, 53.328, 5.117, 1650, 1800, 5, 1),
(5900327, 910013, 0, 1, 1289.79, -1505.8, 59.7, 3.958, 1650, 1800, 5, 1),
(5900328, 910013, 0, 1, 1447.18, -1489.36, 56.89, 0.803, 1650, 1800, 5, 1),
(5900329, 910013, 0, 1, 1543.38, -1462.95, 68.334, 4.713, 1650, 1800, 5, 1),
(5900330, 910013, 0, 1, 1447.78, -1413.56, 59.587, 2.225, 1650, 1800, 5, 1),
(5900331, 910013, 0, 1, 1519.65, -1386.54, 76.827, 4.023, 1650, 1800, 5, 1),
(5900332, 910013, 0, 1, 1502.65, -1428.25, 67.7, 3.491, 1650, 1800, 5, 1),
(5900333, 910013, 0, 1, 1551.14, -1620.24, 64.389, 4.505, 1650, 1800, 5, 1),
(5900334, 910013, 0, 1, 1572.71, -1415.77, 65.231, 2.075, 1650, 1800, 5, 1),
(5900335, 910013, 0, 1, 1418.85, -1707.12, 70.055, 1.854, 1650, 1800, 5, 1),
(5900336, 910013, 0, 1, 1482.77, -1372.29, 62.054, 0.714, 1650, 1800, 5, 1),
(5900337, 910013, 0, 1, 1355.07, -1559.94, 59.707, 4.911, 1650, 1800, 5, 1),
(5900338, 910013, 0, 1, 1423.62, -1284.3, 68.522, 4.474, 1650, 1800, 5, 1),
(5900339, 910013, 0, 1, 1484.88, -1711.17, 69.937, 3.202, 1650, 1800, 5, 1),
(5900340, 910013, 0, 1, 1351.62, -1276.66, 56.708, 3.015, 1650, 1800, 5, 1),
(5900341, 910013, 0, 1, 1467.39, -1601.72, 67.862, 4.647, 1650, 1800, 5, 1),
(5900342, 910013, 0, 1, 1491.85, -1523.66, 56.327, 3.204, 1650, 1800, 5, 1),
(5900343, 910013, 0, 1, 1486.38, -1489.92, 56.748, 2.705, 1650, 1800, 5, 1),
(5900344, 910013, 0, 1, 1580.77, -1621.54, 64.304, 1.349, 1650, 1800, 5, 1),
(5900345, 910013, 0, 1, 1386.73, -1410.23, 52.761, 0.16, 1650, 1800, 5, 1),
(5900346, 910013, 0, 1, 1266.68, -1557.51, 59.452, 1.342, 1650, 1800, 5, 1),
(5900347, 910013, 0, 1, 1621.33, -1550.27, 63.725, 0.056, 1650, 1800, 5, 1),
(5900348, 910013, 0, 1, 1598.82, -1541.78, 62.003, 1.771, 1650, 1800, 5, 1),
(5900349, 910013, 0, 1, 1223.25, -1484.51, 72.222, 0.335, 1650, 1800, 5, 1),
(5900350, 910013, 0, 1, 1519.96, -1581.19, 64.282, 1.119, 1650, 1800, 5, 1),
(5900351, 910013, 0, 1, 1456.43, -1654.42, 69.299, 0.012, 1650, 1800, 5, 1),
(5900352, 910013, 0, 1, 1787.24, -1256.97, 59.856, 5.013, 1650, 1800, 5, 1),
(5900353, 910013, 0, 1, 1759.85, -1177.83, 59.55, 5.835, 1650, 1800, 5, 1),
(5900354, 910013, 0, 1, 1796.8, -1161.02, 60.044, 5.392, 1650, 1800, 5, 1),
(5900355, 910013, 0, 1, 1727.61, -1251.71, 59.925, 4.909, 1650, 1800, 5, 1),
(5900356, 910013, 0, 1, 1738.88, -1204.82, 59.858, 5.954, 1650, 1800, 5, 1),
(5900357, 910013, 0, 1, 1775.46, -1240.05, 59.979, 5.2, 1650, 1800, 5, 1),
(5900358, 910013, 0, 1, 1781.13, -1265.08, 60.354, 3.467, 1650, 1800, 5, 1),
(5900359, 910013, 0, 1, 1805.08, -1235.84, 60.315, 2.459, 1650, 1800, 5, 1),
(5900360, 910013, 0, 1, 1221.54, -1739.98, 62.756, 4.115, 1650, 1800, 5, 1),
(5900361, 910014, 0, 1, -11732.333, -3109.205, 8.968, 3.793, 2500, 2700, 5, 1),
(5900362, 910014, 0, 1, -11709.875, -3318.861, 16.616, 3.447, 2500, 2700, 5, 1),
(5900363, 910014, 0, 1, -11638.356, -3196.104, 17.317, 4.134, 2500, 2700, 5, 1),
(5900364, 910014, 0, 1, -11739.354, -3327.654, 13.737, 0.402, 2500, 2700, 5, 1),
(5900365, 910014, 0, 1, -11663.275, -3091.595, 23.352, 3.725, 2500, 2700, 5, 1),
(5900366, 910014, 0, 1, -11862.32, -3354.446, 18.785, 0, 2500, 2700, 5, 1),
(5900367, 910014, 0, 1, -11890.97, -3065.522, 22.201, 0, 2500, 2700, 5, 1),
(5900368, 910014, 0, 1, -11709.875, -3316.361, 16.616, 4.538, 2500, 2700, 5, 1),
(5900369, 910014, 0, 1, -11732.333, -3101.705, 8.968, 3.798, 2500, 2700, 5, 1),
(5900370, 910014, 0, 1, -11638.356, -3191.104, 17.317, 4.134, 2500, 2700, 5, 1),
(5900371, 910014, 0, 1, -11739.354, -3335.154, 13.737, 0.402, 2500, 2700, 5, 1),
(5900372, 910014, 0, 1, -11663.275, -3099.095, 23.352, 3.753, 2500, 2700, 5, 1),
(5900373, 910014, 0, 1, -11862.32, -3349.446, 18.785, 0, 2500, 2700, 5, 1),
(5900374, 910014, 0, 1, -11890.97, -3060.522, 22.201, 0, 2500, 2700, 5, 1),
(5900375, 910014, 0, 1, -12115.9, -2575.6, -27.197, 2.506, 2500, 2700, 5, 1),
(5900376, 910014, 0, 1, -12252, -2588.79, -0.238, 4.438, 2500, 2700, 5, 1),
(5900377, 910014, 0, 1, -12042.8, -2656.53, -28.701, 5.063, 2500, 2700, 5, 1),
(5900378, 910014, 0, 1, -11882.4, -2479.91, -16.433, 2.783, 2500, 2700, 5, 1),
(5900379, 910014, 0, 1, -12010.4, -2542.13, -40.841, 1.169, 2500, 2700, 5, 1),
(5900380, 910014, 0, 1, -11809.1, -2473.05, -20.935, 0.577, 2500, 2700, 5, 1),
(5900381, 910014, 0, 1, -11880.7, -2724.64, 3.648, 1.947, 2500, 2700, 5, 1),
(5900382, 910014, 0, 1, -12081.4, -2556.46, -35.068, 3.545, 2500, 2700, 5, 1),
(5900383, 910014, 0, 1, -11919.7, -2586.02, -39.015, 3.513, 2500, 2700, 5, 1),
(5900384, 910014, 0, 1, -11898, -2715.46, 6.134, 1.489, 2500, 2700, 5, 1),
(5900385, 910014, 0, 1, -11978.2, -2644.32, -15.739, 0.567, 2500, 2700, 5, 1),
(5900386, 910014, 0, 1, -11777.9, -2453.57, -16.061, 0.821, 2500, 2700, 5, 1),
(5900387, 910014, 0, 1, -11849.5, -2685.46, 2.92, 1.696, 2500, 2700, 5, 1),
(5900388, 910014, 0, 1, -11944.3, -2408.23, -0.65, 1.362, 2500, 2700, 5, 1),
(5900389, 910014, 0, 1, -11880.2, -2407.77, -0.917, 0.868, 2500, 2700, 5, 1),
(5900390, 910014, 0, 1, -11940.6, -2677.44, 0.157, 3.406, 2500, 2700, 5, 1),
(5900391, 910014, 0, 1, -11854.1, -2648.35, -1.835, 2.645, 2500, 2700, 5, 1),
(5900392, 910014, 0, 1, -11878.1, -2684.48, 0.476, 1.831, 2500, 2700, 5, 1),
(5900393, 910014, 0, 1, -11748.7, -2420.61, -13.345, 4.784, 2500, 2700, 5, 1),
(5900394, 910014, 0, 1, -11946.4, -2615.6, -36.523, 0.454, 2500, 2700, 5, 1),
(5900395, 910014, 0, 1, -12074.5, -2614.14, -31.558, 5.337, 2500, 2700, 5, 1),
(5900396, 910014, 0, 1, -11882.9, -2619.32, -4.116, 4.63, 2500, 2700, 5, 1),
(5900397, 910014, 0, 1, -11880, -2547.1, -36.325, 0.821, 2500, 2700, 5, 1),
(5900398, 910014, 0, 1, -11943.6, -2546.65, -47.431, 1.342, 2500, 2700, 5, 1),
(5900399, 910014, 0, 1, -11753, -2553.12, 2.436, 4.095, 2500, 2700, 5, 1),
(5900400, 910014, 0, 1, -12039.3, -2518.64, -38.712, 5.906, 2500, 2700, 5, 1),
(5900401, 910014, 0, 1, -11807.8, -2629.23, 4.251, 1.308, 2500, 2700, 5, 1),
(5900402, 910014, 0, 1, -12185.9, -2591.37, -2.983, 4.168, 2500, 2700, 5, 1),
(5900403, 910014, 0, 1, -11712.7, -2442.07, -7.416, 1.824, 2500, 2700, 5, 1),
(5900404, 910014, 0, 1, -11748.8, -2484.45, -7.434, 3.907, 2500, 2700, 5, 1),
(5900405, 910014, 0, 1, -11913.1, -2517.79, -39.121, 4.817, 2500, 2700, 5, 1),
(5900406, 910014, 0, 1, -11779.6, -2590.07, 4.042, 4.95, 2500, 2700, 5, 1),
(5900407, 910014, 0, 1, -11921.1, -2656.81, -1.927, 4.271, 2500, 2700, 5, 1),
(5900408, 910014, 0, 1, -11770.9, -2518.76, -11.195, 6.08, 2500, 2700, 5, 1),
(5900409, 910014, 0, 1, -12053.5, -2723.72, 4.124, 2.813, 2500, 2700, 5, 1),
(5900410, 910014, 0, 1, -11852.4, -2578.17, -14.707, 3.715, 2500, 2700, 5, 1),
(5900411, 910014, 0, 1, -11925.3, -2391.14, 10.878, 2.82, 2500, 2700, 5, 1),
(5900412, 910014, 0, 1, -11813.9, -2548.41, -13.005, 1.449, 2500, 2700, 5, 1),
(5900413, 910014, 0, 1, -11856.8, -2521.15, -20.131, 3.364, 2500, 2700, 5, 1),
(5900414, 910014, 0, 1, -11775, -2386.56, -7.354, 5.398, 2500, 2700, 5, 1),
(5900415, 910014, 0, 1, -12045.108, -2683.916, -15.185, 6.192, 2500, 2700, 5, 1),
(5900416, 910014, 0, 1, -12011.8, -2620.53, -36.368, 2.457, 2500, 2700, 5, 1),
(5900417, 910014, 0, 1, -12070.8, -2649.75, -31.17, 0.277, 2500, 2700, 5, 1),
(5900418, 910014, 0, 1, -11808.7, -2511.8, -20.606, 1.154, 2500, 2700, 5, 1),
(5900419, 910014, 0, 1, -11929, -2715.3, 6.276, 5.04, 2500, 2700, 5, 1),
(5900420, 910014, 0, 1, -12144.3, -2582.84, -21.007, 5.467, 2500, 2700, 5, 1);

-- Place half of the Phase Scourge spawns in Eastern Plaguelands.
UPDATE creature SET position_x=3019.590, position_y=-4890.45, position_z=105.235, orientation=3.105 WHERE guid=5900281 AND id=910013;
UPDATE creature SET position_x=2988.14, position_y=-5014.51, position_z=104.68, orientation=0.535 WHERE guid=5900282 AND id=910013;
UPDATE creature SET position_x=2990.54, position_y=-4974.8, position_z=106.98, orientation=2.858 WHERE guid=5900283 AND id=910013;
UPDATE creature SET position_x=2891.09, position_y=-4710.26, position_z=96.014, orientation=3.823 WHERE guid=5900284 AND id=910013;
UPDATE creature SET position_x=3025.49, position_y=-4947.03, position_z=102.374, orientation=1.822 WHERE guid=5900285 AND id=910013;
UPDATE creature SET position_x=2884.26, position_y=-4794.36, position_z=94.728, orientation=3.992 WHERE guid=5900286 AND id=910013;
UPDATE creature SET position_x=3017.11, position_y=-5007.12, position_z=104.227, orientation=1.903 WHERE guid=5900287 AND id=910013;
UPDATE creature SET position_x=2967.37, position_y=-4960.26, position_z=109.308, orientation=3.741 WHERE guid=5900288 AND id=910013;
UPDATE creature SET position_x=3023.38, position_y=-4947.31, position_z=102.364, orientation=1.099 WHERE guid=5900289 AND id=910013;
UPDATE creature SET position_x=3018.82, position_y=-4910.39, position_z=102.683, orientation=3.663 WHERE guid=5900290 AND id=910013;
UPDATE creature SET position_x=2984.4, position_y=-4891.6, position_z=106.491, orientation=2.882 WHERE guid=5900291 AND id=910013;
UPDATE creature SET position_x=3055.11, position_y=-4883.13, position_z=105.687, orientation=3.328 WHERE guid=5900292 AND id=910013;
UPDATE creature SET position_x=3009.47, position_y=-4984.79, position_z=107.799, orientation=5.527 WHERE guid=5900293 AND id=910013;
UPDATE creature SET position_x=3084.49, position_y=-4912.83, position_z=99.478, orientation=1.689 WHERE guid=5900294 AND id=910013;
UPDATE creature SET position_x=3040.84, position_y=-4909.1, position_z=102.493, orientation=2.998 WHERE guid=5900295 AND id=910013;
UPDATE creature SET position_x=3006.54, position_y=-4901.78, position_z=108.41, orientation=5.128 WHERE guid=5900296 AND id=910013;
UPDATE creature SET position_x=3047.99, position_y=-4950.36, position_z=104.887, orientation=0.842 WHERE guid=5900297 AND id=910013;
UPDATE creature SET position_x=3027.69, position_y=-4654.56, position_z=104.213, orientation=1.868 WHERE guid=5900298 AND id=910013;
UPDATE creature SET position_x=3067.2, position_y=-4726.25, position_z=95.456, orientation=5.658 WHERE guid=5900299 AND id=910013;
UPDATE creature SET position_x=3050.87, position_y=-4978.57, position_z=101.557, orientation=4.271 WHERE guid=5900300 AND id=910013;
UPDATE creature SET position_x=2749.64, position_y=-4859.03, position_z=95.201, orientation=5.806 WHERE guid=5900301 AND id=910013;
UPDATE creature SET position_x=2810.93, position_y=-4842.41, position_z=97.026, orientation=5.276 WHERE guid=5900302 AND id=910013;
UPDATE creature SET position_x=2818.58, position_y=-4814.58, position_z=93.855, orientation=1.822 WHERE guid=5900303 AND id=910013;
UPDATE creature SET position_x=2753.18, position_y=-4827.87, position_z=80.291, orientation=2.185 WHERE guid=5900304 AND id=910013;
UPDATE creature SET position_x=2762.93, position_y=-4808.67, position_z=77.791, orientation=5.748 WHERE guid=5900305 AND id=910013;
UPDATE creature SET position_x=2776.3, position_y=-4874.48, position_z=99.306, orientation=1.108 WHERE guid=5900306 AND id=910013;
UPDATE creature SET position_x=3194.97, position_y=-4524.72, position_z=109.289, orientation=6.144 WHERE guid=5900307 AND id=910013;
UPDATE creature SET position_x=3202.84, position_y=-4529.81, position_z=109.601, orientation=2.391 WHERE guid=5900308 AND id=910013;
UPDATE creature SET position_x=3081.72, position_y=-4510.13, position_z=114.359, orientation=0.564 WHERE guid=5900309 AND id=910013;
UPDATE creature SET position_x=2751.75, position_y=-4712.19, position_z=75.336, orientation=0.251 WHERE guid=5900310 AND id=910013;
UPDATE creature SET position_x=2792.38, position_y=-4749.71, position_z=76.901, orientation=5.956 WHERE guid=5900311 AND id=910013;
UPDATE creature SET position_x=2749.32, position_y=-4749.73, position_z=76.632, orientation=3.098 WHERE guid=5900312 AND id=910013;
UPDATE creature SET position_x=2749.72, position_y=-4783.77, position_z=75.886, orientation=4.956 WHERE guid=5900313 AND id=910013;
UPDATE creature SET position_x=2778.05, position_y=-4719.78, position_z=76.371, orientation=2.452 WHERE guid=5900314 AND id=910013;
UPDATE creature SET position_x=2816.01, position_y=-4714.99, position_z=78.106, orientation=2.772 WHERE guid=5900315 AND id=910013;
UPDATE creature SET position_x=2854.77, position_y=-4740.13, position_z=81.845, orientation=4.295 WHERE guid=5900316 AND id=910013;
UPDATE creature SET position_x=2876.44, position_y=-4741.51, position_z=84.758, orientation=0.332 WHERE guid=5900317 AND id=910013;
UPDATE creature SET position_x=2792.19, position_y=-4678.02, position_z=98.532, orientation=1.601 WHERE guid=5900318 AND id=910013;
UPDATE creature SET position_x=2757.39, position_y=-4684.99, position_z=78.985, orientation=2.314 WHERE guid=5900319 AND id=910013;
UPDATE creature SET position_x=2814.97, position_y=-4683.84, position_z=98.535, orientation=5.217 WHERE guid=5900320 AND id=910013;
UPDATE creature SET position_x=2852.39, position_y=-4702.08, position_z=96.455, orientation=4.792 WHERE guid=5900321 AND id=910013;
UPDATE creature SET position_x=2781.46, position_y=-4813.98, position_z=80, orientation=1.431 WHERE guid=5900322 AND id=910013;
UPDATE creature SET position_x=2783.05, position_y=-4805.75, position_z=80.215, orientation=4.555 WHERE guid=5900323 AND id=910013;
UPDATE creature SET position_x=2816.37, position_y=-4787.13, position_z=96.093, orientation=6.161 WHERE guid=5900324 AND id=910013;
UPDATE creature SET position_x=2775.28, position_y=-4779.96, position_z=78.84, orientation=2.347 WHERE guid=5900325 AND id=910013;
UPDATE creature SET position_x=2652.14, position_y=-5410.01, position_z=160.288, orientation=5.225 WHERE guid=5900326 AND id=910013;
UPDATE creature SET position_x=2097.53, position_y=-4512.8, position_z=78.423, orientation=1.878 WHERE guid=5900327 AND id=910013;
UPDATE creature SET position_x=2081.5, position_y=-4512.76, position_z=76.873, orientation=1.68 WHERE guid=5900328 AND id=910013;
UPDATE creature SET position_x=1985.1, position_y=-4499.24, position_z=75.534, orientation=1.624 WHERE guid=5900329 AND id=910013;
UPDATE creature SET position_x=2683.56, position_y=-5464.57, position_z=157.067, orientation=5.065 WHERE guid=5900330 AND id=910013;
UPDATE creature SET position_x=2484.36, position_y=-5189.73, position_z=76.112, orientation=2.368 WHERE guid=5900331 AND id=910013;
UPDATE creature SET position_x=2447.26, position_y=-5217.55, position_z=73.735, orientation=6.044 WHERE guid=5900332 AND id=910013;
UPDATE creature SET position_x=2450.79, position_y=-5148.63, position_z=80.047, orientation=5.251 WHERE guid=5900333 AND id=910013;
UPDATE creature SET position_x=2166.83, position_y=-5177.33, position_z=81.766, orientation=1.802 WHERE guid=5900334 AND id=910013;
UPDATE creature SET position_x=2020.71, position_y=-4550.33, position_z=74.989, orientation=6.169 WHERE guid=5900335 AND id=910013;
UPDATE creature SET position_x=2515.56, position_y=-5189.98, position_z=75.861, orientation=4.003 WHERE guid=5900336 AND id=910013;
UPDATE creature SET position_x=2406.98, position_y=-5192.36, position_z=74.361, orientation=3.529 WHERE guid=5900337 AND id=910013;
UPDATE creature SET position_x=2453.19, position_y=-5167.07, position_z=79.499, orientation=2.022 WHERE guid=5900338 AND id=910013;
UPDATE creature SET position_x=2096.14, position_y=-5212.18, position_z=84.967, orientation=5.951 WHERE guid=5900339 AND id=910013;
UPDATE creature SET position_x=2316.11, position_y=-4923.24, position_z=85.197, orientation=3.074 WHERE guid=5900340 AND id=910013;
UPDATE creature SET position_x=2124.25, position_y=-4528.94, position_z=74.436, orientation=1.628 WHERE guid=5900341 AND id=910013;
UPDATE creature SET position_x=2126.88, position_y=-4548.63, position_z=76.42, orientation=6.191 WHERE guid=5900342 AND id=910013;
UPDATE creature SET position_x=2060.1, position_y=-4555.02, position_z=75.802, orientation=5.941 WHERE guid=5900343 AND id=910013;
UPDATE creature SET position_x=2081.66, position_y=-4605.85, position_z=75.657, orientation=2.076 WHERE guid=5900344 AND id=910013;
UPDATE creature SET position_x=2023.63, position_y=-4504.09, position_z=74.539, orientation=3.335 WHERE guid=5900345 AND id=910013;
UPDATE creature SET position_x=1985.5, position_y=-4536.75, position_z=75.123, orientation=2.185 WHERE guid=5900346 AND id=910013;
UPDATE creature SET position_x=2016.67, position_y=-4544.92, position_z=74.289, orientation=2.71 WHERE guid=5900347 AND id=910013;
UPDATE creature SET position_x=2004.33, position_y=-4511.79, position_z=76.164, orientation=1.648 WHERE guid=5900348 AND id=910013;
UPDATE creature SET position_x=2055.91, position_y=-4509.96, position_z=74.289, orientation=0.534 WHERE guid=5900349 AND id=910013;
UPDATE creature SET position_x=1904.44, position_y=-4508.21, position_z=82.513, orientation=3.278 WHERE guid=5900350 AND id=910013;
UPDATE creature SET position_x=1957.86, position_y=-4556.99, position_z=74.525, orientation=4.745 WHERE guid=5900351 AND id=910013;
UPDATE creature SET position_x=1920.12, position_y=-4545.84, position_z=82.674, orientation=1.432 WHERE guid=5900352 AND id=910013;
UPDATE creature SET position_x=2023.56, position_y=-4590.61, position_z=75.556, orientation=6.083 WHERE guid=5900353 AND id=910013;
UPDATE creature SET position_x=2053.5, position_y=-4590.43, position_z=74.111, orientation=0.142 WHERE guid=5900354 AND id=910013;
UPDATE creature SET position_x=2499.83, position_y=-5107.5, position_z=81.111, orientation=3.643 WHERE guid=5900355 AND id=910013;
UPDATE creature SET position_x=2490.57, position_y=-5116.52, position_z=81.032, orientation=1.565 WHERE guid=5900356 AND id=910013;
UPDATE creature SET position_x=2460.64, position_y=-5124.61, position_z=76.796, orientation=6.265 WHERE guid=5900357 AND id=910013;
UPDATE creature SET position_x=2492.82, position_y=-5147.48, position_z=76.552, orientation=5.814 WHERE guid=5900358 AND id=910013;
UPDATE creature SET position_x=2557.47, position_y=-5145.67, position_z=74.243, orientation=0.643 WHERE guid=5900359 AND id=910013;
UPDATE creature SET position_x=2718.37, position_y=-5345.4, position_z=162.531, orientation=5.838 WHERE guid=5900360 AND id=910013;
