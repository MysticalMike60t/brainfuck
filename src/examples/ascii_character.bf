// == Initial Memory Block (Memory Pointer position indicated by parenthesis): (0)[0][0][0][0][0]
// Move memory pointer to second memory block, leaving first block set to 0
//      >
// == New Memory Block: [0](0)[0][0][0][0]
// Increment 9 times (x = 9)
//      +++++++++
// == New Memory Block: [0](9)[0][0][0][0]
// Set a loop (think of it as multiplication)
//      [
// Move memory pointer back to the first memory block
//      <
// == New Memory Block: (0)[9][0][0][0][0]
// Increment 8 times (y = 8)
//      ++++++++
// == New Memory Block: (8)[9][0][0][0][0]
// Move memory pointer to second block and decrease value by 1
//      >-
// == New Memory Block: [8](8)[0][0][0][0]
// Close the loop
//      ]
// When ran, it loops twice. Adding memory block 1's initial value to its current value, and subtracting memory block 2's value by 1
// == New Memory Block: (16)[7][0][0][0][0]
// It continues this loop until only memory block 1 has a value
// == New Memory Block: (72)[0][0][0][0][0]
// Print the ASCII character "H" from the code (72)
//      <.

>+++++++++[<++++++++>-]<.
