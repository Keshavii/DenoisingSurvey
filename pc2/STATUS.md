# pc2 status

```
pc2 (anurag@home)  2026-12-28 11:10:09 IST  up since 2026-12-27 20:32:30
code 6a15530f 16 Nov 20:44  linger yes  disk free 807G  ram used 6/62 GB swap 0 GB 
gpu 100 %, 7190 MiB, 24564 MiB, 65
---- services ----
  survey-kick.service          inactive dead
  survey-queue.service         active running
  survey-snapshot.service      activating start
  last snapshot: 2026-12-28 10:40:15 push ok (a6f4b8ec; pc2)
ALERT: could not fetch another PC's status over SSH (see ~/survey_snapshot.log)
---- gpu jobs ----
  03:08:31    bash -c python -m rq1kit.dcf --drop_rate 0.2 --num_gradual 30000 --time_step 3 --schedule_epochs 100 --relabel_ratio 0.
  03:08:31    python -m rq1kit.dcf --drop_rate 0.2 --num_gradual 30000 --time_step 3 --schedule_epochs 100 --relabel_ratio 0.27 --co_
  27:25       bash -c python -m rq1kit.drrl --loss sl --lr_mult 10 --ssm_temp 0.08 --data data/amazon_book --train_file train_RQ5N2_3
  27:25       python -m rq1kit.drrl --loss sl --lr_mult 10 --ssm_temp 0.08 --data data/amazon_book --train_file train_RQ5N2_30_s3.tsv
  00:00       python -m rq1kit.rq4 --make_ref --data data/ml1m --train_file train.tsv --lr 0.001 --reg 1e-05 --run_dir runs/rq4_prep/
---- RQ4 (signal x treatment) ----
  tune ml1m: 273/273 done, 0 failed so far
  picks: picks_ml1m.json (91 cells)
  final ml1m: 831/831 done, 0 failed so far
  finished: ml1m
---- RQ10 (specialists) ----
  .done markers: 54  (s2_fmlp_yelp_i20_s2 s2_fmlp_yelp_i20_s3 s2_hsd_sports_and_outdoors_n0_s3 s2_fmlp_beauty_i10_s3 s2_hsd_beauty_i10_s2 s2_steam_sports_and_outdoors_i10_s2 s2_steam_sports_and_outdoors_i10_s3 s2_steam_yelp_i10_s2 s2_hsd_yelp_i20_s2 s2_hsd_sports_and_outdoors_i20_s3 s2_hsd_yelp_i10_s3 s2_hsd_sports_and_outdoors_n0_s2 s2_fmlp_beauty_i10_s2 s2_steam_yelp_i10_s3 s2_hsd_yelp_i10_s2 s2_fmlp_sports_and_outdoors_i10_s3 s2_fmlp_beauty_i20_s3 s2_steam_beauty_n0_s2 s2_fmlp_yelp_i10_s3 s2_fmlp_sports_and_outdoors_i20_s3 s2_steam_yelp_i20_s2 s2_steam_yelp_i20_s3 s2_steam_sports_and_outdoors_i20_s3 s2_fmlp_sports_and_outdoors_n0_s3 s2_steam_sports_and_outdoors_i20_s2 s2_hsd_sports_and_outdoors_i10_s2 s2_steam_beauty_n0_s3 s2_steam_beauty_i20_s2 s2_hsd_yelp_i20_s3 s2_steam_sports_and_outdoors_n0_s3 s2_steam_beauty_i10_s3 s2_hsd_sports_and_outdoors_i10_s3 s2_fmlp_beauty_n0_s3 s2_fmlp_yelp_i10_s2 s2_hsd_beauty_i20_s3 s2_hsd_beauty_n0_s2 s2_steam_yelp_n0_s3 s2_hsd_beauty_i20_s2 s2_steam_beauty_i10_s2 s2_steam_sports_and_outdoors_n0_s2 s2_fmlp_beauty_n0_s2 s2_fmlp_yelp_n0_s2 s2_hsd_yelp_n0_s3 s2_hsd_beauty_n0_s3 s2_hsd_beauty_i10_s3 s2_fmlp_sports_and_outdoors_i10_s2 s2_fmlp_beauty_i20_s2 s2_hsd_sports_and_outdoors_i20_s2 s2_steam_beauty_i20_s3 s2_fmlp_sports_and_outdoors_n0_s2 s2_hsd_yelp_n0_s2 s2_steam_yelp_n0_s2 s2_fmlp_yelp_n0_s3 s2_fmlp_sports_and_outdoors_i20_s2 )
  last lines of ~/rq10_seeds.log:
      STEAM         Yelp                 I20  s3  Recall@10 0.0563  NDCG@10 0.0303
    2026-12-28 09:09:20 [rq10-stage2] stage 2 complete: 54 runs with results (table: /home/anurag/survey/rq10/results/stage2_summary.tsv)
    2026-12-28 09:09:20 [rq10-seed2] stage 2 seed 2 finished with exit 0
  stage 2 (full ranking, Recall@10 / NDCG@10):
    method    dataset              level                seed  recall10  ndcg10  source                            
    FMLP-Rec  Beauty               N0                   2     0.0562    0.0294  logs/run_s2_fmlp_beauty_n0_s2.log 
    FMLP-Rec  Beauty               I10                  2     0.0521    0.0270  logs/run_s2_fmlp_beauty_i10_s2.log
    FMLP-Rec  Beauty               I20                  2     0.0494    0.0253  logs/run_s2_fmlp_beauty_i20_s2.log
    FMLP-Rec  Beauty               N0                   3     0.0562    0.0294  logs/run_s2_fmlp_beauty_n0_s3.log 
    FMLP-Rec  Beauty               I10                  3     0.0536    0.0278  logs/run_s2_fmlp_beauty_i10_s3.log
    FMLP-Rec  Beauty               I20                  3     0.0453    0.0228  logs/run_s2_fmlp_beauty_i20_s3.log
    HSD       (SASRec)             Beauty               N0    2         0.0435  0.0201                            
    HSD       (SASRec)             Beauty               I10   2         0.0431  0.0201                            
    HSD       (SASRec)             Beauty               I20   2         0.0434  0.0202                            
    HSD       (SASRec)             Beauty               N0    3         0.0435  0.0201                            
    HSD       (SASRec)             Beauty               I10   3         0.0438  0.0209                            
    HSD       (SASRec)             Beauty               I20   3         0.0399  0.0188                            
    STEAM     Beauty               N0                   2     0.0629    0.0322  results/s2_steam_Beauty_N0_s2.json
    STEAM     Beauty               I10                  2     0.0574    0.0288  results/s2_steam_Beauty_I10_s2.jso
    STEAM     Beauty               I20                  2     0.0561    0.0289  results/s2_steam_Beauty_I20_s2.jso
    STEAM     Beauty               N0                   3     0.0629    0.0322  results/s2_steam_Beauty_N0_s3.json
    STEAM     Beauty               I10                  3     0.0596    0.0306  results/s2_steam_Beauty_I10_s3.jso
    STEAM     Beauty               I20                  3     0.0582    0.0298  results/s2_steam_Beauty_I20_s3.jso
    FMLP-Rec  Sports_and_Outdoors  N0                   2     0.0306    0.0164  logs/run_s2_fmlp_sports_and_outdoo
    FMLP-Rec  Sports_and_Outdoors  I10                  2     0.0267    0.0136  logs/run_s2_fmlp_sports_and_outdoo
    FMLP-Rec  Sports_and_Outdoors  I20                  2     0.0267    0.0136  logs/run_s2_fmlp_sports_and_outdoo
    FMLP-Rec  Sports_and_Outdoors  N0                   3     0.0306    0.0164  logs/run_s2_fmlp_sports_and_outdoo
    FMLP-Rec  Sports_and_Outdoors  I10                  3     0.0289    0.0156  logs/run_s2_fmlp_sports_and_outdoo
    FMLP-Rec  Sports_and_Outdoors  I20                  3     0.0225    0.0119  logs/run_s2_fmlp_sports_and_outdoo
    HSD       (SASRec)             Sports_and_Outdoors  N0    2         0.0214  0.0097                            
    HSD       (SASRec)             Sports_and_Outdoors  I10   2         0.0187  0.0085                            
    HSD       (SASRec)             Sports_and_Outdoors  I20   2         0.0185  0.0083                            
    HSD       (SASRec)             Sports_and_Outdoors  N0    3         0.0214  0.0097                            
    HSD       (SASRec)             Sports_and_Outdoors  I10   3         0.0208  0.0094                            
    HSD       (SASRec)             Sports_and_Outdoors  I20   3         0.0178  0.0078                            
    STEAM     Sports_and_Outdoors  N0                   2     0.0390    0.0200  results/s2_steam_Sports_and_Outdoo
    STEAM     Sports_and_Outdoors  I10                  2     0.0351    0.0181  results/s2_steam_Sports_and_Outdoo
    STEAM     Sports_and_Outdoors  I20                  2     0.0344    0.0176  results/s2_steam_Sports_and_Outdoo
    STEAM     Sports_and_Outdoors  N0                   3     0.0390    0.0200  results/s2_steam_Sports_and_Outdoo
    STEAM     Sports_and_Outdoors  I10                  3     0.0353    0.0183  results/s2_steam_Sports_and_Outdoo
    STEAM     Sports_and_Outdoors  I20                  3     0.0344    0.0178  results/s2_steam_Sports_and_Outdoo
    FMLP-Rec  Yelp                 N0                   2     0.0256    0.0130  logs/run_s2_fmlp_yelp_n0_s2.log   
    FMLP-Rec  Yelp                 I10                  2     0.0269    0.0130  logs/run_s2_fmlp_yelp_i10_s2.log  
    FMLP-Rec  Yelp                 I20                  2     0.0260    0.0129  logs/run_s2_fmlp_yelp_i20_s2.log  
    FMLP-Rec  Yelp                 N0                   3     0.0256    0.0130  logs/run_s2_fmlp_yelp_n0_s3.log   
    FMLP-Rec  Yelp                 I10                  3     0.0252    0.0124  logs/run_s2_fmlp_yelp_i10_s3.log  
    FMLP-Rec  Yelp                 I20                  3     0.0254    0.0125  logs/run_s2_fmlp_yelp_i20_s3.log  
    HSD       (SASRec)             Yelp                 N0    2         0.0437  0.0287                            
    HSD       (SASRec)             Yelp                 I10   2         0.0441  0.0289                            
    HSD       (SASRec)             Yelp                 I20   2         0.0430  0.0284                            
    HSD       (SASRec)             Yelp                 N0    3         0.0437  0.0287                            
    HSD       (SASRec)             Yelp                 I10   3         0.0442  0.0286                            
    HSD       (SASRec)             Yelp                 I20   3         0.0420  0.0281                            
    STEAM     Yelp                 N0                   2     0.0627    0.0347  results/s2_steam_Yelp_N0_s2.json  
    STEAM     Yelp                 I10                  2     0.0600    0.0337  results/s2_steam_Yelp_I10_s2.json 
    STEAM     Yelp                 I20                  2     0.0550    0.0301  results/s2_steam_Yelp_I20_s2.json 
    STEAM     Yelp                 N0                   3     0.0627    0.0347  results/s2_steam_Yelp_N0_s3.json  
    STEAM     Yelp                 I10                  3     0.0612    0.0338  results/s2_steam_Yelp_I10_s3.json 
    STEAM     Yelp                 I20                  3     0.0563    0.0303  results/s2_steam_Yelp_I20_s3.json 
  run_summary.tsv (name, exit code, minutes, peak MiB):
    s2_fmlp_beauty_n0_s2	0	3	2557
    s2_hsd_beauty_n0_s2	0	7	7783
    s2_steam_beauty_n0_s2	0	101	22583
    s2_fmlp_sports_and_outdoors_n0_s2	0	6	2601
    s2_hsd_sports_and_outdoors_n0_s2	0	7	7763
    s2_steam_sports_and_outdoors_n0_s2	0	230	17493
    s2_fmlp_yelp_n0_s2	0	3	2599
    s2_hsd_yelp_n0_s2	0	15	7779
    s2_steam_yelp_n0_s2	0	212	18863
    s2_fmlp_beauty_i10_s2	0	3	2544
    s2_hsd_beauty_i10_s2	0	6	7764
    s2_steam_beauty_i10_s2	0	102	22562
    s2_fmlp_sports_and_outdoors_i10_s2	0	5	2569
    s2_hsd_sports_and_outdoors_i10_s2	0	6	7733
    s2_steam_sports_and_outdoors_i10_s2	0	231	17467
    s2_fmlp_yelp_i10_s2	0	6	2555
    s2_hsd_yelp_i10_s2	0	15	7747
    s2_steam_yelp_i10_s2	0	213	18831
    s2_fmlp_beauty_i20_s2	0	5	2525
    s2_hsd_beauty_i20_s2	0	5	7751
    s2_steam_beauty_i20_s2	0	103	22549
    s2_fmlp_sports_and_outdoors_i20_s2	0	7	2574
    s2_hsd_sports_and_outdoors_i20_s2	0	11	7733
    s2_steam_sports_and_outdoors_i20_s2	0	231	17460
    s2_fmlp_yelp_i20_s2	0	6	2529
    s2_hsd_yelp_i20_s2	0	17	7699
    s2_steam_yelp_i20_s2	0	213	18783
    s2_fmlp_beauty_n0_s3	0	3	3014
    s2_hsd_beauty_n0_s3	0	7	8224
    s2_steam_beauty_n0_s3	0	101	22705
    s2_fmlp_sports_and_outdoors_n0_s3	0	6	2557
    s2_hsd_sports_and_outdoors_n0_s3	0	7	7720
    s2_steam_sports_and_outdoors_n0_s3	0	230	17446
    s2_fmlp_yelp_n0_s3	0	3	2552
    s2_hsd_yelp_n0_s3	0	15	7732
    s2_steam_yelp_n0_s3	0	213	18820
    s2_fmlp_beauty_i10_s3	0	4	2510
    s2_hsd_beauty_i10_s3	0	6	7741
    s2_steam_beauty_i10_s3	0	102	22541
    s2_fmlp_sports_and_outdoors_i10_s3	0	6	2554
    s2_hsd_sports_and_outdoors_i10_s3	0	11	7720
    s2_steam_sports_and_outdoors_i10_s3	0	231	17568
    s2_fmlp_yelp_i10_s3	0	9	2543
    s2_hsd_yelp_i10_s3	0	15	7735
    s2_steam_yelp_i10_s3	0	213	18819
    s2_fmlp_beauty_i20_s3	0	4	2513
    s2_hsd_beauty_i20_s3	0	8	7739
    s2_steam_beauty_i20_s3	0	102	22543
    s2_fmlp_sports_and_outdoors_i20_s3	0	5	2557
    s2_hsd_sports_and_outdoors_i20_s3	0	12	7723
    s2_steam_sports_and_outdoors_i20_s3	0	231	17449
    s2_fmlp_yelp_i20_s3	0	6	2581
    s2_hsd_yelp_i20_s3	0	23	7957
    s2_steam_yelp_i20_s3	0	214	19216
---- queue log (~/survey_queue.log) ----
  831 of 837 jobs kept (datasets ml1m)
  0 jobs to run, 831 already done
  kept the logs of 0 failed jobs in logs/rq4_final/failed
  2026-12-28 09:09:15   retry pass: failed jobs of configs/rq4/jobs_final_ml1m.csv, one at a time
  0 jobs to run, 831 already done
  2026-12-28 09:09:15 RQ4 done [ml1m] seeds [all]
  2026-12-28 09:09:15 [pc2-queue] RQ4 ML-1M finished
  2026-12-28 09:09:15 [pc2-queue] RQ10 noise seed 2 (log ~/rq10_seeds.log, peer aura1@10.100.97.71)
  2026-12-28 09:09:20 [pc2-queue] PC2 queue complete: RQ4 ML-1M and RQ10 seed 2 finished
  2026-12-28 11:10:08 [pc2-queue] start, code 6a15530f
  2026-12-28 11:10:08 RQ4 start: datasets [ml1m], tune 1, final seeds [all], picks from this PC
  2026-12-28 11:10:08 1 clean base and MF-BPR on it
  2026-12-28 11:10:08 2 noise files
  2026-12-28 11:10:08 3 LLM item profiles for R4
  2026-12-28 11:10:08 4 reference models and Llama scores (ML-1M)
---- recent service log lines ----
2026-12-28T10:09:08+05:30 home systemd[1990]: Starting survey-snapshot.service - Survey status and results to GitHub (branch status)...
2026-12-28T10:09:14+05:30 home systemd[1990]: Finished survey-snapshot.service - Survey status and results to GitHub (branch status).
2026-12-28T10:40:08+05:30 home systemd[1990]: Starting survey-snapshot.service - Survey status and results to GitHub (branch status)...
2026-12-28T10:40:15+05:30 home systemd[1990]: Finished survey-snapshot.service - Survey status and results to GitHub (branch status).
2026-12-28T11:10:08+05:30 home systemd[1990]: Starting survey-kick.service - Start survey-queue if it is not running...
2026-12-28T11:10:08+05:30 home systemd[1990]: Starting survey-snapshot.service - Survey status and results to GitHub (branch status)...
2026-12-28T11:10:08+05:30 home systemd[1990]: Started survey-queue.service - Survey unattended queue (pc2).
2026-12-28T11:10:08+05:30 home systemd[1990]: Finished survey-kick.service - Start survey-queue if it is not running.
```
