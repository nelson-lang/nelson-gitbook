# Control System functions


    
The Control System module provides algorithms and tools for designing, analyzing, and tuning linear control systems in Nelson.

    
It supports state-space and transfer function models, system transformations between continuous and discrete time, and computation of poles, zeros, and frequency responses.

    
The module also includes system balancing, controllability and observability analysis, regulator and estimator design, and simulation of dynamic responses.

    
These tools are used to model, analyze, and control linear dynamic systems in engineering and research code.

  

## Dynamic System Models


    
Functions for creating, inspecting, and reducing dynamic system models.

  

### Functions

- [balreal](1_dynamic_system_models/balreal.md) - Gramian-based balancing of state-space realizations.
- [chgFreqUnit](1_dynamic_system_models/chgFreqUnit.md) - Changes the frequency unit of a frequency response.
- [drss](1_dynamic_system_models/drss.md) - Random stable discrete-time state-space model.
- [dss](1_dynamic_system_models/dss.md) - Descriptor state-space model.
- [fcat](1_dynamic_system_models/fcat.md) - Puts together the frequencies of several responses.
- [fdel](1_dynamic_system_models/fdel.md) - Removes frequencies from a frequency response.
- [fnorm](1_dynamic_system_models/fnorm.md) - Norm of a frequency response at each frequency.
- [frd](1_dynamic_system_models/frd.md) - Frequency response data model.
- [frdata](1_dynamic_system_models/frdata.md) - Data of a frequency response model.
- [fselect](1_dynamic_system_models/fselect.md) - Keeps some frequencies of a frequency response.
- [hasInternalDelay](1_dynamic_system_models/hasInternalDelay.md) - Check if a model has internal delays.
- [hasdelay](1_dynamic_system_models/hasdelay.md) - Check if a model has time delays.
- [interp](1_dynamic_system_models/interp.md) - Estimates a frequency response at other frequencies.
- [isct](1_dynamic_system_models/isct.md) - Checks if dynamic system model is in continuous time.
- [isdt](1_dynamic_system_models/isdt.md) - Checks if dynamic system model is in discrete time.
- [islti](1_dynamic_system_models/islti.md) - Checks if variable is an linear model tf, ss or zpk.
- [isproper](1_dynamic_system_models/isproper.md) - Check if a model is proper.
- [issiso](1_dynamic_system_models/issiso.md) - Checks if dynamic system model is single input and single output.
- [isstatic](1_dynamic_system_models/isstatic.md) - Checks if model is static or dynamic.
- [minreal](1_dynamic_system_models/minreal.md) - Minimal realization or pole-zero cancellation.
- [nmodels](1_dynamic_system_models/nmodels.md) - Number of models.
- [order](1_dynamic_system_models/order.md) - Number of states of a model.
- [pole](1_dynamic_system_models/pole.md) - Poles of dynamic system.
- [repsys](1_dynamic_system_models/repsys.md) - Repeat a model.
- [rss](1_dynamic_system_models/rss.md) - Random stable continuous-time state-space model.
- [ss](1_dynamic_system_models/ss.md) - State-space model.
- [ssdata](1_dynamic_system_models/ssdata.md) - Access state-space model data.
- [stack](1_dynamic_system_models/stack.md) - Array of models.
- [tf](1_dynamic_system_models/tf.md) - Constructs a transfer function model.
- [tfdata](1_dynamic_system_models/tfdata.md) - Access transfer function model data.
- [totaldelay](1_dynamic_system_models/totaldelay.md) - Total delay between each input and each output.
- [tzero](1_dynamic_system_models/tzero.md) - Invariant zeros of linear system.
- [zero](1_dynamic_system_models/zero.md) - Zeros and gain of SISO dynamic system.
- [zpk](1_dynamic_system_models/zpk.md) - Constructs a zero-pole-gain model.
- [zpkdata](1_dynamic_system_models/zpkdata.md) - Access zero-pole-gain model data.

## Model Conversion and Interconnection


    
Functions for model conversion, composition, selection, and interconnection.

  

### Functions

- [abcdchk](2_model_conversion_interconnection/abcdchk.md) - Verifies the dimensional compatibility of matrices A, B, C, and D.
- [absorbDelay](2_model_conversion_interconnection/absorbDelay.md) - Replace time delays.
- [append](2_model_conversion_interconnection/append.md) - Appends the inputs and outputs of the two models.
- [augstate](2_model_conversion_interconnection/augstate.md) - Append state vector to output vector.
- [c2d](2_model_conversion_interconnection/c2d.md) - Convert model from continuous to discrete time.
- [c2dOptions](2_model_conversion_interconnection/c2dOptions.md) - Options of the conversion from continuous to discrete time.
- [d2c](2_model_conversion_interconnection/d2c.md) - Convert model from discrete to continuous time.
- [feedback](2_model_conversion_interconnection/feedback.md) - Feedback connection of multiple models.
- [gensig](2_model_conversion_interconnection/gensig.md) - Create periodic signals for simulating system response.
- [getDelayModel](2_model_conversion_interconnection/getDelayModel.md) - Separate the internal delays of a model.
- [pade](2_model_conversion_interconnection/pade.md) - Rational approximation of time delays.
- [padecoef](2_model_conversion_interconnection/padecoef.md) - Computes the Pade approximation of time delays.
- [parallel](2_model_conversion_interconnection/parallel.md) - Parallel connection of two models.
- [series](2_model_conversion_interconnection/series.md) - Series connection of two models.
- [setDelayModel](2_model_conversion_interconnection/setDelayModel.md) - Create a model with internal delays.
- [ss2tf](2_model_conversion_interconnection/ss2tf.md) - Convert state-space representation to transfer function.
- [ssdelete](2_model_conversion_interconnection/ssdelete.md) - Remove inputs, outputs and states from state-space system.
- [ssselect](2_model_conversion_interconnection/ssselect.md) - Extract subsystem from larger system.
- [tf2ss](2_model_conversion_interconnection/tf2ss.md) - Convert transfer function filter parameters to state-space form.
- [zpk2tf](2_model_conversion_interconnection/zpk2tf.md) - Convert zero-pole-gain model to transfer function.

## Linear Analysis


    
Functions for time-domain, frequency-domain, and model-response analysis.

  

### Functions

- [allmargin](3_linear_analysis/allmargin.md) - Gain, phase, and delay margins.
- [bode](3_linear_analysis/bode.md) - Bode plot of frequency response, magnitude and phase data.
- [bodeoptions](3_linear_analysis/bodeoptions.md) - Options for a Bode plot.
- [bodeplot](3_linear_analysis/bodeplot.md) - Bode plot of a SISO LTI system with plotting options.
- [damp](3_linear_analysis/damp.md) - Natural frequency and damping ratio.
- [dcgain](3_linear_analysis/dcgain.md) - Low-frequency (DC) gain of LTI system.
- [evalfr](3_linear_analysis/evalfr.md) - Evaluate frequency response at given frequency.
- [freqresp](3_linear_analysis/freqresp.md) - Evaluate system response over a grid of frequencies.
- [hsvd](3_linear_analysis/hsvd.md) - Hankel singular values of dynamic system.
- [margin](3_linear_analysis/margin.md) - Gain and phase margins of a SISO LTI system.
- [nyquist](3_linear_analysis/nyquist.md) - Nyquist plot of frequency response.
- [pzmap](3_linear_analysis/pzmap.md) - Pole-zero map of a dynamic system.
- [rlocus](3_linear_analysis/rlocus.md) - Root locus of a SISO model.
- [sigma](3_linear_analysis/sigma.md) - Singular value response of an LTI model.

## Time and Frequency Responses


    
Simulation and response functions for dynamic systems.

  

### Functions

- [impulse](4_time_frequency_response/impulse.md) - Impulse response plot of dynamic system.
- [initial](4_time_frequency_response/initial.md) - System response to initial states of state-space model.
- [lsim](4_time_frequency_response/lsim.md) - Plot simulated time response of dynamic system to arbitrary inputs.
- [step](4_time_frequency_response/step.md) - Step response plot of dynamic system.

## Control Design and Tuning


    
Functions for controller design, estimators, and regulator computations.

  

### Functions

- [acker](5_control_design_tuning/acker.md) - Pole placement gain selection using Ackermann's formula.
- [are](5_control_design_tuning/are.md) - Algebraic Riccati equation solution.
- [care](5_control_design_tuning/care.md) - Continuous-time algebraic Riccati equation solution.
- [dare](5_control_design_tuning/dare.md) - Discrete-time algebraic Riccati equation solution.
- [dlqr](5_control_design_tuning/dlqr.md) - Linear-quadratic (LQ) state-feedback regulator for discrete-time state-space system.
- [kalman](5_control_design_tuning/kalman.md) - Design Kalman filter for state estimation.
- [lqe](5_control_design_tuning/lqe.md) - Kalman estimator design for continuous-time systems.
- [lqed](5_control_design_tuning/lqed.md) - Calculates the discrete Kalman estimator configuration based on a continuous cost function.
- [lqr](5_control_design_tuning/lqr.md) - Linear-Quadratic Regulator (LQR) design.
- [lqry](5_control_design_tuning/lqry.md) - Form linear-quadratic (LQ) state-feedback regulator with output weighting.
- [ord2](5_control_design_tuning/ord2.md) - Generate continuous second-order systems.
- [place](5_control_design_tuning/place.md) - Pole placement gain selection using robust eigenstructure assignment.

## Matrix Computations


    
Control-oriented matrix computations for state-space analysis.

  

### Functions

- [bdschur](6_matrix_computations/bdschur.md) - Block-diagonal Schur factorization.
- [cloop](6_matrix_computations/cloop.md) - Feedback connection of multiple models.
- [compreal](6_matrix_computations/compreal.md) - Companion realization of transfer functions.
- [ctrb](6_matrix_computations/ctrb.md) - Controllability of state-space model.
- [ctrbf](6_matrix_computations/ctrbf.md) - Compute controllability staircase form.
- [dlyap](6_matrix_computations/dlyap.md) - Discrete-time Lyapunov equations.
- [dsort](6_matrix_computations/dsort.md) - Sort discrete-time poles by magnitude.
- [esort](6_matrix_computations/esort.md) - Sort continuous-time poles by real part.
- [gram](6_matrix_computations/gram.md) - Controllability and observability Gramians.
- [lyap](6_matrix_computations/lyap.md) - Continuous Lyapunov equation solution.
- [obsv](6_matrix_computations/obsv.md) - Observability of state-space model.
- [obsvf](6_matrix_computations/obsvf.md) - Compute observability staircase form.
- [schord](6_matrix_computations/schord.md) - Order a Schur decomposition.

