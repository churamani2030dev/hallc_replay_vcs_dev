#for any run of R-SIDIS: run ./make_cache_link.csh <run number> Enter then run ./run_50k_coin.csh and follow steps on the screen
#For VCS/Ndelta: currently set up for run 9184 of vcs-I, ./run_full_replay.csh 9184 vcs (or pi0 for ndelta) LH2
See Inside ROOTFiles to get root files and check histograms if populated
COIN cut makes GTR histos empty if there are not really enough coin events, so take off this cut to see if those histograms actually populate if no coin cut 
