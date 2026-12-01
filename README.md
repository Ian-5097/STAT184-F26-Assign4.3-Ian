# STAT184-HW-Template
 STAT184 Github Day 1 HW Template

Introduction: 
This repository holds my work for assignment 3.1. Using the built-in diamonds dataset from ggplot2, the goal was to
calculate summary statistics for diamond length(x), width(y), and depth(z) grouped by cut quality
Implementation: 
I used dplyr to group the dataset by cut and compute nine summary metrics: count, min, q1, median, q2, max, MAD, mean, and SD 
while ignoring the missing values. At first, I wrote out each statistic manually, which was not optimal. Then I revised my code 
and created a table that was easier to read and generated with more efficient code.
Results and Calculations: 
My final code outputs a single summary table comparing the dimensions of diamonds across all five cut categories. overall, 
this assignment showed me how much cleaner and more scalable data summaries become when using the across function instead 
of repeating calculations for every column. 
Contact:
Feel free to reach out to me at 
ijo5096@psu.edu
