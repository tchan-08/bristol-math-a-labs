1. The COMS10014 mock exam consists of 32 multiple choice questions, where each 5 possible options. Suppose a student attempts the exam by guessing each question.

a. Calculate the probability that the student gets 16 questions correct.

$"Ber"(P) = 1/5$

$B(32, 1/5) = binom(32,16) times (1/5)^16 times (4/5)^16 = 1.1088 times 10^(-4)$

b. Calculate the probability that the student gets 10 or fewer questions correct.

$sum_(i=0)^10 = binom(32,i) times (1/5)^i times (4/5)^(32-i) = 0.959$

c. Calculate the probability that the student gets more than 20 questions correct.

$sum_(i=21)^32 = binom(32, i) times (1/5)^i times (4/5)^(32-i) = 2.6496 times 10^(-8)$

Suppose a 2nd student knows the answer to 10 of the questions, and guesses the remaining ones.

d. Repeat the above questions, but for this answer.

i. $B(6, 1/5) = binom(22,6) times (1/5)^6 times (4/5)^(16) = 0.134$

ii. $B(0, 4/5) = (4/5)^22 = 7.379 times 10^(-3)$

iii. $sum_(i=11)^(22) binom(32, i) times (1/5)^i times (4/5)^(32-i) = 1.590 times 10^(-3)$
=
2. I am not very good at crazy golf. On each shot, I either get a hole-in-one with probability $1/3$, or hit the ball off the course, meaning I have to restart that hole. There are 18 holes on the course.

a. What is my expected score (total number of shots across all holes)?

$E[X] = 1/(1/3) = 3$

Suppose my cumulative score after 16 holes is 50.

b. What is the probability I get a total score strictly better  than my expected score?

$P(X < 3) = 1/3 times 1/3 + 1/3 times 2/3 times 1/3 + 2/3 + 1/3 + 1/3 = 7/27$
=
3.

a. A computer system has a log-in system that depends that depends on 7 different microservices. Logging in only succeed if all microservices succeed, and each one independently fails with 1% probability. What is the chance that a log-in succeeds?

$P("Login success") = 0.99^7 = 0.932$

b. How low must the fail rate for the individual services be so that the probability of a log-in failing is at most 1%?

$x^7 <= 0.01$

$x <= root(7, 0.01)$

$x <= 0.00143$

Each microservice needs a minimum of $0.48$ to crash, for the probability of a log-in fail at most 1%
#pagebreak()
c. The same as above, but with $n$ microservices, each of which has a probability $p$ of failing?

$p^n <= 0.01$

$p <= root(n, 0.01)$

d. Now suppose there are 7 machines running is parallel that can all process log-ins, and a log-in succeeds if any one of them succeeds. They are fail independently with some probability. What can the maximum for this probability be so that the chance of a log-in failing is at most 1%?

$1 - (1-x)^7 = 0.01$

$0.99 = (1-x)^7$

$root(7, 0.99) = 1 - x$

$x = 1 - root(7,0.99)$

$x = 0.48$
=
4. The number of times that any person contracts a cold in a year is a Poisson random variable with parameter $lambda = 5$.

a. What is the probability a person contracts at least one cold in a year?

$P(X=1) = e^(-5) times (5^1)/(1!) = 0.0337$

