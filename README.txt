PROJECT 19 - Keeping a cold store within limits

Extract all files into the same folder and set it as the MATLAB Current
Folder. Open main.mlx and click Run All. Save after running to keep outputs.
The live script uses the R2025b format of the Project 6 template.
Base MATLAB only. No external data or toolboxes are needed.

main.mlx           Settings, validation, pilot, main results and intervals
simulateDays.m     Select cooler status, then update both temperatures
thermostat.m       Switch at -19 and -21 C, keep the old status in between
dailyFractions.m   Count end readings outside the band and slots with cooling

The store starts at -21 C. Limits are -22 and -18 C, both included.
Each day has 96 steps of 15 minutes. Net drift is +1 C/h off and -1 C/h on.
Fixed timing repeats 2 hours off and 2 hours on. Noise scales are 0.5 and
1.0 C/sqrt(hour). The two rules share the same shocks within each day.
Section 2 uses seed 41. Section 4 resets the Twister generator to 42.
The main study continues that stream with fresh draws after the pilot.
Run the sections in order. The 500-day pilot determines the main sample size.

Section 3 checks the switching logic and noise-free cycle. Compare the
sample means and variances in section 4 with the targets in section 3.
Section 6 reports rates in percent and paired differences with approximate
95% intervals in percentage points. Check the achieved margin against 1 pp.
Section 7 interprets the results for each noise level.

Course source: Stochastic Processes and Simulations, pp. 3-5 and 24.

The narrative reports the reference run with the supplied settings.
Run All to generate the figures and tables. Changing settings or seeds
will not automatically update the written interpretation.
