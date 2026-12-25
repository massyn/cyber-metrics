# Cyber Metrics

A library of cyber security metrics, and the scripts to measure them yourself. It is for people who have to report on security.

The library is published at [metrics.massyn.net](https://metrics.massyn.net/). To measure the metrics against your own data, [posture](https://github.com/massyn/posture) collects it, `metrics.py` scores it and a local dashboard shows the results.

## Quick start

You need Python 3.10 or later, and credentials for at least one tool that posture supports.

```bash
pip install -r requirements.txt
cp -n .env.example .env     # then fill in your credentials
posturecollect              # collect the data to data/source/
python metrics.py           # score it and write data/*.parquet
python dashboard.py         # view the results at http://127.0.0.1:5000
```

[posture's docs](https://github.com/massyn/posture/blob/main/docs/index.md) list the credentials each tool needs. Fill in only the tools you use. Metrics for the others are skipped.

To build up a score history, run `./run.sh` once a day. It collects the data and then scores it.

The dashboard has no sign-in, so keep it on your own machine.

## Where to go next

| To | Read |
|----|------|
| Browse the metrics | [metrics.massyn.net](https://metrics.massyn.net/) or [the list in this repository](00-docs/metrics.md) |
| Run one metric, or find out why one failed | [Running the metrics](metrics/README.md#running-the-metrics) |
| Write or change a metric | [Metric library](metrics/README.md) |
| Use the result files | [Data schema](schema.md) |
| Configure the dashboard | [Metrics dashboard](web/README.md) |

## Working on this repository

```bash
python -m pytest
```

`.env.example` is generated from posture's catalogue by `python generate_env_example.py`. To regenerate it on every commit, install the hook once per clone:

```bash
cp .githooks/pre-commit .git/hooks/pre-commit
```

A second hook rejects a commit message that credits an AI assistant, such as a `Co-Authored-By: Claude` line:

```bash
cp .githooks/commit-msg .git/hooks/commit-msg
```

`python generate_documentation.py` rebuilds [00-docs/metrics.md](00-docs/metrics.md) after a metric changes. [A workflow](.github/workflows/blank.yml) publishes the site to GitHub Pages on every push to `main`. To preview the site:

```bash
pip install -r docs/requirements.txt
cd docs
python generate.py
mkdocs serve
```

Report problems and suggest metrics in [GitHub Issues](https://github.com/massyn/metrics/issues). The code is under the [MIT licence](LICENSE).
