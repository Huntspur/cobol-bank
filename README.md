READ ME IS FOR ME TO WRITE NOTES AS I GO ALONG

What the proj does so far
    bankrun.cbl reads transaction file, validates the inputs, then totals inputs and withdrawals while also 
    presenting reasons for rejections

    code R01 - invalid transaction type
         R02 - amount is not a number

ACC00001D000010000

Example transaction first 8 chars is account num - COBOL picture x(8)
D/W means withdraw or deposit - COBOL picture x
chars 10-18 amount with 2 implied decimals - 9(7)V99

pic x would hold text
pic 9(5) hold five digit num for example

Cobol syntax ive covered so far:
    structure
        identification division - names program - programid
        environment division - connects program to fules
        data division - declaring the data to be used
        procedure dvision - hold the code that actually runs

    layout
        columns
        7 - * used to comment
        8 to 11 division, section, paragraph names, FD, 01 etc
        12-72 - statements such as open and add
        full stop ends declaration or sentence

    files
        select....assign to - links name in code to file on disk
        organisation is loine sequential - a text file with one record per line
        file section - where file records are described
        FD - file description, introduces a files record

    variables
        working-storage section - variables that are used when program runs
        01 - level number: top level item /whole record
        05 - a field inside the item above it
        pic - picture which is the type and size of a value
        x- any character x(8) is 8 characters
        9 - a digit 9(5) is 5 digits
        V - an impied decimal point, not stored 
        Z - a digit shown as a space as if it were a leading 0
        value - the starting value

        for example, `9(7)V99` is 7 digits, then 2 decimal places.

    statements
        open input / close - open a file for reading / closing it
        read ... end-read - get the next record
        at end /not at end - what to do if there is/isnt a record
        perform until ... end-perform - repeat until a condition is true
        evaluate ... end-evaluate - choose an action based on a value
        when other - if there is no match
        move A to B - copy A to B
        add A to B - add A value to B 
        display - print to screen
        stop run - end the program
        open output - create a file for writing to 
        write - add a record to a file
        if...else..end-if - choose between actions 
        is not numeric - true if field is not valid number
        string...into - join pieces of text together
        move spaces to - blank out a field
        filler - an unamed gap in a record
        copy - pull in code form copy book


