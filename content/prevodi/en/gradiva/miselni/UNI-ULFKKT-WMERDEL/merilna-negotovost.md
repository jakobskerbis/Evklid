---
izvirnik: fdb4d984411e
avtor: AI
stanje: osnutek
---
- Repeatability
  - same operator, instrument, procedure, short time
  - the spread is measured by the standard deviation $s$
  - reproducibility: another operator or day
- Uncertainty of the mean
  - $u_A = s/\sqrt{n}$, type A
  - mistake: $s$ instead of $u_A$
- Calibration
  - comparison with a standard of known value
  - correction $K$ = reference − reading
  - repeats do not remove an offset
- Type B evaluation
  - tolerance, calibration certificate, resolution
  - limit $\pm a$: $u_B = a/\sqrt{3}$
- Uncertainty budget
  - $u_c = \sqrt{u_1^2 + u_2^2 + u_3^2}$
  - mistake: adding directly
- Expanded uncertainty
  - $U = k \cdot u_c$, usually $k = 2$
  - interval $\bar{x} \pm U$, approximately $95\,\%$
- Measurement report
  - instrument, calibration, procedure, conditions
  - result $\bar{x} \pm U$ with a unit and $k$
  - comparison with a limit takes $U$ into account
