! Example 13-12
!  Test driver program for the vector module ( Example 13_5)
!  with bound procedures. 

PROGRAM test_generic_procedures
!   Purpose:
!       Test generic bound procedures

USE generic_procedure_module
IMPLICIT NONE 

! Enter first vector 
TYPE(vector) :: v1      ! First vector 
TYPE(vector) :: v2      ! Second vector
REAL :: s               ! Scalar 

WRITE (*,*) "Enter the first vector (x,y):"
READ (*,*) v1%x, v1%y

! Get second vector 
WRITE (*,*) "Enter the second vector (x,y):"
READ (*,*) v2%x, v2%y

! Get a scalar 
WRITE (*,*) 'Enter a scalar:'
READ (*,*) s

! Add the vectors 
WRITE (*, 1000) v1%add(v2)
1000 FORMAT('The sum of the vectors is (',F8.2,'.',F8.2,')')

! Subtract the points 
WRITE (*,1010) v1%add(s)
1010 FORMAT('The sum of the vector and the scalar is (',F8.2,'.',F8.2,')')

END PROGRAM test_generic_procedures 







