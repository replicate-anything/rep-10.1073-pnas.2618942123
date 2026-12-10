# rep-10.1073-pnas.2618942123

Folder-backed replication of Pedersen et al. (2026), *Digital literacy alters engagement with emotionally manipulative political content on social media*
([PNAS](https://www.pnas.org/doi/10.1073/pnas.2618942123); DOI `10.1073/pnas.2618942123`).

Analysis steps follow `TikTok_gh/2_analysis.qmd`. This folder reads and writes only inside the study tree.

```r
library(replicateEverything)
list_replications("10.1073/pnas.2618942123")
run_replication("10.1073/pnas.2618942123", "fig_1")
```
