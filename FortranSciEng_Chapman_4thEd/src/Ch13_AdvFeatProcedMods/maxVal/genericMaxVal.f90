! Generic subroutine to find maxval in an array
!  and optionally to find location of the 
!  max value.

MODULE generic_maxval

    IMPLICIT NONE 

    INTEGER, PARAMETER :: SGL = SELECTED_REAL_KIND(p=6)
    INTEGER, PARAMETER :: DBL = SELECTED_REAL_KIND(p=13)

    INTERFACE maxval
        MODULE PROCEDURE maxval_i   ! integer
        MODULE PROCEDURE maxval_r   ! real
        MODULE PROCEDURE maxval_d   ! double
        MODULE PROCEDURE maxval_c   ! complex
        MODULE PROCEDURE maxval_dc  ! double complex
    END INTERFACE

    CONTAINS
        SUBROUTINE maxval_i (array, nvals, value_max, pos_maxval )
            IMPLICIT NONE 
            ! List of calling args
            INTEGER, INTENT(IN) :: nvals                     ! number of vals
            INTEGER, INTENT(IN), DIMENSION(nvals) :: array ! input data
            INTEGER, INTENT(OUT) :: value_max                ! Max value
            INTEGER, INTENT(OUT),  OPTIONAL :: pos_maxval   ! Position

            ! Local variables
            INTEGER :: i                                    ! Index
            INTEGER :: pos_max                              ! Pos of max value

            ! Initialize the values to first value in array.
            value_max = array(1)
            pos_max = 1

            ! Find the extreme values in array(2) through array(nvals).
            DO i = 2, nvals
                IF (array(i) > value_max ) THEN 
                    value_max = array(i)
                END IF
            END DO

            ! Report results
            IF (PRESENT(pos_maxval)  ) THEN 
                pos_maxval = pos_max
            END IF 

            END SUBROUTINE maxval_i

            SUBROUTINE maxval_r (array, nvals, value_max, pos_maxval ) 
                IMPLICIT NONE
            ! Calling args
            INTEGER, INTENT(IN) :: nvals
            REAL(KIND=SGL), INTENT(IN), DIMENSION(nvals) :: array
            REAL(KIND=SGL), INTENT(OUT) :: value_max
            INTEGER, INTENT(OUT), OPTIONAL :: pos_maxval

            ! List of local variables:
            INTEGER :: i 
            INTEGER :: pos_max

            ! Initialize values to first value in array
            value_max = array(1)
            pos_max = 1

            ! Find the extreme values in array(2) through array(nvals).
            DO i = 2, nvals
                IF ( array(i) > value_max ) THEN
                    value_max = array(i)
                    pos_max = i
                END IF 
            END DO 

            ! Report the results 
            IF  (PRESENT(pos_maxval) ) THEN 
                pos_maxval = pos_max
            END IF 

            END SUBROUTINE maxval_r

            SUBROUTINE maxval_d (array, nvals, value_max, pos_maxval ) 
                IMPLICIT NONE 

            INTEGER, INTENT(IN) ::  nvals
            REAL(KIND=DBL), INTENT(IN), DIMENSION(nvals) :: array
            REAL(KIND=DBL), INTENT(OUT) :: value_max
            INTEGER, INTENT(OUT), OPTIONAL :: pos_maxval

            ! Local variables
            INTEGER :: i
            INTEGER :: pos_max

            ! Initialize the values to first value in array 
            value_max = array(1)
            pos_max = 1

            ! Find the extreme values in array(2) through array(nvals)
            DO i = 2, nvals
                IF (array(i) > value_max ) THEN 
                   value_max = array(i)
                   pos_max = i
                END IF 
            END DO 

           ! Report the results 
           IF (PRESENT(pos_maxval) ) THEN 
               pos_maxval = pos_max
           END IF 

           END SUBROUTINE maxval_d

           SUBROUTINE maxval_c ( array, nvals, value_max, pos_maxval ) 
               IMPLICIT NONE 
           ! List of calling args
           INTEGER, INTENT(IN) :: nvals
           COMPLEX(KIND=SGL), INTENT(IN), DIMENSION(nvals) :: array
           REAL(KIND=SGL), INTENT(OUT) :: value_max
           INTEGER, INTENT(OUT), OPTIONAL :: pos_maxval
           
           ! Local variables
           INTEGER :: i 
           INTEGER :: pos_max 
           
           ! Initialize the values to first value in array.
           value_max = ABS(array(1))
           pos_max = 1

           ! Find the extreme values in array(2) through array(nvals).
           DO i = 2,nvals
            IF ( ABS(array(i)) > value_max ) THEN 
                value_max = ABS(array(i))
                pos_max = i
            END IF 
           END DO 

           ! Report the results 
           IF ( PRESENT(pos_maxval) ) THEN
               pos_maxval = pos_max
           END IF 

           END SUBROUTINE maxval_c

            
           SUBROUTINE maxval_dc ( array, nvals, value_max, pos_maxval ) 
               IMPLICIT NONE 

               ! Calling args
               INTEGER, INTENT(IN) :: nvals
               COMPLEX(KIND=DBL), INTENT(IN), DIMENSION(nvals) :: array
               REAL(KIND=DBL), INTENT(OUT) :: value_max
               INTEGER, INTENT(OUT), OPTIONAL :: pos_maxval
                               
              ! List of local variables
              INTEGER :: i
              INTEGER :: pos_max

              ! Initialize the values to first value in array.
              value_max = ABS(array(1)) 
              pos_max = 1

             ! Find the extreme values in array(2) through array(nvals). 
             DO i = 2, nvals
                IF ( ABS(array(i)) > value_max ) THEN 
                   value_max = ABS(array(i))
                  pos_max = i
                END IF 
            END DO 

           ! Report the results 
            IF ( PRESENT(pos_maxval) ) THEN
               pos_maxval = pos_max
            END IF 

            END SUBROUTINE maxval_dc

       END MODULE generic_maxval 











        





            
























