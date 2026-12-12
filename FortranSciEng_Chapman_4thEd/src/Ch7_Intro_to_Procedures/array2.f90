! Figure 7-6

PROGRAM array2
! Purpose:
!       To illustrate the effect of accessing an
!       out-of-bounds array element.

! This program has a 5 element array, which are initialized to zero
! then the subroutine sub1 is called, which modifies 6 elements of
! array a, despite the array only having 5 elements. 
!

IMPLICIT NONE 
INTEGER :: i
REAL, DIMENSION(5) :: a = 0.

CALL sub1 ( a, 5, 6 )

! Write out the values of array a
DO i = 1, 6
        WRITE (*,100) i, a(i)
        100 FORMAT ( 'A(', I1, ') = ', F6.2 )
END DO 


END PROGRAM array2

SUBROUTINE sub1 ( a, ndim, n )
IMPLICIT NONE 

INTEGER, INTENT(IN) :: ndim               ! size of array
REAL, INTENT(OUT), DIMENSION(ndim) :: a   ! Dummy argument
INTEGER, INTENT(IN) :: n                  ! Loop index
INTEGER :: i 

DO i = 1,n
     a(i) = 1
END DO 

END SUBROUTINE sub1


