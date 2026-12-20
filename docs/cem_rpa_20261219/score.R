# Scale-free scoring of CEM arms vs RPA North (PREREG.md). BAU scenario, mean_carbon_mean per condition (aboveground, per-acre).
args <- commandArgs(TRUE); arm <- args[1]
res <- list()
for (s in c("ME","NH","VT","MI","WI","MN")) {
  f <- Sys.glob(file.path(sprintf("out_%s_%s", arm, s), "*", "ci_summaries.csv"))
  if (!length(f)) next
  x <- read.csv(f[1]); x <- x[x$scenario=="BAU",]; x <- x[order(x$cycle),]
  C <- x$mean_carbon_mean; n <- length(C)
  ph <- diff(C)/head(C,-1)           # per-cycle relative change
  res[[s]] <- data.frame(state=s, arm=arm, C1=C[1], C10=C[n], M1=C[n]/C[1],
     M2_pct_per_yr=100*(C[n]/C[1])^(1/(5*(n-1)))-100, M3=mean(tail(ph,3))/mean(head(ph,3)),
     harvest_c1=x$harvest_rate_mean[1], harvest_mean=mean(x$harvest_rate_mean), plant_mean=mean(x$plant_rate_mean))
}
out <- do.call(rbind, res); print(out, digits=3, row.names=FALSE)
write.csv(out, sprintf("score_%s.csv", arm), row.names=FALSE)
