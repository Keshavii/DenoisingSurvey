"""RQ6 (lean): the same denoisers on the MF-BPR backbone under popularity noise N2 at 20% (Part C has MF only on clean data).

Design doc, RQ6: add a denoiser or switch model. Part C already holds LightGCN (N0 and N2_20) and MF-BPR (N0) for every method
that has an MF version. This adds MF-BPR under N2_20, so "gain from a plug-in denoiser" can be compared on two backbones with and
without noise. Written by Claude, 27 Dec 2026 (lean version; XSimGCL is not supported by rq1kit.backbone, so it is not covered).
  * methods: every Part C method whose methods/*.json lists "mf" under backbones (DCF, DeCA, DrRL, PLD, R-CE, SL, T-CE) plus
    Plain-BPR and Plain-BCE; datasets as in Part C, 3 seeds
  * no re-tuning: each method keeps its Part C pick for the dataset; plain lr and reg come from best_plain.json (key ds|mf|loss)
  * training file: Part C's own noise file data/<ds>/train_N2_20_s<seed>.tsv (made in Part C, so it must exist)
Results: results/RQ6/<dataset>/<run>.json with the tag part=RQ6; run dirs runs/rq6/...; job ids rq6_<ds>_<run>.

  KIT=~/rq1-kit RQ6_DATASETS=adressa,ml1m python scripts/rq6_mf_jobs.py jobs > configs/rq6/jobs.csv
"""
import csv
import os
import sys

KIT = os.environ.get("KIT") or os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, KIT)

DATASETS = os.environ.get("RQ6_DATASETS", "adressa,ml1m,yelp,gowalla,amazon_book").split(",")
SEEDS = [1, 2, 3]
COND = "N2_20"


def jobs():
    from rq1kit import partc
    os.chdir(KIT)
    proto, methods = partc.load_protocol(), partc.load_methods()
    best_plain = partc.load_json(partc.BEST_PLAIN, {})
    rows = []
    for s in SEEDS:
        for ds in DATASETS:
            slots = proto["dataset_slots"].get(ds, 1)
            tf = f"train_{COND}_s{s}.tsv"
            if not os.path.isfile(os.path.join("data", ds, tf)):
                print(f"note: data/{ds}/{tf} is missing; {ds} seed {s} left out", file=sys.stderr)
                continue
            runs = [("plain", f"plain_mf_{loss}", "rq1kit.backbone", f"--loss {loss}", loss, f"Plain-{loss.upper()}")
                    for loss in ("bpr", "bce")]
            for m in methods:
                if "mf" not in m["backbones"] or ds not in m["datasets"]:
                    continue
                pick = (partc.load_json(os.path.join(partc.BEST_DIR, f"{m['name']}.json"), {}) or {}).get(ds)
                if not pick:
                    if s == SEEDS[0]:
                        print(f"note: {m['name']} has no pick on {ds}; left out", file=sys.stderr)
                    continue
                params = {k: pick[k] for k in m["grid"][0]}
                args = f"{m['base_args']} {partc.margs(params)}".strip()
                runs.append(("method", f"{m['name']}_mf", m["module"], args, m["loss"], m["display"]))
            for kind, stem, module, args, loss, display in runs:
                key = f"{ds}|mf|{loss}"
                if key not in best_plain:
                    print(f"note: best_plain has no {key}; {display} left out", file=sys.stderr)
                    continue
                bb = best_plain[key]
                name = f"{stem}_RQ6{COND}_s{s}"
                rd, res = f"runs/rq6/{ds}/{name}", f"results/RQ6/{ds}/{name}.json"
                extra = f" {proto['final_extra_args']}" if proto.get("final_extra_args") else ""
                train = (f"python -m {module} {args} --data data/{ds} --train_file {tf}"
                         f" --model mf --lr {bb['lr']} --reg {bb['reg']} "
                         f"--seed {s} --run_dir {rd}{extra}")
                ev = (f"python -m rq1kit.evaluate --data data/{ds} --train_file {tf} --topk {rd}/topk_test.npy --out {res} "
                      f"--tag part=RQ6 dataset={ds} method={display} backbone=MF-BPR cond={COND} seed={s} train_file={tf}")
                rows.append(dict(job_id=f"rq6_{ds}_{name}", cwd=".", cmd=f'bash -c "{train} && {ev}"', slots=slots))
    w = csv.DictWriter(sys.stdout, fieldnames=["job_id", "cwd", "cmd", "slots"])
    w.writeheader()
    w.writerows(rows)
    print(f"{len(rows)} RQ6 jobs", file=sys.stderr)


if __name__ == "__main__":
    what = sys.argv[1] if len(sys.argv) > 1 else ""
    {"jobs": jobs}.get(what, lambda: sys.exit(__doc__))()
