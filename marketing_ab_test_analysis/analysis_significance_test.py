from statsmodels.stats.proportion import proportions_ztest

# conversions: [ad group, psa group]
count_of_conversions = [14423, 420]

# total people: [ad group, psa group]
no_of_obs = [564577, 23524]

z_stat, p_value = proportions_ztest(count_of_conversions,no_of_obs)

print("z statistic :", z_stat)
print("p value:", p_value)

from statsmodels.stats.proportion import confint_proportions_2indep
ci_low , ci_up = confint_proportions_2indep(
    count1= 14423 , nobs1= 564577,
    count2= 420 , nobs2= 23524,
    method = 'wald'
)

print("confidence interval: " , ci_low, ci_up)
