# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Name
Team 43 - Dylan Owen, Giovanni Soto
## Summary
We learned how to build both binary and one hot state machines in Verilog. We used D flip-flops to store the current state and combinational logic to determine the next state from the current state and input.
## Lab Questions

### Compare and contrast One Hot and Binary encodings
One Hot uses one flip-flop per state which makes the logic easier to write, but uses more hardware resources. The Binary encoding represents each state with a binary number using fewer flip-flops, but the logic is more complex.
### Which method did your team find easier, and why?
We found the One Hot method to be easier because we used 1 flip-flop per state, making it easier to differentiate while writing.
### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
One Hot is useful when it is more important to have a simple design at the cost of resources. Binary is useful when under resource constraints. Smaller machines may be better with One Hot and larger ones with Binary.

