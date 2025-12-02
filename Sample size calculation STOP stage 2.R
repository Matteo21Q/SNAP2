#####################
### STOP sample size calculations
### Author: MQ, Date: 17th Nov 2025
#####################

if (packageVersion('dani')!='1.0.0') {
  library(devtools)
  install_github("Matteo21Q/dani", build_vignettes = TRUE, force=TRUE)
}
library(dani)

# Sample size requirements:

p.expected.curve<-rep(0.75,5) # Flat freq-response curve, 75% patients cured
NI.margin<-rep(-0.10,4)       # 10 pp margin no matter what the frequency
reference<-28                 # Reference is 28 days
optimal<-14                   # Optimal is 14 days
range<-c(14, 18, 21)                # Range is either  14 or 18 or 21 days
unfavourable<-F              # Outcome is favourable (cure)
treatment.levels<-c(14,18,21,24,28)       # arms: in days
M.boot<-2000                # Number of bootstrap samples 
sig.level<-0.05             # 5% one-sided
power<-0.9                   # 90% power
ltfu<-0.05                    # 5% Loss to Follow Up

set.seed(1)
sam.size<-samplesize.ROCI.binary(p.expected.curve, NI.margin, reference, 
                                 optimal, range, unfavourable,
                                 se.method="bootstrap", treatment.levels, summary.measure="RD", 
                                 tr.model="FP2.classic", M.boot, parallel="snow", n.cpus=6, sig.level,
                                 n.per.arm=100, power, print.out=T, round=T, ltfu )

