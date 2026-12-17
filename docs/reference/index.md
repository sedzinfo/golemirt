# Package index

## App

- [`run_app()`](https://sedzinfo.github.io/golemirt/reference/run_app.md)
  : Explore IRT models and how their parameters are estimated

## Models

Response functions of the models in the Models menu

- [`compute_prob_4pl()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_4pl.md)
  : Compute the four-parameter logistic item response function
- [`compute_prob_gpcm()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_gpcm.md)
  : Compute the category response curves of the generalized partial
  credit model
- [`compute_prob_grsm()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_grsm.md)
  : Compute the category response curves of the generalized rating scale
  model
- [`compute_prob_grm()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_grm.md)
  : Compute the category response curves of the graded response model
- [`compute_prob_nrm()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_nrm.md)
  : Compute the category response curves of the nominal response model
- [`compute_prob_tirt()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_tirt.md)
  [`compute_prob_tirt_pair()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_tirt.md)
  [`compute_prob_tirt_intercept()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_tirt.md)
  : Compute the probit response functions of Thurstonian IRT
- [`compute_prob_mirt()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_mirt.md)
  : Compute the response surface of a two-dimensional dichotomous item
- [`compute_info_mirt()`](https://sedzinfo.github.io/golemirt/reference/compute_info_mirt.md)
  : Compute the information surface of a two-dimensional dichotomous
  item
- [`compute_item_vector()`](https://sedzinfo.github.io/golemirt/reference/compute_item_vector.md)
  : Compute the item vector of a compensatory two-dimensional item

## Estimation

The estimation methods of the Estimation menu

- [`generate_response_pattern()`](https://sedzinfo.github.io/golemirt/reference/generate_response_pattern.md)
  : Generate the response pattern of a raw score
- [`simulate_responses()`](https://sedzinfo.github.io/golemirt/reference/simulate_responses.md)
  : Simulate dichotomous responses
- [`compute_loglik_surface()`](https://sedzinfo.github.io/golemirt/reference/compute_loglik_surface.md)
  : Compute the log-likelihood surface of an item's discrimination and
  difficulty
- [`compute_surface_maximum()`](https://sedzinfo.github.io/golemirt/reference/compute_surface_maximum.md)
  : Compute the highest point of a log-likelihood surface
- [`compute_loglik_rasch()`](https://sedzinfo.github.io/golemirt/reference/compute_loglik_rasch.md)
  : Compute the log-likelihood of a response pattern under the Rasch
  model
- [`compute_newton_raphson_rasch()`](https://sedzinfo.github.io/golemirt/reference/compute_newton_raphson_rasch.md)
  : Compute Newton-Raphson steps towards the maximum likelihood estimate
  of ability
- [`compute_prior_weights()`](https://sedzinfo.github.io/golemirt/reference/compute_prior_weights.md)
  : Compute the prior weights at quadrature points
- [`compute_eap_map()`](https://sedzinfo.github.io/golemirt/reference/compute_eap_map.md)
  : Compute EAP and MAP estimates of ability by quadrature

## Adaptive testing

The CAT tab: questionnaires as csv files and the adaptive test session

- [`generate_irt_models()`](https://sedzinfo.github.io/golemirt/reference/generate_irt_models.md)
  : Generate the IRT models
- [`read_questionnaire()`](https://sedzinfo.github.io/golemirt/reference/read_questionnaire.md)
  : Read a questionnaire
- [`generate_questionnaire_from_mirt()`](https://sedzinfo.github.io/golemirt/reference/generate_questionnaire_from_mirt.md)
  : Generate a questionnaire table from a mirt model
- [`write_questionnaire()`](https://sedzinfo.github.io/golemirt/reference/write_questionnaire.md)
  : Save a questionnaire table
- [`validate_questionnaire_against_mirt()`](https://sedzinfo.github.io/golemirt/reference/validate_questionnaire_against_mirt.md)
  : Check a questionnaire against its mirt model
- [`get_example_questionnaires()`](https://sedzinfo.github.io/golemirt/reference/get_example_questionnaires.md)
  : Get the example questionnaires
- [`cat_start()`](https://sedzinfo.github.io/golemirt/reference/cat_start.md)
  : Start an adaptive test
- [`cat_item()`](https://sedzinfo.github.io/golemirt/reference/cat_item.md)
  : The item to show now
- [`cat_answer()`](https://sedzinfo.github.io/golemirt/reference/cat_answer.md)
  : Answer the current item
- [`cat_results()`](https://sedzinfo.github.io/golemirt/reference/cat_results.md)
  : Results of a CAT session

## Adaptive testing engines

Response probabilities, information, item selection, likelihood and EAP
of the six models, the same as catR

- [`compute_eap_dichotomous()`](https://sedzinfo.github.io/golemirt/reference/compute_eap_dichotomous.md)
  : compute theta EAP estimation
- [`compute_eap_ggrm()`](https://sedzinfo.github.io/golemirt/reference/compute_eap_ggrm.md)
  : compute theta EAP estimation under the generalized graded response
  model
- [`compute_eap_grm()`](https://sedzinfo.github.io/golemirt/reference/compute_eap_grm.md)
  : compute theta EAP estimation under the graded response model
- [`compute_eap_map()`](https://sedzinfo.github.io/golemirt/reference/compute_eap_map.md)
  : Compute EAP and MAP estimates of ability by quadrature
- [`compute_eap_nrm()`](https://sedzinfo.github.io/golemirt/reference/compute_eap_nrm.md)
  : compute theta EAP estimation under the nominal response model
- [`compute_eap_pcm()`](https://sedzinfo.github.io/golemirt/reference/compute_eap_pcm.md)
  : compute theta EAP estimation under the partial credit model
- [`compute_eap_rsm()`](https://sedzinfo.github.io/golemirt/reference/compute_eap_rsm.md)
  : compute theta EAP estimation under the rating scale model
- [`compute_eap_se_dichotomous()`](https://sedzinfo.github.io/golemirt/reference/compute_eap_se_dichotomous.md)
  : compute standard error of theta EAP estimation
- [`compute_eap_se_ggrm()`](https://sedzinfo.github.io/golemirt/reference/compute_eap_se_ggrm.md)
  : compute standard error of theta EAP estimation under the generalized
  graded response model
- [`compute_eap_se_grm()`](https://sedzinfo.github.io/golemirt/reference/compute_eap_se_grm.md)
  : compute standard error of theta EAP estimation under the graded
  response model
- [`compute_eap_se_nrm()`](https://sedzinfo.github.io/golemirt/reference/compute_eap_se_nrm.md)
  : compute standard error of theta EAP estimation under the nominal
  response model
- [`compute_eap_se_pcm()`](https://sedzinfo.github.io/golemirt/reference/compute_eap_se_pcm.md)
  : compute standard error of theta EAP estimation under the partial
  credit model
- [`compute_eap_se_rsm()`](https://sedzinfo.github.io/golemirt/reference/compute_eap_se_rsm.md)
  : compute standard error of theta EAP estimation under the rating
  scale model
- [`compute_ii_dichotomous()`](https://sedzinfo.github.io/golemirt/reference/compute_ii_dichotomous.md)
  : compute item information under the 4PL model
- [`compute_ii_ggrm()`](https://sedzinfo.github.io/golemirt/reference/compute_ii_ggrm.md)
  : compute item information under the generalized graded response model
- [`compute_ii_grm()`](https://sedzinfo.github.io/golemirt/reference/compute_ii_grm.md)
  : compute item information under the graded response model
- [`compute_ii_nrm()`](https://sedzinfo.github.io/golemirt/reference/compute_ii_nrm.md)
  : compute item information under the nominal response model
- [`compute_ii_pcm()`](https://sedzinfo.github.io/golemirt/reference/compute_ii_pcm.md)
  : compute item information under the partial credit model
- [`compute_ii_rsm()`](https://sedzinfo.github.io/golemirt/reference/compute_ii_rsm.md)
  : compute item information under the rating scale model
- [`compute_info_mirt()`](https://sedzinfo.github.io/golemirt/reference/compute_info_mirt.md)
  : Compute the information surface of a two-dimensional dichotomous
  item
- [`compute_item_vector()`](https://sedzinfo.github.io/golemirt/reference/compute_item_vector.md)
  : Compute the item vector of a compensatory two-dimensional item
- [`compute_likelihood_dichotomous()`](https://sedzinfo.github.io/golemirt/reference/compute_likelihood_dichotomous.md)
  : compute the likelihood of a dichotomous response pattern
- [`compute_likelihood_ggrm()`](https://sedzinfo.github.io/golemirt/reference/compute_likelihood_ggrm.md)
  : compute the likelihood of a polytomous response pattern
- [`compute_likelihood_grm()`](https://sedzinfo.github.io/golemirt/reference/compute_likelihood_grm.md)
  : compute the likelihood of a polytomous response pattern
- [`compute_likelihood_nrm()`](https://sedzinfo.github.io/golemirt/reference/compute_likelihood_nrm.md)
  : compute the likelihood of a polytomous response pattern
- [`compute_likelihood_pcm()`](https://sedzinfo.github.io/golemirt/reference/compute_likelihood_pcm.md)
  : compute the likelihood of a polytomous response pattern
- [`compute_likelihood_rsm()`](https://sedzinfo.github.io/golemirt/reference/compute_likelihood_rsm.md)
  : compute the likelihood of a polytomous response pattern
- [`compute_loglik_rasch()`](https://sedzinfo.github.io/golemirt/reference/compute_loglik_rasch.md)
  : Compute the log-likelihood of a response pattern under the Rasch
  model
- [`compute_loglik_surface()`](https://sedzinfo.github.io/golemirt/reference/compute_loglik_surface.md)
  : Compute the log-likelihood surface of an item's discrimination and
  difficulty
- [`compute_newton_raphson_rasch()`](https://sedzinfo.github.io/golemirt/reference/compute_newton_raphson_rasch.md)
  : Compute Newton-Raphson steps towards the maximum likelihood estimate
  of ability
- [`compute_next_item_dichotomous()`](https://sedzinfo.github.io/golemirt/reference/compute_next_item_dichotomous.md)
  : select the next item by maximum Fisher information
- [`compute_next_item_ggrm()`](https://sedzinfo.github.io/golemirt/reference/compute_next_item_ggrm.md)
  : select the next item by maximum Fisher information
- [`compute_next_item_grm()`](https://sedzinfo.github.io/golemirt/reference/compute_next_item_grm.md)
  : select the next item by maximum Fisher information
- [`compute_next_item_nrm()`](https://sedzinfo.github.io/golemirt/reference/compute_next_item_nrm.md)
  : select the next item by maximum Fisher information
- [`compute_next_item_pcm()`](https://sedzinfo.github.io/golemirt/reference/compute_next_item_pcm.md)
  : select the next item by maximum Fisher information
- [`compute_next_item_rsm()`](https://sedzinfo.github.io/golemirt/reference/compute_next_item_rsm.md)
  : select the next item by maximum Fisher information
- [`compute_normal_density()`](https://sedzinfo.github.io/golemirt/reference/compute_normal_density.md)
  : Compute the normal density
- [`compute_pi_dichotomous()`](https://sedzinfo.github.io/golemirt/reference/compute_pi_dichotomous.md)
  : compute response probabilities and derivatives
- [`compute_pi_ggrm()`](https://sedzinfo.github.io/golemirt/reference/compute_pi_ggrm.md)
  : compute category response probabilities and derivatives under the
  generalized graded response model
- [`compute_pi_grm()`](https://sedzinfo.github.io/golemirt/reference/compute_pi_grm.md)
  : compute category response probabilities and derivatives under the
  graded response model
- [`compute_pi_nrm()`](https://sedzinfo.github.io/golemirt/reference/compute_pi_nrm.md)
  : compute category response probabilities and derivatives under the
  nominal response model
- [`compute_pi_pcm()`](https://sedzinfo.github.io/golemirt/reference/compute_pi_pcm.md)
  : compute category response probabilities and derivatives under the
  partial credit model
- [`compute_pi_rsm()`](https://sedzinfo.github.io/golemirt/reference/compute_pi_rsm.md)
  : compute category response probabilities and derivatives under the
  rating scale model
- [`compute_prior_weights()`](https://sedzinfo.github.io/golemirt/reference/compute_prior_weights.md)
  : Compute the prior weights at quadrature points
- [`compute_prob_4pl()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_4pl.md)
  : Compute the four-parameter logistic item response function
- [`compute_prob_gpcm()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_gpcm.md)
  : Compute the category response curves of the generalized partial
  credit model
- [`compute_prob_grm()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_grm.md)
  : Compute the category response curves of the graded response model
- [`compute_prob_grsm()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_grsm.md)
  : Compute the category response curves of the generalized rating scale
  model
- [`compute_prob_mirt()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_mirt.md)
  : Compute the response surface of a two-dimensional dichotomous item
- [`compute_prob_nrm()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_nrm.md)
  : Compute the category response curves of the nominal response model
- [`compute_prob_tirt()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_tirt.md)
  [`compute_prob_tirt_pair()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_tirt.md)
  [`compute_prob_tirt_intercept()`](https://sedzinfo.github.io/golemirt/reference/compute_prob_tirt.md)
  : Compute the probit response functions of Thurstonian IRT
- [`compute_surface_maximum()`](https://sedzinfo.github.io/golemirt/reference/compute_surface_maximum.md)
  : Compute the highest point of a log-likelihood surface
- [`integrate_cat()`](https://sedzinfo.github.io/golemirt/reference/integrate_cat.md)
  : compute integral of f(x)

## Plots

The plots of the app

- [`plot_category_curves()`](https://sedzinfo.github.io/golemirt/reference/plot_category_curves.md)
  : Plot category response curves
- [`plot_tirt()`](https://sedzinfo.github.io/golemirt/reference/plot_tirt.md)
  : Plot a Thurstonian IRT response function
- [`plot_mirt_surface()`](https://sedzinfo.github.io/golemirt/reference/plot_mirt_surface.md)
  : Plot a surface over the ability plane
- [`plot_mirt_contour()`](https://sedzinfo.github.io/golemirt/reference/plot_mirt_contour.md)
  : Plot the contours of a two-dimensional item
- [`plot_newton_raphson()`](https://sedzinfo.github.io/golemirt/reference/plot_newton_raphson.md)
  : Plot a Newton-Raphson step
- [`plot_loglik_surface()`](https://sedzinfo.github.io/golemirt/reference/plot_loglik_surface.md)
  : Plot a log-likelihood surface
- [`plot_loglik_surfaces()`](https://sedzinfo.github.io/golemirt/reference/plot_loglik_surfaces.md)
  : Plot log-likelihood surfaces for several lower asymptotes
- [`plot_prior()`](https://sedzinfo.github.io/golemirt/reference/plot_prior.md)
  [`plot_tracelines()`](https://sedzinfo.github.io/golemirt/reference/plot_prior.md)
  [`plot_likelihood()`](https://sedzinfo.github.io/golemirt/reference/plot_prior.md)
  [`plot_posterior()`](https://sedzinfo.github.io/golemirt/reference/plot_prior.md)
  [`plot_eap_combined()`](https://sedzinfo.github.io/golemirt/reference/plot_prior.md)
  : Plot the parts of an EAP and MAP estimation
- [`plot_cat_trajectory()`](https://sedzinfo.github.io/golemirt/reference/plot_cat_trajectory.md)
  : Plot the course of a CAT session

## UI

Internal functions not meant to run independently

## Server

Internal functions not meant to run independently
