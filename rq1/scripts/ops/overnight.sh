#!/bin/bash
# Unattended GPU work for PC1 and PC2 (written 27 Dec 2026, when PC3 is gone). One resumable service per PC, three stages in
# priority order; whatever is not finished when someone comes back simply stays queued. The two PCs get disjoint halves, so
# nothing is run twice:
#   stage 1  RQ5, Amazon-Book, popularity noise, seed 3 (42 jobs: PC1 takes the even half, PC2 the odd half, about 20 h each)
#   stage 2  RQ6 lean: MF-BPR under N2_20 for the methods that have an MF version (PC1: adressa, ml1m, yelp; PC2: gowalla, amazon_book)
#   stage 3  RQ5 with RANDOM noise (N1) at 10/30/50% on Yelp (PC1) and Gowalla (PC2), 3 seeds, LightGCN, Part C picks
# Every stage skips jobs whose result file exists, so the service can be restarted or rebooted at any time.
#   bash scripts/ops/overnight.sh install pc1     # or pc2: writes ~/.config/systemd/user/rqnight.service, enables and starts it
#   bash scripts/ops/overnight.sh run pc1         # what the service runs (log: ~/overnight.log)
set +e
MODE=${1:-}; PC=${2:-}
case "$PC" in
  pc1) CENV=rq1;    PART=0; RQ6_DS=adressa,ml1m,yelp;    N1_DS=yelp ;;
  pc2) CENV=rq5env; PART=1; RQ6_DS=gowalla,amazon_book;  N1_DS=gowalla ;;
  *) echo "usage: overnight.sh install|run pc1|pc2"; exit 2 ;;
esac
SELF=$(readlink -f "$0")
SCRIPTS=$HOME/survey/rq1/scripts
KIT=$HOME/rq1-kit

if [ "$MODE" = install ]; then
  mkdir -p ~/.config/systemd/user
  cat > ~/.config/systemd/user/rqnight.service <<EOF
[Unit]
Description=Unattended RQ5/RQ6 GPU queue ($PC)

[Service]
Type=simple
ExecStart=/bin/bash $SELF run $PC
Restart=on-failure
RestartSec=60

[Install]
WantedBy=default.target
EOF
  systemctl --user daemon-reload && systemctl --user enable --now rqnight.service
  sleep 3; systemctl --user is-active rqnight.service
  exit 0
fi
[ "$MODE" = run ] || { echo "usage: overnight.sh install|run pc1|pc2"; exit 2; }

say() { echo "$(date '+%F %T') [night-$PC] $*" | tee -a "$HOME/overnight.log"; }
source ~/miniconda3/etc/profile.d/conda.sh
conda activate "$CENV" || { say "conda env $CENV missing"; exit 1; }
cd "$KIT" || { say "$KIT missing"; exit 1; }
export KIT OMP_NUM_THREADS=7 MKL_NUM_THREADS=7

# a hand-started queue (rq5am) may still be running from before: wait for it instead of running the same jobs twice
while systemctl --user is-active -q rq5am; do sleep 60; done

queue() {  # queue <jobs.csv> <logdir>: first pass with 4 slots, then a retry pass for failed jobs, one at a time
  mkdir -p "$2"
  python -m rq1kit.queue --jobs "$1" --slots 4 --logs "$2"
  python -m rq1kit.queue --jobs "$1" --slots 1 --logs "$2"
}

say "stage 1: RQ5 Amazon-Book seed 3, half $PART"
mkdir -p configs/rq5
RQ5_DATASETS=adressa,ml1m,amazon_book python "$SCRIPTS/rq5_jobs.py" noise
RQ5_DATASETS=adressa,ml1m,amazon_book python "$SCRIPTS/rq5_jobs.py" jobs > configs/rq5/jobs_more.csv
( head -1 configs/rq5/jobs_more.csv
  grep "^rq5_amazon_book" configs/rq5/jobs_more.csv | grep -E "_s3," \
    | awk -v P="$PART" '{i=NR-1; if ((i+int(i/14))%2==P) print}' ) > configs/rq5/jobs_am.csv
say "  $(($(wc -l < configs/rq5/jobs_am.csv) - 1)) jobs"
queue configs/rq5/jobs_am.csv logs/rq5am

say "stage 2: RQ6 MF-BPR under N2_20 on $RQ6_DS"
mkdir -p configs/rq6
RQ6_DATASETS=$RQ6_DS python "$SCRIPTS/rq6_mf_jobs.py" jobs > configs/rq6/jobs.csv
say "  $(($(wc -l < configs/rq6/jobs.csv) - 1)) jobs"
queue configs/rq6/jobs.csv logs/rq6

say "stage 3: RQ5 random noise (N1) curves on $N1_DS"
RQ5_NOISE=N1 RQ5_DATASETS=$N1_DS python "$SCRIPTS/rq5_jobs.py" noise
RQ5_NOISE=N1 RQ5_DATASETS=$N1_DS python "$SCRIPTS/rq5_jobs.py" jobs > configs/rq5/jobs_n1.csv
say "  $(($(wc -l < configs/rq5/jobs_n1.csv) - 1)) jobs"
queue configs/rq5/jobs_n1.csv logs/rq5n1

say "all three stages finished"
exit 0
