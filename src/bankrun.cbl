                identification division.
                program-id. bankrun.
                environment division.
                input-output section.
                file-control.
                    select trans-file assign to "test/transactions.dat"
                        organization is line sequential.
                    select reject-file assign to "test/rejects.dat"
                        organization is line sequential.
                data division.
                file section.
                FD trans-file.
                01 trans-record.
                    05 TR-ACC pic x(8).
                    05 TR-TYP pic x.
                    05 TR-AMM pic 9(7)V99.
                FD reject-file.
                01 reject-record.
                    05 RJ-DATA pic x(18).
                    05 filler pic x.
                    05 RJ-CODE pic x(3).
                working-storage section.
                01 WS-EOF   pic x value "N".
                01 WS-COUNT pic 9(5) value 0.
                01 WS-DEP-TOTAL pic 9(9)V99 value 0.
                01 WS-WD-TOTAL pic 9(9)V99 value 0.
                01 WS-REJ-TOTAL pic 9(5) value 0.
                01 WS-SHOW pic Z(8)9.99.
                procedure division.
                main-para.
                    open input trans-file
                    open output reject-file
                    perform until WS-EOF = "Y"
                        read trans-file
                            at end move "Y" to WS-EOF
                            not at end 
                                display trans-record
                                add 1 to WS-COUNT
                                if TR-AMM is not numeric
                                    add 1 to WS-REJ-TOTAL
                                    move spaces to reject-record
                                    move trans-record to RJ-DATA
                                    move "R02" to RJ-CODE
                                    write reject-record
                                else
                                    evaluate TR-TYP
                                    when "D"
                                        add TR-AMM to WS-DEP-TOTAL
                                    when "W"
                                        add TR-AMM to WS-WD-TOTAL
                                    when other
                                        add 1 to WS-REJ-TOTAL
                                        move spaces to reject-record
                                        move trans-record to RJ-DATA
                                        move "R01" to RJ-CODE
                                        write reject-record
                                end-evaluate
                                end-if
                        end-read
                    end-perform
                    close trans-file
                    close reject-file
                    display WS-COUNT
                    move WS-DEP-TOTAL to WS-SHOW
                    display "Deposits: " WS-SHOW
                    move WS-WD-TOTAL to WS-SHOW
                    display "Withdrawals: " WS-SHOW
                    display "Rejects: " WS-REJ-TOTAL
                    stop run.




