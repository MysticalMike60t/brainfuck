[
  Header comment. The first cell starts at 0, so this is skipped.
  Punctuation is safe here, and so are [balanced [brackets]].
]

++++++++        Plain comment: Set the counter to 8
[               Loop 8 times
  >+++++++++    Add 9 to the next cell
  <-            Subtract 1 from the counter
]
[After-loop comment. The counter just hit 0, so this is skipped.]

>.              Print H (72)

>[Mid-program comment. The H cell isn't 0, so step to an empty cell first.]<

+++++++++++     Add 11
+++++++++++     Add 11
+++++++++++     Add 11
.               Print i (105)

>++++++++++.    Print a newline (10)
