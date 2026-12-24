import V14Appendix
/- The statements of COVERAGE.tsv with their types and axioms, in the order of the paper. The module V14Appendix imports
   every module of this archive. Run from the directory Witsenhausen-v14, after building all labels:
       lake env python3 ../Witsenhausen-v14-appendix/build.py inspect ../Witsenhausen-v14-appendix/Inspect.lean -/
set_option autoImplicit false
#check @Wits.Gaussian.V14.Linear.last_two_coefficients_can_vanish
#print axioms Wits.Gaussian.V14.Linear.last_two_coefficients_can_vanish
#check @Wits.Gaussian.V14.Linear.vanishing_range
#print axioms Wits.Gaussian.V14.Linear.vanishing_range
#check @Wits.Gaussian.V14.Lc.below_seven_tenths
#print axioms Wits.Gaussian.V14.Lc.below_seven_tenths
#check @Wits.Gaussian.V14.Lc.row1_360
#print axioms Wits.Gaussian.V14.Lc.row1_360
#check @Wits.Gaussian.V14.Lc.row2_360
#print axioms Wits.Gaussian.V14.Lc.row2_360
#check @Wits.Gaussian.V14.Lc.row3_360
#print axioms Wits.Gaussian.V14.Lc.row3_360
#check @Wits.Gaussian.V14.Lc.row4_360
#print axioms Wits.Gaussian.V14.Lc.row4_360
#check @Wits.Gaussian.V14.Lc.row5_360
#print axioms Wits.Gaussian.V14.Lc.row5_360
#check @Wits.Gaussian.V14.LevelCosts.costs_decrease
#print axioms Wits.Gaussian.V14.LevelCosts.costs_decrease
#check @Wits.Gaussian.V14.FinitePoints.limit_points_optimal
#print axioms Wits.Gaussian.V14.FinitePoints.limit_points_optimal
#check @Wits.Gaussian.V14.FinitePoints.entire_sequence
#print axioms Wits.Gaussian.V14.FinitePoints.entire_sequence
#check @Wits.Gaussian.V14.FinitePoints.entire_sequence_probability
#print axioms Wits.Gaussian.V14.FinitePoints.entire_sequence_probability
#check @Wits.Gaussian.V14.Consta.level_lower
#print axioms Wits.Gaussian.V14.Consta.level_lower
#check @Wits.Gaussian.V14.Consta.average_cost
#print axioms Wits.Gaussian.V14.Consta.average_cost
#check @Wits.Gaussian.V14.Consta.best_constant
#print axioms Wits.Gaussian.V14.Consta.best_constant
#check @Wits.Gaussian.V14.Consta.pool_identity
#print axioms Wits.Gaussian.V14.Consta.pool_identity
#check @Wits.Gaussian.V14.Lc.row2_90
#print axioms Wits.Gaussian.V14.Lc.row2_90
#check @Wits.Gaussian.V14.Lc.row2_180
#print axioms Wits.Gaussian.V14.Lc.row2_180
#check @Wits.Gaussian.V14.Lc.row2_720
#print axioms Wits.Gaussian.V14.Lc.row2_720
#check @Wits.Gaussian.V14.Early.Entropy.fitted_entropy
#print axioms Wits.Gaussian.V14.Early.Entropy.fitted_entropy
#check @Wits.Gaussian.V14.Early.Entropy.ordered
#print axioms Wits.Gaussian.V14.Early.Entropy.ordered
#check @Wits.Gaussian.V14.Early.Entropy.a_square
#print axioms Wits.Gaussian.V14.Early.Entropy.a_square
#check @Wits.Gaussian.V14.Early.Entropy.size_bound
#print axioms Wits.Gaussian.V14.Early.Entropy.size_bound
#check @Wits.Gaussian.V14.Early.Entropy.radius_small
#print axioms Wits.Gaussian.V14.Early.Entropy.radius_small
#check @Wits.Gaussian.V14.Early.Entropy.retain
#print axioms Wits.Gaussian.V14.Early.Entropy.retain
#check @Wits.Gaussian.V14.Consta.pair_supremum
#print axioms Wits.Gaussian.V14.Consta.pair_supremum
#check @Wits.Gaussian.V14.Consta.pair_right_side
#print axioms Wits.Gaussian.V14.Consta.pair_right_side
#check @Wits.Gaussian.V14.Early.Vector.vector_equiv
#print axioms Wits.Gaussian.V14.Early.Vector.vector_equiv
#check @Wits.Gaussian.V14.Early.Vector.scalar_over_vector
#print axioms Wits.Gaussian.V14.Early.Vector.scalar_over_vector
#check @Wits.Gaussian.V14.Early.Vector.minimization
#print axioms Wits.Gaussian.V14.Early.Vector.minimization
#check @Wits.Gaussian.V14.Early.Vector.minimum_equiv
#print axioms Wits.Gaussian.V14.Early.Vector.minimum_equiv
#check @Wits.Gaussian.V14.Early.Vector.ceiling_classical
#print axioms Wits.Gaussian.V14.Early.Vector.ceiling_classical
#check @Wits.Gaussian.V14.Early.Vector.ceiling_every
#print axioms Wits.Gaussian.V14.Early.Vector.ceiling_every
#check @Wits.Gaussian.V14.Early.Tilt.moments
#print axioms Wits.Gaussian.V14.Early.Tilt.moments
#check @Wits.Gaussian.V14.Consta.all_moments
#print axioms Wits.Gaussian.V14.Consta.all_moments
#check @Wits.Gaussian.V14.Early.Tilt.holder
#print axioms Wits.Gaussian.V14.Early.Tilt.holder
#check @Wits.Gaussian.V14.Early.Tilt.display_2103
#print axioms Wits.Gaussian.V14.Early.Tilt.display_2103
#check @Wits.Gaussian.V14.Early.Tilt.gaussian_integral
#print axioms Wits.Gaussian.V14.Early.Tilt.gaussian_integral
#check @Wits.Gaussian.V14.Early.Tilt.B_asymptotic
#print axioms Wits.Gaussian.V14.Early.Tilt.B_asymptotic
#check @Wits.Gaussian.V14.Early.Tilt.test_pair
#print axioms Wits.Gaussian.V14.Early.Tilt.test_pair
#check @Wits.Gaussian.V14.Early.Tilt.display_2111
#print axioms Wits.Gaussian.V14.Early.Tilt.display_2111
#check @Wits.Gaussian.V14.Early.Tilt.display_2114
#print axioms Wits.Gaussian.V14.Early.Tilt.display_2114
#check @Wits.Gaussian.V14.Early.Tilt.weak_limits
#print axioms Wits.Gaussian.V14.Early.Tilt.weak_limits
#check @Wits.Gaussian.V14.Early.Tilt.value_unchanged
#print axioms Wits.Gaussian.V14.Early.Tilt.value_unchanged
#check @Wits.Gaussian.V14.Early.Tilt.two_ratios
#print axioms Wits.Gaussian.V14.Early.Tilt.two_ratios
#check @Wits.Gaussian.V14.ramp_attained
#print axioms Wits.Gaussian.V14.ramp_attained
#check @Wits.Gaussian.V14.ramp_attained_usc
#print axioms Wits.Gaussian.V14.ramp_attained_usc
#check @Wits.Gaussian.V14.ramp_translate
#print axioms Wits.Gaussian.V14.ramp_translate
#check @Wits.Gaussian.V14.ramp_facts
#print axioms Wits.Gaussian.V14.ramp_facts
#check @Wits.Gaussian.V14.Consta.finite_signal_cost
#print axioms Wits.Gaussian.V14.Consta.finite_signal_cost
#check @Wits.Gaussian.V14.Tables.first_switches
#print axioms Wits.Gaussian.V14.Tables.first_switches
#check @Wits.Gaussian.V14.Consta.machin
#print axioms Wits.Gaussian.V14.Consta.machin
#check @Wits.Gaussian.V14.Consta.trapezoid_factor
#print axioms Wits.Gaussian.V14.Consta.trapezoid_factor
#check @Wits.Gaussian.V14.Consta.trapezoid_errors
#print axioms Wits.Gaussian.V14.Consta.trapezoid_errors
#check @Wits.Gaussian.V14.Early.denominator_tail
#print axioms Wits.Gaussian.V14.Early.denominator_tail
#check @Wits.Gaussian.V14.Early.numerator_factor
#print axioms Wits.Gaussian.V14.Early.numerator_factor
#check @Wits.Gaussian.V14.Early.numerator_tail
#print axioms Wits.Gaussian.V14.Early.numerator_tail
#check @Wits.Gaussian.V14.Early.squaring_factors
#print axioms Wits.Gaussian.V14.Early.squaring_factors
#check @Wits.Gaussian.V14.Early.squaring_literal
#print axioms Wits.Gaussian.V14.Early.squaring_literal
#check @Wits.Gaussian.V14.Mid.tex2884
#print axioms Wits.Gaussian.V14.Mid.tex2884
#check @Wits.Gaussian.V14.Mid.sine_comparison
#print axioms Wits.Gaussian.V14.Mid.sine_comparison
#check @Wits.Gaussian.V14.Mid.dirichlet_poincare
#print axioms Wits.Gaussian.V14.Mid.dirichlet_poincare
#check @Wits.Gaussian.V14.Consta.guard_reach
#print axioms Wits.Gaussian.V14.Consta.guard_reach
#check @Wits.Gaussian.V14.Consta.triangular_moments
#print axioms Wits.Gaussian.V14.Consta.triangular_moments
#check @Wits.Gaussian.V14.Consta.hat_mass
#print axioms Wits.Gaussian.V14.Consta.hat_mass
#check @Wits.Gaussian.V14.Midb.path_minimum
#print axioms Wits.Gaussian.V14.Midb.path_minimum
#check @Wits.Gaussian.V14.Midb.one_below
#print axioms Wits.Gaussian.V14.Midb.one_below
#check @Wits.Gaussian.V14.Midb.comparison
#print axioms Wits.Gaussian.V14.Midb.comparison
#check @Wits.Gaussian.V14.Consta.rounding_budget
#print axioms Wits.Gaussian.V14.Consta.rounding_budget
#check @Wits.Gaussian.V14.Consta.trapezoid_errors_65
#print axioms Wits.Gaussian.V14.Consta.trapezoid_errors_65
#check @Wits.Gaussian.V14.Consta.Omitted.omitted_mass
#print axioms Wits.Gaussian.V14.Consta.Omitted.omitted_mass
#check @Wits.Gaussian.V14.Midb.second_comparison
#print axioms Wits.Gaussian.V14.Midb.second_comparison
#check @Wits.Gaussian.V14.Midb.two_below
#print axioms Wits.Gaussian.V14.Midb.two_below
#check @Wits.Gaussian.Local.Low.GridBound.Second.all_scalar
#print axioms Wits.Gaussian.Local.Low.GridBound.Second.all_scalar
#check @Wits.Gaussian.Local.Low.GridBound.Second.certified
#print axioms Wits.Gaussian.Local.Low.GridBound.Second.certified
#check @Wits.Gaussian.Local.Low.GridBound.Second.second_rows
#print axioms Wits.Gaussian.Local.Low.GridBound.Second.second_rows
#check @Wits.Gaussian.V14.Midb.source_rounded
#print axioms Wits.Gaussian.V14.Midb.source_rounded
#check @Wits.Gaussian.V14.Midb.marked_minima
#print axioms Wits.Gaussian.V14.Midb.marked_minima
#check @Wits.Gaussian.V14.Midb.row_four
#print axioms Wits.Gaussian.V14.Midb.row_four
#check @Wits.Gaussian.V14.Midb.interpolants
#print axioms Wits.Gaussian.V14.Midb.interpolants
#check @Wits.Gaussian.V14.Midb.row_five
#print axioms Wits.Gaussian.V14.Midb.row_five
#check @Wits.Gaussian.V14.Midb.outward_minima
#print axioms Wits.Gaussian.V14.Midb.outward_minima
#check @Wits.Gaussian.V14.Mid.tex3189
#print axioms Wits.Gaussian.V14.Mid.tex3189
#check @Wits.Gaussian.V14.Mid.quadratic_least
#print axioms Wits.Gaussian.V14.Mid.quadratic_least
#check @Wits.Gaussian.V14.Mid.coarse_coefficients
#print axioms Wits.Gaussian.V14.Mid.coarse_coefficients
#check @Wits.Gaussian.V14.Consta.Bin.integral_decreases
#print axioms Wits.Gaussian.V14.Consta.Bin.integral_decreases
#check @Wits.Gaussian.V14.Consta.Bin.printed_excess
#print axioms Wits.Gaussian.V14.Consta.Bin.printed_excess
#check @Wits.Gaussian.V14.Consta.Cells.first_test
#print axioms Wits.Gaussian.V14.Consta.Cells.first_test
#check @Wits.Gaussian.V14.Mid.tex3230_gap_located
#print axioms Wits.Gaussian.V14.Mid.tex3230_gap_located
#check @Wits.Gaussian.V14.Mid.central_gap_located
#print axioms Wits.Gaussian.V14.Mid.central_gap_located
#check @Wits.Gaussian.V14.Consta.Cells.second_test
#print axioms Wits.Gaussian.V14.Consta.Cells.second_test
#check @Wits.Gaussian.V14.Consta.Cells.third_test
#print axioms Wits.Gaussian.V14.Consta.Cells.third_test
#check @Wits.Gaussian.V14.Consta.Cells.third_tail
#print axioms Wits.Gaussian.V14.Consta.Cells.third_tail
#check @Wits.Gaussian.V14.Consta.printed_denominators
#print axioms Wits.Gaussian.V14.Consta.printed_denominators
#check @Wits.Gaussian.V14.Early.Tails.three_tails
#print axioms Wits.Gaussian.V14.Early.Tails.three_tails
#check @Wits.Gaussian.V14.Early.Tails.tilt_right
#print axioms Wits.Gaussian.V14.Early.Tails.tilt_right
#check @Wits.Gaussian.V14.Early.Tails.grad_right
#print axioms Wits.Gaussian.V14.Early.Tails.grad_right
#check @Wits.Gaussian.V14.Early.Tails.tilt_left
#print axioms Wits.Gaussian.V14.Early.Tails.tilt_left
#check @Wits.Gaussian.V14.Early.Tails.grad_left
#print axioms Wits.Gaussian.V14.Early.Tails.grad_left
#check @Wits.Gaussian.V14.Early.Tails.curv_tail
#print axioms Wits.Gaussian.V14.Early.Tails.curv_tail
#check @Wits.Gaussian.V14.Consta.past_mean
#print axioms Wits.Gaussian.V14.Consta.past_mean
#check @Wits.Gaussian.V14.Consta.present_mass
#print axioms Wits.Gaussian.V14.Consta.present_mass
#check @Wits.Gaussian.V14.Consta.deficit_number
#print axioms Wits.Gaussian.V14.Consta.deficit_number
#check @Wits.Gaussian.V14.Consta.harmonic_square
#print axioms Wits.Gaussian.V14.Consta.harmonic_square
#check @Wits.Gaussian.V14.Consta.posterior_distance
#print axioms Wits.Gaussian.V14.Consta.posterior_distance
#check @Wits.Gaussian.V14.Consta.Pass.two_side_curve
#print axioms Wits.Gaussian.V14.Consta.Pass.two_side_curve
#check @Wits.Gaussian.V14.Consta.central_row
#print axioms Wits.Gaussian.V14.Consta.central_row
#check @Wits.Gaussian.V14.Consta.Program.packets_exterior
#print axioms Wits.Gaussian.V14.Consta.Program.packets_exterior
#check @Wits.Gaussian.V14.Consta.Program.packets_central
#print axioms Wits.Gaussian.V14.Consta.Program.packets_central
#check @Wits.Gaussian.V14.Consta.Pass.printed_curvature
#print axioms Wits.Gaussian.V14.Consta.Pass.printed_curvature
#check @Wits.Gaussian.V14.Consta.Pass.printed_pass
#print axioms Wits.Gaussian.V14.Consta.Pass.printed_pass
#check @Wits.Gaussian.V14.Tables.Travel.first_test_named
#print axioms Wits.Gaussian.V14.Tables.Travel.first_test_named
#check @Wits.Gaussian.V14.Tables.Travel.second_test_named
#print axioms Wits.Gaussian.V14.Tables.Travel.second_test_named
#check @Wits.Gaussian.V14.Tables.Heights.survivals_decrease
#print axioms Wits.Gaussian.V14.Tables.Heights.survivals_decrease
#check @Wits.Gaussian.V14.Tables.Heights.surv_ge
#print axioms Wits.Gaussian.V14.Tables.Heights.surv_ge
#check @Wits.Gaussian.V14.Tables.Heights.height_sums
#print axioms Wits.Gaussian.V14.Tables.Heights.height_sums
#check @Wits.Gaussian.V14.Tables.Heights.heights_hold
#print axioms Wits.Gaussian.V14.Tables.Heights.heights_hold
#check @Wits.Gaussian.V14.Early.Curve.text_integrand
#print axioms Wits.Gaussian.V14.Early.Curve.text_integrand
#check @Wits.Gaussian.V14.Early.Curve.text_far
#print axioms Wits.Gaussian.V14.Early.Curve.text_far
#check @Wits.Gaussian.V14.Early.Curve.text_dual
#print axioms Wits.Gaussian.V14.Early.Curve.text_dual
#check @Wits.Gaussian.V14.Consta.trial_values
#print axioms Wits.Gaussian.V14.Consta.trial_values
#check @Wits.Gaussian.V14.Consta.Trial.approximate_values
#print axioms Wits.Gaussian.V14.Consta.Trial.approximate_values
#check @Wits.Gaussian.V14.Consta.Trial.stored_values
#print axioms Wits.Gaussian.V14.Consta.Trial.stored_values
#check @Wits.Gaussian.V14.Consta.printed_minima
#print axioms Wits.Gaussian.V14.Consta.printed_minima
#check @Wits.Gaussian.V14.Consta.Program.local_minima
#print axioms Wits.Gaussian.V14.Consta.Program.local_minima
#check @Wits.Gaussian.V14.Consta.Program.local_tail
#print axioms Wits.Gaussian.V14.Consta.Program.local_tail
#check @Wits.Gaussian.V14.Consta.Far.band_bounds
#print axioms Wits.Gaussian.V14.Consta.Far.band_bounds
#check @Wits.Gaussian.V14.Consta.Far.far_numbers
#print axioms Wits.Gaussian.V14.Consta.Far.far_numbers
#check @Wits.Gaussian.V14.Consta.Program.far_bounds
#print axioms Wits.Gaussian.V14.Consta.Program.far_bounds
#check @Wits.Gaussian.V14.Consta.inward_table
#print axioms Wits.Gaussian.V14.Consta.inward_table
#check @Wits.Gaussian.V14.Consta.inward_mean
#print axioms Wits.Gaussian.V14.Consta.inward_mean
#check @Wits.Gaussian.V14.Consta.cut_ratio
#print axioms Wits.Gaussian.V14.Consta.cut_ratio
#check @Wits.Gaussian.V14.Consta.simpson_allowance
#print axioms Wits.Gaussian.V14.Consta.simpson_allowance
#check @Wits.Gaussian.V14.Mid.tex4628
#print axioms Wits.Gaussian.V14.Mid.tex4628
#check @Wits.Gaussian.V14.Mid.factors
#print axioms Wits.Gaussian.V14.Mid.factors
#check @Wits.Gaussian.V14.Mid.table_factors
#print axioms Wits.Gaussian.V14.Mid.table_factors
#check @Wits.Gaussian.V14.Mid.pressure_normalized
#print axioms Wits.Gaussian.V14.Mid.pressure_normalized
#check @Wits.Gaussian.V14.Consta.Prior.branch_variance
#print axioms Wits.Gaussian.V14.Consta.Prior.branch_variance
#check @Wits.Gaussian.V14.Consta.Prior.uniform_variance
#print axioms Wits.Gaussian.V14.Consta.Prior.uniform_variance
#check @Wits.Gaussian.V14.Consta.Prior.mesh_variance
#print axioms Wits.Gaussian.V14.Consta.Prior.mesh_variance
#check @V14Printed.Rank.majorant_and_inverse
#print axioms V14Printed.Rank.majorant_and_inverse
#check @V14Printed.Rank.relative_error
#print axioms V14Printed.Rank.relative_error
#check @V14Printed.Rank.fourth_le
#print axioms V14Printed.Rank.fourth_le
#check @V14Printed.Rank.panel_ratio
#print axioms V14Printed.Rank.panel_ratio
#check @V14Printed.Rank.odds_increasing
#print axioms V14Printed.Rank.odds_increasing
#check @V14Printed.Rank.rounding_exact
#print axioms V14Printed.Rank.rounding_exact
#check @V14Printed.Rank.radius_covers
#print axioms V14Printed.Rank.radius_covers
#check @V14Printed.Rank.bins_fill
#print axioms V14Printed.Rank.bins_fill
#check @V14Printed.Rank.cell_mass
#print axioms V14Printed.Rank.cell_mass
#check @V14Printed.Rank.looser_factors
#print axioms V14Printed.Rank.looser_factors
#check @V14Printed.Rank.omitted_integral
#print axioms V14Printed.Rank.omitted_integral
#check @V14Printed.Rank.omitted_cost
#print axioms V14Printed.Rank.omitted_cost
#check @V14Printed.Rank.omitted_inward
#print axioms V14Printed.Rank.omitted_inward
#check @V14Printed.Rank.interpolation_encloses
#print axioms V14Printed.Rank.interpolation_encloses
#check @V14Printed.Rank.shared_encloses
#print axioms V14Printed.Rank.shared_encloses
#check @V14Printed.Rank.shared_numerator
#print axioms V14Printed.Rank.shared_numerator
#check @V14Printed.Rank.theta_bin
#print axioms V14Printed.Rank.theta_bin
#check @V14Printed.Rank.evaluation_at_left
#print axioms V14Printed.Rank.evaluation_at_left
#check @V14Printed.Rank.log_change
#print axioms V14Printed.Rank.log_change
#check @V14Printed.Rank.leading_change
#print axioms V14Printed.Rank.leading_change
#check @V14Printed.Rank.coefficient_enclosed
#print axioms V14Printed.Rank.coefficient_enclosed
#check @V14Printed.Rank.basis_bounds
#print axioms V14Printed.Rank.basis_bounds
#check @V14Printed.Rank.argument_range
#print axioms V14Printed.Rank.argument_range
#check @Wits.Gaussian.V14.Consta.ArcMean.arc_mean_speed
#print axioms Wits.Gaussian.V14.Consta.ArcMean.arc_mean_speed
#check @Wits.Gaussian.V14.Consta.ArcMean.outer_mean_speed
#print axioms Wits.Gaussian.V14.Consta.ArcMean.outer_mean_speed
#check @Wits.Gaussian.V14.Consta.ArcMean.mean_allowance
#print axioms Wits.Gaussian.V14.Consta.ArcMean.mean_allowance
#check @V14Printed.Rank.fixed_partition
#print axioms V14Printed.Rank.fixed_partition
#check @V14Printed.Rank.receiver_envelopes
#print axioms V14Printed.Rank.receiver_envelopes
#check @V14Printed.Rank.same_pair
#print axioms V14Printed.Rank.same_pair
#check @V14Printed.Rank.cross_pair
#print axioms V14Printed.Rank.cross_pair
#check @V14Printed.Rank.debit_lt
#print axioms V14Printed.Rank.debit_lt
#check @V14Printed.Rank.step_width
#print axioms V14Printed.Rank.step_width
#check @V14Printed.Rank.two_steps_back
#print axioms V14Printed.Rank.two_steps_back
#check @V14Printed.Rank.central_switch
#print axioms V14Printed.Rank.central_switch
#check @V14Printed.Rank.first_exterior
#print axioms V14Printed.Rank.first_exterior
#check @V14Printed.Rank.terminal_switch
#print axioms V14Printed.Rank.terminal_switch
#check @Wits.Gaussian.V14.Nums.Last.twelve_slope
#print axioms Wits.Gaussian.V14.Nums.Last.twelve_slope
#check @Wits.Gaussian.V14.Nums.Last.twelve_price
#print axioms Wits.Gaussian.V14.Nums.Last.twelve_price
#check @Wits.Gaussian.V14.Nums.linear_term
#print axioms Wits.Gaussian.V14.Nums.linear_term
#check @Wits.Gaussian.V14.Nums.Half.arc_original
#print axioms Wits.Gaussian.V14.Nums.Half.arc_original
#check @Wits.Gaussian.V14.Nums.Half.arc_extended
#print axioms Wits.Gaussian.V14.Nums.Half.arc_extended
#check @Wits.Gaussian.V14.Nums.Half.wide_panel
#print axioms Wits.Gaussian.V14.Nums.Half.wide_panel
#check @Wits.Gaussian.V14.Nums.Half.local_panel
#print axioms Wits.Gaussian.V14.Nums.Half.local_panel
#check @Wits.Gaussian.V14.Nums.Last.motion_original
#print axioms Wits.Gaussian.V14.Nums.Last.motion_original
#check @Wits.Gaussian.V14.Nums.Last.motion_extended
#print axioms Wits.Gaussian.V14.Nums.Last.motion_extended
#check @Wits.Gaussian.V14.Nums.Last.motion_wide
#print axioms Wits.Gaussian.V14.Nums.Last.motion_wide
#check @Wits.Gaussian.V14.Nums.Last.motion_local
#print axioms Wits.Gaussian.V14.Nums.Last.motion_local
#check @Wits.Gaussian.V14.Nums.Tail.arc_omitted
#print axioms Wits.Gaussian.V14.Nums.Tail.arc_omitted
#check @Wits.Gaussian.V14.Nums.Tail.wide_omitted
#print axioms Wits.Gaussian.V14.Nums.Tail.wide_omitted
#check @Wits.Gaussian.V14.Nums.Tail.loc_omitted
#print axioms Wits.Gaussian.V14.Nums.Tail.loc_omitted
#check @Wits.Gaussian.V14.Nums.Tail.arc_force
#print axioms Wits.Gaussian.V14.Nums.Tail.arc_force
#check @Wits.Gaussian.V14.Nums.Tail.wide_force
#print axioms Wits.Gaussian.V14.Nums.Tail.wide_force
#check @Wits.Gaussian.V14.Nums.Tail.dominated
#print axioms Wits.Gaussian.V14.Nums.Tail.dominated
#check @Wits.Gaussian.V14.Nums.Tail.arc_tails
#print axioms Wits.Gaussian.V14.Nums.Tail.arc_tails
#check @Wits.Gaussian.V14.Nums.Tail.wide_tails
#print axioms Wits.Gaussian.V14.Nums.Tail.wide_tails
#check @Wits.Gaussian.V14.Nums.Tail.local_tails
#print axioms Wits.Gaussian.V14.Nums.Tail.local_tails
#check @Wits.Gaussian.V14.Nums.Tail.local_omitted
#print axioms Wits.Gaussian.V14.Nums.Tail.local_omitted
#check @Wits.Gaussian.V14.Nums.Cubic.observation_tails
#print axioms Wits.Gaussian.V14.Nums.Cubic.observation_tails
#check @Wits.Gaussian.V14.Nums.Slope.posterior_slope
#print axioms Wits.Gaussian.V14.Nums.Slope.posterior_slope
#check @Wits.Gaussian.V14.Nums.Slope.ell_rates
#print axioms Wits.Gaussian.V14.Nums.Slope.ell_rates
#check @Wits.Gaussian.V14.Nums.weight_argument
#print axioms Wits.Gaussian.V14.Nums.weight_argument
#check @Wits.Gaussian.V14.Nums.argument_totals
#print axioms Wits.Gaussian.V14.Nums.argument_totals
#check @Wits.Gaussian.V14.Nums.Half.source_piece
#print axioms Wits.Gaussian.V14.Nums.Half.source_piece
#check @Wits.Gaussian.V14.Nums.Cubic.retained_numbers
#print axioms Wits.Gaussian.V14.Nums.Cubic.retained_numbers
#check @Wits.Gaussian.V14.Nums.Half.mass_number
#print axioms Wits.Gaussian.V14.Nums.Half.mass_number
#check @Wits.Gaussian.V14.Nums.Half.half_sum
#print axioms Wits.Gaussian.V14.Nums.Half.half_sum
#check @Wits.Gaussian.V14.Nums.Cubic.terminal_mass
#print axioms Wits.Gaussian.V14.Nums.Cubic.terminal_mass
#check @Wits.Gaussian.V14.Nums.Cubic.half_denominator
#print axioms Wits.Gaussian.V14.Nums.Cubic.half_denominator
#check @Wits.Gaussian.V14.Nums.Last.sizes_original
#print axioms Wits.Gaussian.V14.Nums.Last.sizes_original
#check @Wits.Gaussian.V14.Nums.Last.sizes_extended
#print axioms Wits.Gaussian.V14.Nums.Last.sizes_extended
#check @Wits.Gaussian.V14.Nums.Last.sizes_wide
#print axioms Wits.Gaussian.V14.Nums.Last.sizes_wide
#check @Wits.Gaussian.V14.Nums.Last.sizes_local
#print axioms Wits.Gaussian.V14.Nums.Last.sizes_local
#check @Wits.Gaussian.V14.Early.Mesh.far_tail
#print axioms Wits.Gaussian.V14.Early.Mesh.far_tail
#check @Wits.Gaussian.V14.Early.Mesh.fraction
#print axioms Wits.Gaussian.V14.Early.Mesh.fraction
#check @Wits.Gaussian.V14.Early.Mesh.receiver_le
#print axioms Wits.Gaussian.V14.Early.Mesh.receiver_le
#check @Wits.Gaussian.V14.Early.Mesh.modulus
#print axioms Wits.Gaussian.V14.Early.Mesh.modulus
#check @Wits.Gaussian.V14.Nums.local_132
#print axioms Wits.Gaussian.V14.Nums.local_132
#check @Wits.Gaussian.V14.Early.Mesh.row_mesh
#print axioms Wits.Gaussian.V14.Early.Mesh.row_mesh
#check @Wits.Gaussian.V14.Early.Mesh.arc_132
#print axioms Wits.Gaussian.V14.Early.Mesh.arc_132
#check @Wits.Gaussian.V14.Early.Mesh.wide_132
#print axioms Wits.Gaussian.V14.Early.Mesh.wide_132
#check @Wits.Gaussian.V14.Early.Mesh.local_168
#print axioms Wits.Gaussian.V14.Early.Mesh.local_168
#check @Wits.Gaussian.V14.Nums.strip_exponents
#print axioms Wits.Gaussian.V14.Nums.strip_exponents
#check @Wits.Gaussian.V14.Nums.trapezoid_numbers
#print axioms Wits.Gaussian.V14.Nums.trapezoid_numbers
#check @Wits.Gaussian.V14.Early.Mesh.Keep.mesh_tail
#print axioms Wits.Gaussian.V14.Early.Mesh.Keep.mesh_tail
#check @Wits.Gaussian.V14.Early.Mesh.Keep.integral_tail
#print axioms Wits.Gaussian.V14.Early.Mesh.Keep.integral_tail
#check @Wits.Gaussian.V14.Early.Mesh.omission_132
#print axioms Wits.Gaussian.V14.Early.Mesh.omission_132
#check @Wits.Gaussian.V14.Early.Mesh.omission_168
#print axioms Wits.Gaussian.V14.Early.Mesh.omission_168
#check @Wits.Gaussian.V14.Early.Mesh.local_omitted
#print axioms Wits.Gaussian.V14.Early.Mesh.local_omitted
#check @Wits.Gaussian.V14.Early.Mesh.Keep.keep
#print axioms Wits.Gaussian.V14.Early.Mesh.Keep.keep
#check @Wits.Gaussian.V14.Early.Mesh.arc_density
#print axioms Wits.Gaussian.V14.Early.Mesh.arc_density
#check @Wits.Gaussian.V14.Early.Mesh.wide_density
#print axioms Wits.Gaussian.V14.Early.Mesh.wide_density
#check @Wits.Gaussian.V14.Early.Mesh.local_density
#print axioms Wits.Gaussian.V14.Early.Mesh.local_density
#check @Wits.Gaussian.V14.Early.Mesh.Keep.arc_keep
#print axioms Wits.Gaussian.V14.Early.Mesh.Keep.arc_keep
#check @Wits.Gaussian.V14.Early.Mesh.Keep.wide_keep
#print axioms Wits.Gaussian.V14.Early.Mesh.Keep.wide_keep
#check @Wits.Gaussian.V14.Early.Mesh.Keep.local_keep
#print axioms Wits.Gaussian.V14.Early.Mesh.Keep.local_keep
#check @Wits.Gaussian.V14.Early.Mesh.Keep.joint_weight
#print axioms Wits.Gaussian.V14.Early.Mesh.Keep.joint_weight
#check @Wits.Gaussian.V14.Early.Account.factored
#print axioms Wits.Gaussian.V14.Early.Account.factored
#check @Wits.Gaussian.V14.Nums.Last.local_squares
#print axioms Wits.Gaussian.V14.Nums.Last.local_squares
#check @Wits.Gaussian.V14.Nums.Last.local_angle
#print axioms Wits.Gaussian.V14.Nums.Last.local_angle
#check @Wits.Gaussian.V14.Early.Mesh.Thirteen.same_columns
#print axioms Wits.Gaussian.V14.Early.Mesh.Thirteen.same_columns
#check @Wits.Gaussian.V14.Early.Frozen.integrand
#print axioms Wits.Gaussian.V14.Early.Frozen.integrand
#check @Wits.Gaussian.V14.Early.Frozen.source_form
#print axioms Wits.Gaussian.V14.Early.Frozen.source_form
#check @Wits.Gaussian.V14.Early.Frozen.rate_literal
#print axioms Wits.Gaussian.V14.Early.Frozen.rate_literal
#check @Wits.Gaussian.V14.Early.Disk.Center.disk
#print axioms Wits.Gaussian.V14.Early.Disk.Center.disk
#check @Wits.Gaussian.V14.Early.Disk.Center.refitting
#print axioms Wits.Gaussian.V14.Early.Disk.Center.refitting
#check @Wits.Gaussian.V14.Nums.derivative_disk
#print axioms Wits.Gaussian.V14.Nums.derivative_disk
#check @Wits.Gaussian.V14.Nums.derivative_quadrature
#print axioms Wits.Gaussian.V14.Nums.derivative_quadrature
#check @Wits.Gaussian.V14.Early.Disk.Center.finite
#print axioms Wits.Gaussian.V14.Early.Disk.Center.finite
#check @Wits.Gaussian.V14.Early.Mesh.rate_208
#print axioms Wits.Gaussian.V14.Early.Mesh.rate_208
#check @Wits.Gaussian.V14.Early.Mesh.price_208
#print axioms Wits.Gaussian.V14.Early.Mesh.price_208
#check @Wits.Gaussian.V14.Early.Mesh.Endpoint.anchor_mesh
#print axioms Wits.Gaussian.V14.Early.Mesh.Endpoint.anchor_mesh
#check @Wits.Gaussian.V14.Early.Mesh.Ref.reference_mesh
#print axioms Wits.Gaussian.V14.Early.Mesh.Ref.reference_mesh
#check @Wits.Gaussian.V14.Early.Mesh.node_107
#print axioms Wits.Gaussian.V14.Early.Mesh.node_107
#check @Wits.Gaussian.V14.Early.Mesh.receiver_210
#print axioms Wits.Gaussian.V14.Early.Mesh.receiver_210
#check @Wits.Gaussian.V14.Early.Account.discarded_cost
#print axioms Wits.Gaussian.V14.Early.Account.discarded_cost
#check @Wits.Gaussian.V14.Early.Centers.peak_close
#print axioms Wits.Gaussian.V14.Early.Centers.peak_close
#check @Wits.Gaussian.V14.Early.Centers.horner_close
#print axioms Wits.Gaussian.V14.Early.Centers.horner_close
#check @Wits.Gaussian.V14.Early.Centers.expI_close
#print axioms Wits.Gaussian.V14.Early.Centers.expI_close
#check @Wits.Gaussian.V14.Early.Centers.normalizer
#print axioms Wits.Gaussian.V14.Early.Centers.normalizer
#check @Wits.Gaussian.V14.Early.Centers.Masses.weights
#print axioms Wits.Gaussian.V14.Early.Centers.Masses.weights
#check @Wits.Gaussian.V14.Early.Account.discarded_far
#print axioms Wits.Gaussian.V14.Early.Account.discarded_far
#check @Wits.Gaussian.V14.Early.Account.shifted_mean
#print axioms Wits.Gaussian.V14.Early.Account.shifted_mean
#check @Wits.Gaussian.V14.Early.Centers.recv_error
#print axioms Wits.Gaussian.V14.Early.Centers.recv_error
#check @Wits.Gaussian.V14.Early.Centers.rate_ordinate
#print axioms Wits.Gaussian.V14.Early.Centers.rate_ordinate
#check @Wits.Gaussian.V14.Early.Centers.Iota.complete
#print axioms Wits.Gaussian.V14.Early.Centers.Iota.complete
#check @Wits.Gaussian.V14.Early.Centers.Twelve.complete
#print axioms Wits.Gaussian.V14.Early.Centers.Twelve.complete
#check @Wits.Gaussian.V14.Early.Centers.Thirteen.complete
#print axioms Wits.Gaussian.V14.Early.Centers.Thirteen.complete
#check @Wits.Gaussian.V14.Early.Centers.Twelve.anchors
#print axioms Wits.Gaussian.V14.Early.Centers.Twelve.anchors
#check @Wits.Gaussian.V14.Early.Centers.Thirteen.anchors
#print axioms Wits.Gaussian.V14.Early.Centers.Thirteen.anchors
#check @Wits.Gaussian.V14.Early.Centers.differences
#print axioms Wits.Gaussian.V14.Early.Centers.differences
#check @Wits.Gaussian.V14.Early.Centers.brace_bound
#print axioms Wits.Gaussian.V14.Early.Centers.brace_bound
#check @Wits.Gaussian.V14.Early.Centers.coordinate_charge
#print axioms Wits.Gaussian.V14.Early.Centers.coordinate_charge
#check @Wits.Gaussian.V14.Early.Centers.weight_charge
#print axioms Wits.Gaussian.V14.Early.Centers.weight_charge
#check @Wits.Gaussian.V14.Early.Centers.price_charge
#print axioms Wits.Gaussian.V14.Early.Centers.price_charge
#check @Wits.Gaussian.V14.Early.Centers.price_coordinates
#print axioms Wits.Gaussian.V14.Early.Centers.price_coordinates
#check @Wits.Gaussian.V14.Nums.Last.fixed_partition
#print axioms Wits.Gaussian.V14.Nums.Last.fixed_partition
#check @Wits.Gaussian.V14.Nums.Last.partitions
#print axioms Wits.Gaussian.V14.Nums.Last.partitions
#check @Wits.Gaussian.V14.Nums.Last.twelve_line
#print axioms Wits.Gaussian.V14.Nums.Last.twelve_line
#check @Wits.Gaussian.V14.Nums.Last.wide_line
#print axioms Wits.Gaussian.V14.Nums.Last.wide_line
#check @Wits.Gaussian.V14.Nums.Last.local_line
#print axioms Wits.Gaussian.V14.Nums.Last.local_line
#check @Wits.Gaussian.V14.Nums.Last.reach_twelve
#print axioms Wits.Gaussian.V14.Nums.Last.reach_twelve
#check @Wits.Gaussian.V14.Nums.Last.reach_wide
#print axioms Wits.Gaussian.V14.Nums.Last.reach_wide
#check @Wits.Gaussian.V14.Nums.Last.reach_local
#print axioms Wits.Gaussian.V14.Nums.Last.reach_local
#check @Wits.Gaussian.V14.Nums.Skip.omissions12
#print axioms Wits.Gaussian.V14.Nums.Skip.omissions12
#check @Wits.Gaussian.V14.Nums.Skip.omissionsWide
#print axioms Wits.Gaussian.V14.Nums.Skip.omissionsWide
#check @Wits.Gaussian.V14.Nums.Skip.omissionsLocal
#print axioms Wits.Gaussian.V14.Nums.Skip.omissionsLocal
#check @Wits.Gaussian.V14.Nums.Skip.skipped_fraction
#print axioms Wits.Gaussian.V14.Nums.Skip.skipped_fraction
#check @Wits.Gaussian.V14.Nums.Skip.skipped_column
#print axioms Wits.Gaussian.V14.Nums.Skip.skipped_column
#check @Wits.Gaussian.V14.Nums.Skip.column12
#print axioms Wits.Gaussian.V14.Nums.Skip.column12
#check @Wits.Gaussian.V14.Nums.Skip.columnWide
#print axioms Wits.Gaussian.V14.Nums.Skip.columnWide
#check @Wits.Gaussian.V14.Nums.Skip.columnLocal
#print axioms Wits.Gaussian.V14.Nums.Skip.columnLocal
#check @Wits.Gaussian.V14.Nums.row_allowance
#print axioms Wits.Gaussian.V14.Nums.row_allowance
#check @Wits.Gaussian.V14.Nums.Last.norm_update
#print axioms Wits.Gaussian.V14.Nums.Last.norm_update
#check @Wits.Gaussian.V14.Nums.Last.poly_update
#print axioms Wits.Gaussian.V14.Nums.Last.poly_update
#check @Wits.Gaussian.V14.Nums.Skip6.nominal_error
#print axioms Wits.Gaussian.V14.Nums.Skip6.nominal_error
#check @Wits.Gaussian.V14.Nums.Skip6.phase_conversion
#print axioms Wits.Gaussian.V14.Nums.Skip6.phase_conversion
#check @Wits.Gaussian.V14.Nums.Edge.factors
#print axioms Wits.Gaussian.V14.Nums.Edge.factors
#check @Wits.Gaussian.V14.Early.Account.product_remainder
#print axioms Wits.Gaussian.V14.Early.Account.product_remainder
#check @Wits.Gaussian.V14.Early.Account.local_allowance
#print axioms Wits.Gaussian.V14.Early.Account.local_allowance
#check @Wits.Gaussian.V14.Early.Account.quotient_remainder
#print axioms Wits.Gaussian.V14.Early.Account.quotient_remainder
#check @Wits.Gaussian.V14.Early.Account.Quotient.bound
#print axioms Wits.Gaussian.V14.Early.Account.Quotient.bound
#check @Wits.Gaussian.V14.Early.Account.Quotient.residual_coefficients
#print axioms Wits.Gaussian.V14.Early.Account.Quotient.residual_coefficients
#check @Wits.Gaussian.V14.Early.Account.Quotient.residual_allowance
#print axioms Wits.Gaussian.V14.Early.Account.Quotient.residual_allowance
#check @Wits.Gaussian.V14.Early.Account.exponential_error
#print axioms Wits.Gaussian.V14.Early.Account.exponential_error
#check @Wits.Gaussian.V14.Early.Account.exponential_remainder
#print axioms Wits.Gaussian.V14.Early.Account.exponential_remainder
#check @Wits.Gaussian.V14.Early.Account.forming
#print axioms Wits.Gaussian.V14.Early.Account.forming
#check @Wits.Gaussian.V14.Early.Account.sigmoid_sensitivity
#print axioms Wits.Gaussian.V14.Early.Account.sigmoid_sensitivity
#check @Wits.Gaussian.V14.Early.Account.argument_error
#print axioms Wits.Gaussian.V14.Early.Account.argument_error
#check @Wits.Gaussian.V14.Early.Account.scalar_errors
#print axioms Wits.Gaussian.V14.Early.Account.scalar_errors
#check @Wits.Gaussian.V14.Interpolation.Bernstein.Tables.Family.sigmoid_argument
#print axioms Wits.Gaussian.V14.Interpolation.Bernstein.Tables.Family.sigmoid_argument
#check @Wits.Gaussian.V14.Nums.Last.normalization_cancels
#print axioms Wits.Gaussian.V14.Nums.Last.normalization_cancels
#check @Wits.Gaussian.V14.Nums.Skip6.basis_error
#print axioms Wits.Gaussian.V14.Nums.Skip6.basis_error
#check @Wits.Gaussian.V14.Nums.Edge.edge12
#print axioms Wits.Gaussian.V14.Nums.Edge.edge12
#check @Wits.Gaussian.V14.Nums.Edge.edgeWide
#print axioms Wits.Gaussian.V14.Nums.Edge.edgeWide
#check @Wits.Gaussian.V14.Nums.Edge.edgeLocal
#print axioms Wits.Gaussian.V14.Nums.Edge.edgeLocal
#check @Wits.Gaussian.V14.Printed.Residuals.linear_terms
#print axioms Wits.Gaussian.V14.Printed.Residuals.linear_terms
#check @Wits.Gaussian.V14.Printed.Residuals.local_display
#print axioms Wits.Gaussian.V14.Printed.Residuals.local_display
#check @Wits.Gaussian.V14.Nums.shifted_risk
#print axioms Wits.Gaussian.V14.Nums.shifted_risk
#check @Wits.Gaussian.V14.Nums.tailgap_initial
#print axioms Wits.Gaussian.V14.Nums.tailgap_initial
#check @Wits.Gaussian.V14.Nums.Cubic.lift_tails
#print axioms Wits.Gaussian.V14.Nums.Cubic.lift_tails
#check @Wits.Gaussian.V14.Nums.Cubic.cubic_tail
#print axioms Wits.Gaussian.V14.Nums.Cubic.cubic_tail
#check @Wits.Gaussian.V14.Nums.actual_tails
#print axioms Wits.Gaussian.V14.Nums.actual_tails
#check @Wits.Gaussian.V14.Nums.Last.crossing_after_center
#print axioms Wits.Gaussian.V14.Nums.Last.crossing_after_center
#check @Wits.Gaussian.V14.Nums.Panel12.outward_differences
#print axioms Wits.Gaussian.V14.Nums.Panel12.outward_differences
#check @Wits.Gaussian.V14.Nums.Panel12.outward_centers
#print axioms Wits.Gaussian.V14.Nums.Panel12.outward_centers
#check @Wits.Gaussian.V14.Nums.Box.panel12
#print axioms Wits.Gaussian.V14.Nums.Box.panel12
#check @Wits.Gaussian.V14.Nums.Box.panelWide
#print axioms Wits.Gaussian.V14.Nums.Box.panelWide
#check @Wits.Gaussian.V14.Nums.Mid.relative_error
#print axioms Wits.Gaussian.V14.Nums.Mid.relative_error
#check @Wits.Gaussian.V14.Nums.Mid.masses12
#print axioms Wits.Gaussian.V14.Nums.Mid.masses12
#check @Wits.Gaussian.V14.Nums.Mid.massesWide
#print axioms Wits.Gaussian.V14.Nums.Mid.massesWide
#check @Wits.Gaussian.V14.Nums.Mid.massesLocal
#print axioms Wits.Gaussian.V14.Nums.Mid.massesLocal
#check @Wits.Gaussian.V14.Early.Midpoint.midpoint_sum
#print axioms Wits.Gaussian.V14.Early.Midpoint.midpoint_sum
#check @Wits.Gaussian.V14.Early.Midpoint.panel
#print axioms Wits.Gaussian.V14.Early.Midpoint.panel
#check @Wits.Gaussian.V14.Early.Midpoint.allowance
#print axioms Wits.Gaussian.V14.Early.Midpoint.allowance
#check @Wits.Gaussian.V14.Nums.Mid.panel_ratio
#print axioms Wits.Gaussian.V14.Nums.Mid.panel_ratio
#check @Wits.Gaussian.V14.Nums.Mid.relative_second
#print axioms Wits.Gaussian.V14.Nums.Mid.relative_second
#check @Wits.Gaussian.V14.Early.Midpoint.max_min
#print axioms Wits.Gaussian.V14.Early.Midpoint.max_min
#check @Wits.Gaussian.V14.Inward.Jumps.Claims.reads_apart
#print axioms Wits.Gaussian.V14.Inward.Jumps.Claims.reads_apart
#check @Wits.Gaussian.V14.Inward.Jumps.Claims.optimum_apart
#print axioms Wits.Gaussian.V14.Inward.Jumps.Claims.optimum_apart
#check @Wits.Gaussian.V14.Nums.branch_diameter
#print axioms Wits.Gaussian.V14.Nums.branch_diameter
#check @Wits.Gaussian.V14.Nums.penultimate_branch
#print axioms Wits.Gaussian.V14.Nums.penultimate_branch
#check @Wits.Gaussian.V14.Nums.diameter_wide
#print axioms Wits.Gaussian.V14.Nums.diameter_wide
#check @Wits.Gaussian.V14.Nums.next_spacing
#print axioms Wits.Gaussian.V14.Nums.next_spacing
#check @Wits.Gaussian.V14.Nums.actual_interior
#print axioms Wits.Gaussian.V14.Nums.actual_interior
#check @Wits.Gaussian.V14.Nums.interior_spare
#print axioms Wits.Gaussian.V14.Nums.interior_spare
#check @Wits.Gaussian.V14.Press6.single_signal
#print axioms Wits.Gaussian.V14.Press6.single_signal
#check @Wits.Gaussian.V14.Press6.single_signal_optimum
#print axioms Wits.Gaussian.V14.Press6.single_signal_optimum
#check @Wits.Gaussian.V14.Nums.Last.A_printed
#print axioms Wits.Gaussian.V14.Nums.Last.A_printed
#check @Wits.Gaussian.V14.Nums.Last.A_log_deriv
#print axioms Wits.Gaussian.V14.Nums.Last.A_log_deriv
#check @Wits.Gaussian.V14.Nums.Last.bracket_mono
#print axioms Wits.Gaussian.V14.Nums.Last.bracket_mono
#check @Wits.Gaussian.V14.Nums.mills_factors
#print axioms Wits.Gaussian.V14.Nums.mills_factors
#check @Wits.Gaussian.V14.Nums.excess_floor
#print axioms Wits.Gaussian.V14.Nums.excess_floor
#check @Wits.Gaussian.V14.Nums.mean_excesses
#print axioms Wits.Gaussian.V14.Nums.mean_excesses
#check @Wits.Gaussian.V14.Nums.probe_mass
#print axioms Wits.Gaussian.V14.Nums.probe_mass
#check @Wits.Gaussian.V14.Nums.probe_discrepancy
#print axioms Wits.Gaussian.V14.Nums.probe_discrepancy
#check @Wits.Gaussian.V14.Nums.probe_distance
#print axioms Wits.Gaussian.V14.Nums.probe_distance
#check @Wits.Gaussian.V14.Nums.probe_branch
#print axioms Wits.Gaussian.V14.Nums.probe_branch
#check @Wits.Gaussian.V14.Nums.nominal_four
#print axioms Wits.Gaussian.V14.Nums.nominal_four
#check @Wits.Gaussian.V14.Nums.nominal_five
#print axioms Wits.Gaussian.V14.Nums.nominal_five
#check @Wits.Gaussian.V14.Nums.likelihood_jensen
#print axioms Wits.Gaussian.V14.Nums.likelihood_jensen
#check @Wits.Gaussian.V14.Nums.likelihood_floor
#print axioms Wits.Gaussian.V14.Nums.likelihood_floor
#check @Wits.Gaussian.V14.Nums.displacement_bounds
#print axioms Wits.Gaussian.V14.Nums.displacement_bounds
#check @Wits.Gaussian.V14.Nums.likelihood_ceiling
#print axioms Wits.Gaussian.V14.Nums.likelihood_ceiling
#check @Wits.Gaussian.V14.Nums.Front.lower_density6
#print axioms Wits.Gaussian.V14.Nums.Front.lower_density6
#check @Wits.Gaussian.V14.Nums.Front.fifth_reply
#print axioms Wits.Gaussian.V14.Nums.Front.fifth_reply
#check @Wits.Gaussian.V14.Nums.Front.lower_density5
#print axioms Wits.Gaussian.V14.Nums.Front.lower_density5
#check @Wits.Gaussian.V14.Nums.Front.lower
#print axioms Wits.Gaussian.V14.Nums.Front.lower
#check @Wits.Gaussian.V14.Nums.Front.sixth_reply
#print axioms Wits.Gaussian.V14.Nums.Front.sixth_reply
#check @Wits.Gaussian.V14.Nums.early_cost
#print axioms Wits.Gaussian.V14.Nums.early_cost
#check @Wits.Gaussian.V14.Nums.Front.upper
#print axioms Wits.Gaussian.V14.Nums.Front.upper
#check @Wits.Gaussian.V14.Nums.suffix_cost
#print axioms Wits.Gaussian.V14.Nums.suffix_cost
#check @Wits.Gaussian.V14.Nums.Front.second_moment
#print axioms Wits.Gaussian.V14.Nums.Front.second_moment
#check @Wits.Gaussian.V14.Nums.Front.incumbent
#print axioms Wits.Gaussian.V14.Nums.Front.incumbent
#check @Wits.Gaussian.V14.Nums.actual_incumbent
#print axioms Wits.Gaussian.V14.Nums.actual_incumbent
#check @Wits.Gaussian.V14.Nums.far_reply
#print axioms Wits.Gaussian.V14.Nums.far_reply
#check @Wits.Gaussian.V14.Nums.far_tail
#print axioms Wits.Gaussian.V14.Nums.far_tail
#check @Wits.Gaussian.V14.Steps.optimal_statements
#print axioms Wits.Gaussian.V14.Steps.optimal_statements
#check @Wits.Gaussian.V14.Steps.polynomial_check
#print axioms Wits.Gaussian.V14.Steps.polynomial_check
#check @Wits.Gaussian.V14.Steps.iota_range
#print axioms Wits.Gaussian.V14.Steps.iota_range
#check @Wits.Gaussian.V14.Steps.packet_five
#print axioms Wits.Gaussian.V14.Steps.packet_five
#check @Wits.Gaussian.V14.E23.Closing.packet_five_printed
#print axioms Wits.Gaussian.V14.E23.Closing.packet_five_printed
#check @Wits.Gaussian.V14.E23.Closing.packet_six_printed
#print axioms Wits.Gaussian.V14.E23.Closing.packet_six_printed
#check @Wits.Gaussian.V14.Nums.Edge.range_D
#print axioms Wits.Gaussian.V14.Nums.Edge.range_D
#check @Wits.Gaussian.V14.Nums.floor_increasing
#print axioms Wits.Gaussian.V14.Nums.floor_increasing
#check @Wits.Gaussian.V14.Nums.Edge.ratio_floor
#print axioms Wits.Gaussian.V14.Nums.Edge.ratio_floor
#check @Wits.Gaussian.V14.Nums.Edge.trace_bound
#print axioms Wits.Gaussian.V14.Nums.Edge.trace_bound
#check @Wits.Gaussian.V14.Nums.shortgap_values
#print axioms Wits.Gaussian.V14.Nums.shortgap_values
#check @Wits.Gaussian.V14.Nums.Edge.shortgap_le
#print axioms Wits.Gaussian.V14.Nums.Edge.shortgap_le
#check @Wits.Gaussian.V14.Nums.first_moment
#print axioms Wits.Gaussian.V14.Nums.first_moment
#check @Wits.Gaussian.V14.Nums.likelihood_convex
#print axioms Wits.Gaussian.V14.Nums.likelihood_convex
#check @Wits.Gaussian.V14.Nums.likelihood_one
#print axioms Wits.Gaussian.V14.Nums.likelihood_one
#check @Wits.Gaussian.V14.Nums.Edge.packet_bounds
#print axioms Wits.Gaussian.V14.Nums.Edge.packet_bounds
#check @Wits.Gaussian.V14.Nums.mills_ratio
#print axioms Wits.Gaussian.V14.Nums.mills_ratio
#check @Wits.Gaussian.V14.Nums.hazard_bound
#print axioms Wits.Gaussian.V14.Nums.hazard_bound
#check @Wits.Gaussian.V14.Nums.Edge.average_floor
#print axioms Wits.Gaussian.V14.Nums.Edge.average_floor
#check @Wits.Gaussian.V14.Nums.Edge.printed_floor
#print axioms Wits.Gaussian.V14.Nums.Edge.printed_floor
#check @Wits.Gaussian.V14.Nums.average_floor_printed
#print axioms Wits.Gaussian.V14.Nums.average_floor_printed
#check @Wits.Gaussian.V14.Tables.Band.lower_bounds
#print axioms Wits.Gaussian.V14.Tables.Band.lower_bounds
#check @Wits.Gaussian.V14.Tables.Band.lower_bounds_printed
#print axioms Wits.Gaussian.V14.Tables.Band.lower_bounds_printed
#check @Wits.Gaussian.V14.Tables.Band.exit_table
#print axioms Wits.Gaussian.V14.Tables.Band.exit_table
#check @Wits.Gaussian.V14.Nums.actual_displacement
#print axioms Wits.Gaussian.V14.Nums.actual_displacement
#check @Wits.Gaussian.V14.Nums.displacement_floor
#print axioms Wits.Gaussian.V14.Nums.displacement_floor
#check @Wits.Gaussian.V14.Tables.Band.exit_bounds
#print axioms Wits.Gaussian.V14.Tables.Band.exit_bounds
#check @Wits.Gaussian.V14.Nums.Edge.row_cap
#print axioms Wits.Gaussian.V14.Nums.Edge.row_cap
#check @Wits.Gaussian.V14.Nums.Edge.late_range
#print axioms Wits.Gaussian.V14.Nums.Edge.late_range
#check @Wits.Gaussian.V14.Nums.Edge.late_packet
#print axioms Wits.Gaussian.V14.Nums.Edge.late_packet
#check @Wits.Gaussian.V14.Nums.Edge.late_early
#print axioms Wits.Gaussian.V14.Nums.Edge.late_early
#check @Wits.Gaussian.V14.Nums.Edge.late_prefix
#print axioms Wits.Gaussian.V14.Nums.Edge.late_prefix
#check @Wits.Gaussian.V14.Nums.Edge.late_suffix
#print axioms Wits.Gaussian.V14.Nums.Edge.late_suffix
#check @Wits.Gaussian.V14.Nums.Edge.late_denominator
#print axioms Wits.Gaussian.V14.Nums.Edge.late_denominator
#check @Wits.Gaussian.V14.Nums.Edge.late_debit
#print axioms Wits.Gaussian.V14.Nums.Edge.late_debit
#check @Wits.Gaussian.V14.Nums.actual_debit
#print axioms Wits.Gaussian.V14.Nums.actual_debit
#check @Wits.Gaussian.V14.Steps.deviation
#print axioms Wits.Gaussian.V14.Steps.deviation
#check @Wits.Gaussian.V14.Steps.coefficient_sum
#print axioms Wits.Gaussian.V14.Steps.coefficient_sum
#check @Wits.Gaussian.V14.Steps.speeds
#print axioms Wits.Gaussian.V14.Steps.speeds
#check @Wits.Gaussian.V14.Steps.cut_speed_strict
#print axioms Wits.Gaussian.V14.Steps.cut_speed_strict
#check @Wits.Gaussian.V14.Steps.signal_speed_strict
#print axioms Wits.Gaussian.V14.Steps.signal_speed_strict
#check @Wits.Gaussian.V14.Steps.basis_terms
#print axioms Wits.Gaussian.V14.Steps.basis_terms
#check @Wits.Gaussian.V14.Steps.pure_bin
#print axioms Wits.Gaussian.V14.Steps.pure_bin
#check @Wits.Gaussian.V14.Steps.late_split
#print axioms Wits.Gaussian.V14.Steps.late_split
#check @Wits.Gaussian.V14.Steps.early_split
#print axioms Wits.Gaussian.V14.Steps.early_split
#check @Wits.Gaussian.V14.Steps.price1
#print axioms Wits.Gaussian.V14.Steps.price1
#check @Wits.Gaussian.V14.Steps.price2
#print axioms Wits.Gaussian.V14.Steps.price2
#check @Wits.Gaussian.V14.Steps.price3
#print axioms Wits.Gaussian.V14.Steps.price3
#check @Wits.Gaussian.V14.Steps.three_passes
#print axioms Wits.Gaussian.V14.Steps.three_passes
#check @Wits.Gaussian.V14.Steps.next_radius
#print axioms Wits.Gaussian.V14.Steps.next_radius
#check @Wits.Gaussian.V14.Nums.adjacent_constants
#print axioms Wits.Gaussian.V14.Nums.adjacent_constants
#check @Wits.Gaussian.V14.Nums.last_switch_values
#print axioms Wits.Gaussian.V14.Nums.last_switch_values
#check @Wits.Gaussian.V14.Nums.iota_bound
#print axioms Wits.Gaussian.V14.Nums.iota_bound
#check @Wits.Gaussian.V14.Nums.Cells.merged_mesh
#print axioms Wits.Gaussian.V14.Nums.Cells.merged_mesh
#check @Wits.Gaussian.V14.Nums.Cells.five_excluded
#print axioms Wits.Gaussian.V14.Nums.Cells.five_excluded
#check @Wits.Gaussian.V14.Nums.Last.per_cell
#print axioms Wits.Gaussian.V14.Nums.Last.per_cell
#check @Wits.Gaussian.V14.Nums.affine_growth
#print axioms Wits.Gaussian.V14.Nums.affine_growth
#check @Wits.Gaussian.V14.Nums.delta_growth
#print axioms Wits.Gaussian.V14.Nums.delta_growth
#check @Wits.Gaussian.V14.Nums.tails_forty
#print axioms Wits.Gaussian.V14.Nums.tails_forty
#check @Wits.Gaussian.V14.Nums.Last.squaring_twenty
#print axioms Wits.Gaussian.V14.Nums.Last.squaring_twenty
#check @Wits.Gaussian.V14.Projection.litP1_90
#print axioms Wits.Gaussian.V14.Projection.litP1_90
#check @Wits.Gaussian.V14.Projection.litP1_180
#print axioms Wits.Gaussian.V14.Projection.litP1_180
#check @Wits.Gaussian.V14.Projection.litP1_360
#print axioms Wits.Gaussian.V14.Projection.litP1_360
#check @Wits.Gaussian.V14.Projection.litP1_720
#print axioms Wits.Gaussian.V14.Projection.litP1_720
#check @Wits.Gaussian.V14.Projection.litP2_90
#print axioms Wits.Gaussian.V14.Projection.litP2_90
#check @Wits.Gaussian.V14.Projection.litP2_180
#print axioms Wits.Gaussian.V14.Projection.litP2_180
#check @Wits.Gaussian.V14.Projection.litP2_360
#print axioms Wits.Gaussian.V14.Projection.litP2_360
#check @Wits.Gaussian.V14.Projection.litP2_720
#print axioms Wits.Gaussian.V14.Projection.litP2_720
#check @Wits.Gaussian.V14.Projection.litP3_90
#print axioms Wits.Gaussian.V14.Projection.litP3_90
#check @Wits.Gaussian.V14.Projection.litP3_180
#print axioms Wits.Gaussian.V14.Projection.litP3_180
#check @Wits.Gaussian.V14.Projection.litP3_360
#print axioms Wits.Gaussian.V14.Projection.litP3_360
#check @Wits.Gaussian.V14.Projection.litP3_720
#print axioms Wits.Gaussian.V14.Projection.litP3_720
#check @Wits.Gaussian.V14.Projection.litP4_90
#print axioms Wits.Gaussian.V14.Projection.litP4_90
#check @Wits.Gaussian.V14.Projection.litP4_180
#print axioms Wits.Gaussian.V14.Projection.litP4_180
#check @Wits.Gaussian.V14.Projection.litP4_360
#print axioms Wits.Gaussian.V14.Projection.litP4_360
#check @Wits.Gaussian.V14.Projection.litP4_720
#print axioms Wits.Gaussian.V14.Projection.litP4_720
#check @Wits.Gaussian.V14.Projection.litP5_90
#print axioms Wits.Gaussian.V14.Projection.litP5_90
#check @Wits.Gaussian.V14.Projection.litP5_180
#print axioms Wits.Gaussian.V14.Projection.litP5_180
#check @Wits.Gaussian.V14.Projection.litP5_360
#print axioms Wits.Gaussian.V14.Projection.litP5_360
#check @Wits.Gaussian.V14.Projection.litP5_720
#print axioms Wits.Gaussian.V14.Projection.litP5_720
#check @Wits.Gaussian.V14.Projection.best_P1_360
#print axioms Wits.Gaussian.V14.Projection.best_P1_360
#check @Wits.Gaussian.V14.Projection.best_P2_360
#print axioms Wits.Gaussian.V14.Projection.best_P2_360
#check @Wits.Gaussian.V14.Projection.best_P3_360
#print axioms Wits.Gaussian.V14.Projection.best_P3_360
#check @Wits.Gaussian.V14.Projection.best_P4_360
#print axioms Wits.Gaussian.V14.Projection.best_P4_360
#check @Wits.Gaussian.V14.Projection.best_P5_360
#print axioms Wits.Gaussian.V14.Projection.best_P5_360
#check @Wits.Gaussian.V14.Lc.steps_add
#print axioms Wits.Gaussian.V14.Lc.steps_add
#check @Wits.Gaussian.V14.Lc.steps1
#print axioms Wits.Gaussian.V14.Lc.steps1
#check @Wits.Gaussian.V14.Lc.steps2
#print axioms Wits.Gaussian.V14.Lc.steps2
#check @Wits.Gaussian.V14.Lc.steps3
#print axioms Wits.Gaussian.V14.Lc.steps3
#check @Wits.Gaussian.V14.Lc.steps4
#print axioms Wits.Gaussian.V14.Lc.steps4
#check @Wits.Gaussian.V14.Lc.steps5
#print axioms Wits.Gaussian.V14.Lc.steps5
#check @Wits.Gaussian.V14.Lc.allocation2
#print axioms Wits.Gaussian.V14.Lc.allocation2
#check @Wits.Gaussian.V14.Lc.last_line_costs_more
#print axioms Wits.Gaussian.V14.Lc.last_line_costs_more
#check @Wits.Gaussian.V14.Lc.Reading.cost_ae
#print axioms Wits.Gaussian.V14.Lc.Reading.cost_ae
#check @Wits.Gaussian.V14.Lc.Reading.countable_states
#print axioms Wits.Gaussian.V14.Lc.Reading.countable_states
#check @Wits.Gaussian.V14.Nums.receiver_72
#print axioms Wits.Gaussian.V14.Nums.receiver_72
#check @Wits.Gaussian.V14.Nums.omitted_cost
#print axioms Wits.Gaussian.V14.Nums.omitted_cost
#check @Wits.Gaussian.V14.Nums.omitted_number
#print axioms Wits.Gaussian.V14.Nums.omitted_number
#check @Wits.Gaussian.V14.Nums.Last.source_charge
#print axioms Wits.Gaussian.V14.Nums.Last.source_charge
#check @Wits.Gaussian.V14.Nums.Last.one_unit
#print axioms Wits.Gaussian.V14.Nums.Last.one_unit
#check @Wits.Gaussian.V14.Nums.common_rotation
#print axioms Wits.Gaussian.V14.Nums.common_rotation
#check @Wits.Gaussian.V14.Nums.half_sum
#print axioms Wits.Gaussian.V14.Nums.half_sum
#check @Wits.Gaussian.V14.Nums.mesh_errors
#print axioms Wits.Gaussian.V14.Nums.mesh_errors
#check @Wits.Gaussian.V14.Nums.horizontal_bounds
#print axioms Wits.Gaussian.V14.Nums.horizontal_bounds
#check @Wits.Gaussian.V14.Lc.step_long
#print axioms Wits.Gaussian.V14.Lc.step_long
#check @Wits.Gaussian.V14.Nums.Last.squaring_twentyfour
#print axioms Wits.Gaussian.V14.Nums.Last.squaring_twentyfour
#check @Wits.Gaussian.V14.Nums.Last.row_error
#print axioms Wits.Gaussian.V14.Nums.Last.row_error
#check @Wits.Gaussian.V14.Nums.spline_products
#print axioms Wits.Gaussian.V14.Nums.spline_products
#check @Wits.Gaussian.V14.Nums.spline_exists
#print axioms Wits.Gaussian.V14.Nums.spline_exists
#check @Wits.Gaussian.V14.Nums.spline_square
#print axioms Wits.Gaussian.V14.Nums.spline_square
#check @Wits.Gaussian.V14.Nums.Last.test_and_floor
#print axioms Wits.Gaussian.V14.Nums.Last.test_and_floor
#check @Wits.Gaussian.V14.Nums.variation_bound
#print axioms Wits.Gaussian.V14.Nums.variation_bound
