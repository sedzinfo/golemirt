# Compute the log-likelihood of a response pattern under the Rasch model

The log of the probability of the given responses to items with known
difficulties, at each ability, \$\$LL(\theta) = \sum_i \left\[u_i
(\theta - b_i) - \log(1 + \exp(\theta - b_i))\right\],\$\$ where \\u_i\\
is 1 for a correct response and 0 for an incorrect one. Its maximum is
the maximum likelihood estimate of ability, which
[`compute_newton_raphson_rasch()`](https://sedzinfo.github.io/golemirt/reference/compute_newton_raphson_rasch.md)
looks for.

## Usage

``` r
compute_loglik_rasch(theta, responses, b)
```

## Arguments

- theta:

  Numeric vector of abilities.

- responses:

  Ones and zeros, the responses to the items.

- b:

  Difficulties of the items.

## Value

A numeric vector of log-likelihoods, one for each value of `theta`.

## Examples

``` r
compute_loglik_rasch(
  theta = c(-1, 0, 1), responses = generate_response_pattern(score = 2),
  b = c(-1.90, -0.60, -0.25, 0.30, 0.45)
)
#> [1] -2.092772 -2.450418 -3.848071
```
