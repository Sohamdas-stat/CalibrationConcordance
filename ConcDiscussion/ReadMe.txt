
			## Concordance Project files

Main Simulation Output contained in:
model_1_fit.rds
model_2_fit.rds
model_3A_fit.rds
model_3B_fit.rds
model_3C_fit.rds
model_3D_fit.rds

Simulation with subset of instruments (for stability check):
model_1_fit_ins-1.rds (first 4 instruments)
model_2_fit_ins-1.rds (first 4 instruments)
model_3A_fit_ins-1.rds (first 4 instruments)
model_1_fit_ins-2.rds (last 6 instruments)
model_2_fit_ins-2.rds (last 6 instruments)
model_3A_fit_ins-2.rds (last 6 instruments)

Simulation without outliers (for stability check):
#model_1_fit_outlier.rds (w/o 5 outliers)
#model_2_fit_outlier.rds (w/o 5 outliers)
#model_3A_fit_outlier.rds (w/o 5 outliers)
#model_3B_fit_outlier.rds (w/o 5 outliers)
#model_3C_fit_outlier.rds (w/o 5 outliers)
#model_3D_fit_outlier.rds (w/o 5 outliers)
#model_1_fit_outlier-2.rds (w/o 10 outliers)
#model_2_fit_outlier-2.rds (w/o 10 outliers)
#model_3A_fit_outlier-2.rds (w/o 10 outliers)
#model_3B_fit_outlier-2.rds (w/o 10 outliers)
#model_3C_fit_outlier-2.rds (w/o 10 outliers)
#model_3D_fit_outlier-2.rds (w/o 10 outliers)
model_x_fit_outlier-y.rds (w/o y outlier for model x)

Model_4 floder in Downloads: contains all old outputs from Model 4

Model_x.Rmd: fits model x on full data
Model_x_ins.Rmd: fits model x on full data deleting some instruments
Model_x_outlier.Rmd: fits model x on data w/o outliers (can handle any no of outliers for both std_error or abs_error)

Secondary simulation from posterior of B and G in Model 3:
Secondary_sim.Rmd: simulates all submodels of Model 3 (based on original output from full data) and stores in a Rdata file.
Secondary_simulation.Rdata (B and G are stored in two arrays 
				for all 4 models of Model 3)

Model_compare.Rmd: Can compare all 6 models, but needs work.

Compare_three_models_simulaton.Rmd: compares submodels of Model 3 (based on secondary simualtion from original data). Boxplots B, G and sigma. [NOT GOOD RESULT]
Compare_three_models.Rmd: compares Model 1, 2, and 3 (only one). Boxplots B, G and sigma
Compare_three_models_outlier_deleted.Rmd: compares Model 1, 2, and 3 (only one). Boxplots B, G and sigma (w/o) 5 top outliers
Compare_three_models_ins.Rmd: compares Model 1, 2, and 3 (only one) (based on simulations on a subset of instruments). Can produce plots for both first 4 and last 6 instruments.

Diagnostics_all_models.Rmd: Compares the diagnostic indicators for Model 1, 2, 3 (all four) (on full data).

Residuals_three_models.Rmd: Plotting the residuals/outliers for Model 1, 2, 3 (any one).
Residual_errors.csv: File containing residual error, standardized error, B, G estimates.

WAIC.Rmd: Calculates WAIC values for all (six) models (only based on original fitted data).
