# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chowla’s cosine problem (Erdős Problem 510)

## Original statement

    Does there exist an absolute constant $c>0$ such that for every such set $A$ there is an angle $\theta\in\mathbb{R}$ satisfying
    
    $$\sum_{n\in A}\cos(n\theta)<-c\sqrt{N}\,?$$

## Source or original work

    Paul Erdős, Some unsolved problems, 1961, Section IV, item 2, pp. 247–248, credits Sarvadaman Chowla, who states the conjecture in Some Applications of a Method of A. Selberg, 1965, pp. 128 and 130.

## Definitions and assumptions

    Let $A$ be a nonempty finite set of positive integers, and set $N=|A|$. Each frequency occurs once, with coefficient one and zero phase.

## Source attribution

Authors: Sarvadaman Chowla

Location: Erdős, Some unsolved problems, Section IV, item 2, printed p. 248, opening paragraph, referring to equation (IV.2.2) on printed p. 247. Chowla, Some Applications of a Method of A. Selberg, Section 1, printed pp. 128 and 130, equations (1) and (14).

Sarvadaman Chowla proposed the square-root bound, as reported by Paul Erdős in 1961 and stated by Chowla in 1965. Nesmith C. Ankeny and Chowla posed the earlier question of divergence of the least negative depth. The 2026 prime-square counterexample and written proof were produced by Astra 6.2 prompted by Shengtong Zhang. The Lean formalization was produced by Claude Opus 5.5 agents in Cursor under Zhang’s direction and is registered at Palomar.

Previous manuscript commit: `001aeb5ba006187725202cdd8f95c871796adb84`

## 中文题名

Chowla 余弦和问题（Erdős 第 510 题）

## 中文题面

是否存在绝对常数 $c>0$，使得对每个这样的集合 $A$，都存在实数角 $\theta\in\mathbb{R}$ 满足

$$\sum_{n\in A}\cos(n\theta)<-c\sqrt{N}\,?$$

## 中文假设

设 $A$ 是非空的有限正整数集合，记 $N=|A|$。每个频率只出现一次，系数为一，相位为零。
