                
                identification division.
                program-id. loadmast.
                environment division.
                input-output section.
                file-control.
                select master-file assign to "test/master.idx" 
                    organization is indexed
                    access mode is sequential
                    record key is CU-ACC
                    file status is WS-STATUS.
                select input-file assign to "test/master.dat"
                    organization is line sequential.   
                data division.
                file section.
                FD input-file.
                01 input-record pic x(37).
                FD master-file.
                copy "custrec.cpy".
                working-storage section.
                01 WS-STATUS pic xx.
                01 WS-EOF pic x value "N".
                procedure division.
                main-para.
                    open input input-file
                    open output master-file
                    perform until WS-EOF = "Y"
                        read input-file
                            at end move "Y" to WS-EOF
                            not at end
                                move input-record to cust-record
                                write cust-record
                                display CU-ACC
                                display WS-STATUS
                        end-read
                    end-perform
                    close input-file
                    close master-file
                    stop run.
