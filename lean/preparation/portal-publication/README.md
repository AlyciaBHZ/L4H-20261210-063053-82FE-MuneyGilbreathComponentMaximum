# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Muney’s open question on the maximum number of Gilbreath extension components

## Original statement

    For every integer $n\ge 5$, is $\max_{S\in\mathcal G_n}\#\operatorname{comp}(K_S)=2^{n-4}$? Equivalently, for each such $n$, does every $S\in\mathcal G_n$ have at most $2^{n-4}$ runs, with at least one $S\in\mathcal G_n$ attaining that count?

## Source or original work

    Leila Muney, Holes in Valid-Extension Sets of Finite Gilbreath Sequences, arXiv:2606.23721v2, 16 July 2026. §16, Open questions, item (4), printed p. 29 (PDF p. 29).

## Definitions and assumptions

    For an integer sequence $S=(s_1,\ldots,s_n)$, set $s_a^{(0)}=s_a$ and $s_a^{(b)}=\lvert s_{a+1}^{(b-1)}-s_a^{(b-1)}\rvert$ for $1\le b\le n-1$ and $1\le a\le n-b$. The sequence is Gilbreath if $s_1^{(b)}=1$ for every $1\le b\le n-1$. Let $\mathcal G_n$ be the strictly increasing Gilbreath integer sequences of length $n$ with $(s_1,s_2)=(2,3)$. For $S\in\mathcal G_n$ let $K_S=\{k\in\mathbb Z:(s_1,\ldots,s_n,k)\text{ is Gilbreath}\}$. The appended value $k$ can be any integer. For a finite set $X$ of integers of a single parity, let $\#\operatorname{comp}(X)$ count the maximal runs of common difference $2$, including singleton runs.
