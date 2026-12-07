Config = {}
Locales = {}

Config.Locale = 'tr'

Config.Scenario = 'PROP_HUMAN_SEAT_CHAIR_MP_PLAYER'
Config.StandKey = 73
Config.SeatWidth = 0.62
Config.MaxSeats = 4
Config.Distance = 2.0
Config.RowAce = 'group.admin'
Config.RowHeight = 0.05

Config.Defaults = {
    bench = { height = 0.5, forward = 0.0, heading = 180.0 },
    chair = { height = 0.5, forward = 0.0, heading = 360.0, seats = 1 },
    office = { height = 0.5, forward = 0.0, heading = 180.0, seats = 1 },
    bed = { height = 0.6, forward = 0.0, heading = 0.0, seats = 1 },
}

Config.Benches = {
    'prop_bench_01a', 'prop_bench_01b', 'prop_bench_01c', 'prop_bench_02', 'prop_bench_03',
    'prop_bench_04', 'prop_bench_05', 'prop_bench_06', 'prop_bench_07', 'prop_bench_08',
    'prop_bench_09', 'prop_bench_10', 'prop_bench_11', 'prop_fib_3b_bench', 'prop_ld_bench01',
    'prop_wait_bench_01', 'prop_busstop_02', 'prop_busstop_04', 'prop_busstop_05', 'prop_rub_couch04',
    'v_res_fh_benchlong', 'v_res_fh_benchshort', 'prop_picnictable_01',
}

Config.Chairs = {
    'prop_chair_01a', 'prop_chair_01b', 'prop_chair_02', 'prop_chair_03', 'prop_chair_04a',
    'prop_chair_04b', 'prop_chair_05', 'prop_chair_06', 'prop_chair_07', 'prop_chair_08',
    'prop_chair_09', 'prop_chair_10', 'prop_chateau_chair_01',
    'prop_table_01_chr_a',
    'prop_table_01_chr_b', 'prop_table_02_chr', 'prop_table_03_chr', 'prop_table_03b_chr', 'prop_table_04_chr',
    'prop_table_05_chr', 'prop_table_06_chr', 'prop_old_deck_chair', 'prop_old_wood_chair', 'prop_rock_chair_01',
    'prop_skid_chair_01', 'prop_skid_chair_02', 'prop_skid_chair_03', 'prop_sol_chair', 'prop_yacht_seat_01',
    'prop_direct_chair_01', 'prop_direct_chair_02', 'prop_gc_chair02', 'prop_cs_folding_chair_01', 'prop_ld_farm_chair01',
    'prop_hobo_seat_01', 'prop_waiting_seat_01', 'v_club_stagechair', 'v_corp_cd_chair',
    'v_ilev_hd_chair', 'v_ilev_p_easychair', 'v_res_fa_chair01',
    'v_res_fa_chair02', 'v_res_fh_easychair', 'v_res_trev_framechair', 'v_ret_chair', 'v_ret_chair_white',
    'v_ret_gc_chair01', 'v_ret_gc_chair02', 'v_ret_gc_chair03',
}

Config.OfficeChairs = {
    'prop_cs_office_chair', 'prop_off_chair_01', 'prop_off_chair_03', 'prop_off_chair_04',
    'prop_off_chair_04b', 'prop_off_chair_05', 'v_corp_offchair', 'v_ilev_chair02_ped',
    'hei_prop_heist_off_chair', 'v_corp_bk_chair3',
}

Config.Beds = {
    'v_med_bed1', 'v_med_bed2', 'v_med_emptybed', 'prop_ld_bed_01',
}

Config.Lie = {
    dict = 'anim@gangops@morgue@table@',
    clip = 'body_search',
}

Config.Spots = {
    { coords = vec4(460.40, -995.75, 24.34, 350.6), kind = 'bench', seats = 2, length = 1.8 },
    { coords = vec4(458.71, -995.61, 25.29, 103.1), kind = 'bed', length = 2.0 },
}

Config.Overrides = {
    ['prop_bench_01a'] = { seats = 2 },
}
