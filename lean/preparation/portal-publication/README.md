# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős’s question on unimodality of the one-divisor interval density

## Original statement

    For every $n\in\mathbb N$, is the sequence $m\mapsto\varepsilon_1(n,m)$ on the integers $m>n+1$ weakly unimodal? Equivalently, for every $n$, does some integer $m_0\ge n+2$ make the sequence nondecreasing for $n+2\le m\le m_0$ and nonincreasing for $m\ge m_0$?

## Source or original work

    Paul Erdős, Some unconventional problems in number theory, Astérisque 61 (1979), printed p. 78.

## Definitions and assumptions

    For $n,m\in\mathbb N$, let $\varepsilon_1(n,m)$ be the natural density of positive integers $N$ with exactly one positive divisor $d$ satisfying $n<d<m$. Both interval inequalities are strict. The density is the limit of the proportion of such $N$ among the integers from $1$ to $X$ as the positive integer $X$ tends to infinity. This limit exists because the divisor condition is periodic with period equal to the least common multiple of the integers strictly between $n$ and $m$.

## Source attribution

Authors: Paul Erdős

Location: Astérisque 61, printed page seventy-eight, the question about unimodality as the upper endpoint increases.

Paul Erdős posed the question in 1979. Gérald Tenenbaum recorded its open status in 2013. Stijn Cambie disproved the conjecture in 2025. Trureturing formalized a counterexample with lower endpoint two.

Previous manuscript commit: `a87b406fd4b42ac3b7861dab0180ea66439ad28a`

## 中文题面

对每个 $n\in\mathbb N$，数列 $m\mapsto\varepsilon_1(n,m)$ 在整数 $m>n+1$ 上是否弱单峰？等价地，对每个 $n$，是否存在整数 $m_0\ge n+2$，使数列在 $n+2\le m\le m_0$ 上单调不减，在 $m\ge m_0$ 上单调不增？

## Mathematical value

The question asks whether, for every lower endpoint, the density of integers with exactly one divisor in the open interval is nondecreasing up to some upper endpoint and nonincreasing thereafter.

## 中文价值说明

这个问题询问，逐步提高约数区间的上端点时，恰有一个约数落在区间内的整数所占比例是否总是先单调不减，再单调不增。
