! Example from page 188 on Scientific Notation format 
! descriptor 'ES'

program sciNotate
    implicit none 
! Scientfic Notation / Format descriptors:
! ES (scientific format descriptor) follows the following
! formula:
!       rESw.d
!
!   and the ES field must satisfy the expression:
!
!       w >= d + 7
! Where:
!   w == Field width (number of characters to use for the input/output
!   r == Repeat count (number of times to use a descriptor or group of descriptors
!   d == Number of digits to right of decimal place for real input/output
!
!   If a real is too large to fit into the defined field, it will be filled
!   with asterisks '********'
    
    REAL :: a = 1.23456E6, b = 0.001, c = -77.7E10,d = -88.7E10,e = -77.7E10
    WRITE(*,*)
    WRITE(*,*) '====================================================================='
    WRITE(*,*)
    WRITE (*,200) a, b, c, d, e
    200 FORMAT(2ES14.5, ES12.6, 2ES14.5)
! The 1st format is repeated twice, the 3rd has insufficient width for all the
! the values and will print '*****' to the screen. The 4th descriptor is then
! repeated 2x and is wide enough to cover the values.
    WRITE(*,*)
    WRITE(*,*) '====================================================================='
    WRITE(*,*)

end program sciNotate
