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
Rowen Lair
## Summary
In this lab we built two state machines, one with a onehot encoding and one with a binary encoding.
## Lab Questions

### Compare and contrast One Hot and Binary encodings
One-hot encodings have n dffs which each store whether they are the current state as their Q. Then on positive clock edge they will all check their Data if they are next based on the current state and w and store a new Q. Binary encodings instead have Log2(N) dffs, which each store a digit of the current state's encoding in binary. Then they can find their digit of the next state based of the digits of the current state and w. 

### Which method did your team find easier, and why?
I found it much easier to write one-hot because it was hard to think about digits in relation to the letter of the state in binary encoding. However, it was a lot less cumbersome and had a clearer way to see the current state with LEDs. 
### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
You would have to use binary encoding when dealing with a large number of states. One hot needs N dffs but binary only needs log2(N), so it's more efficient. 

