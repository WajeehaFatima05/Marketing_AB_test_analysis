from statsmodels.stats.proportion import proportions_ztest

conversions = [14423, 420]
total = [564577, 23524]

z_stat, p_value = proportions_ztest(conversions,total)

print("z statistic :", z_stat)
print("p value:", p_value)

from statsmodels.stats.proportion import confint_proportions_2indep
ci_low , ci_up = confint_proportions_2indep(
    count1= 14423 , nobs1= 564577,
    count2= 420 , nobs2= 23524,
    method = 'wald'
)

print("confidence interval: " , ci_low, ci_up)