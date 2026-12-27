            identification division.
            program-id. bankrun.
            environment division.
            input-output section.
            file-control.
                select trans-file assign to "test/transactions.dat"
                    organization is line sequential.
            data division.
            file section.
            FD trans-file.
            01 trans-record.
                05 TR-ACC pic x(8).
                05 TR-TYP pic x.
                05 TR-AMM pic 9(7)V99.
            working-storage section.
            01 WS-EOF   pic x value "N".
            procedure division.
            main-para.
                open input trans-file
                perform until WS-EOF = "Y"
                    read trans-file
                        at end move "Y" to WS-EOF
                        not at end display trans-record
                    end-read
                end-perform
                close trans-file
                stop run.




