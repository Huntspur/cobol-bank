                identification division.
                program-id. bankrun.
                environment division.
                input-output section.
                file-control.
                    select trans-file assign to "test/transactions.dat"
                        organization is line sequential.
                    select reject-file assign to "test/rejects.dat"
                        organization is line sequential.
                    select report-file assign to "test/reports.txt"
                        organization is line sequential.
                    select master-file assign to "test/master.idx" 
                        organization is indexed
                        access mode is random
                        record key is CU-ACC
                        file status is WS-STATUS.
                data division.
                file section.
                FD trans-file.
                copy "transrec.cpy".
                FD reject-file.
                01 reject-record.
                    05 RJ-DATA pic x(18).
                    05 filler pic x.
                    05 RJ-CODE pic x(3).
                FD report-file.
                01 report-line pic x(60).
                FD master-file.
                copy "custrec.cpy".
                working-storage section.
                01 WS-EOF   pic x value "N".
                01 WS-COUNT pic 9(5) value 0.
                01 WS-DEP-TOTAL pic 9(9)V99 value 0.
                01 WS-WD-TOTAL pic 9(9)V99 value 0.
                01 WS-REJ-TOTAL pic 9(5) value 0.
                01 WS-SHOW pic Z(8)9.99.
                01 WS-STATUS pic xx.
                procedure division.
                main-para.
                    open input trans-file
                    open output reject-file
                    open output report-file
                    open i-o master-file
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
                                        move TR-ACC to CU-ACC
                                        read master-file
                                        invalid key
                                            add 1 to WS-REJ-TOTAL
                                            move spaces to reject-record
                                            move trans-record to RJ-DATA
                                            move "R03" to RJ-CODE
                                            write reject-record
                                            end-write
                                        not invalid key
                                            add TR-AMM to WS-DEP-TOTAL
                                            add TR-AMM to CU-BAL
                                            rewrite cust-record
                                        end-read
                                    when "W"
                                        move TR-ACC to CU-ACC
                                        read master-file
                                        invalid key
                                            add 1 to WS-REJ-TOTAL
                                            move spaces to reject-record
                                            move trans-record to RJ-DATA
                                            move "R03" to RJ-CODE
                                            write reject-record
                                            end-write
                                        not invalid key
                                            if TR-AMM > CU-BAL
                                            add 1 to WS-REJ-TOTAL
                                            move spaces to reject-record
                                            move trans-record to RJ-DATA
                                            move "R04" to RJ-CODE
                                            write reject-record
                                            end-write
                                            else
                                            add TR-AMM to WS-WD-TOTAL
                                            subtract TR-AMM from CU-BAL
                                            rewrite cust-record
                                            end-if
                                        end-read
                                    when other
                                        add 1 to WS-REJ-TOTAL
                                        move spaces to reject-record
                                        move trans-record to RJ-DATA
                                        move "R01" to RJ-CODE
                                        write reject-record
                                        end-write
                                    end-evaluate
                                end-if
                        end-read
                    end-perform
                    move spaces to report-line
                    string "Records read: " WS-COUNT
                        delimited by size into report-line
                    write report-line
                    move WS-DEP-TOTAL to WS-SHOW
                    move spaces to report-line
                    string "Total deposits :" WS-SHOW
                        delimited by size into report-line
                    write report-line
                    move WS-WD-TOTAL TO WS-SHOW
                    move spaces to report-line
                    string "Total Withdrawals: " WS-SHOW
                        delimited by size into report-line
                    write report-line
                    move spaces to report-line
                    string "Total Rejects: " WS-REJ-TOTAL
                        delimited by size into report-line
                    write report-line
                    close trans-file
                    close reject-file
                    close report-file
                    close master-file
                    display WS-COUNT
                    move WS-DEP-TOTAL to WS-SHOW
                    display "Deposits: " WS-SHOW
                    move WS-WD-TOTAL to WS-SHOW
                    display "Withdrawals: " WS-SHOW
                    display "Rejects: " WS-REJ-TOTAL
                    stop run.




