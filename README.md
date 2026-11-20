# sales-summary

`summarize.sh` prints the total units in each sales file, then the grand total.

```bash
bash summarize.sh tests/fixtures/a.csv tests/fixtures/b.csv
bash tests/run.sh      # run the tests
```

DevOps 301, class 7: you add a GitHub Actions workflow that runs the tests on every
push and pull request.
