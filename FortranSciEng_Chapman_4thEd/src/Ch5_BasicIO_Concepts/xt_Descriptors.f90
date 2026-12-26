! Example from p.190 on the X and T descriptors

program XT
    implicit none 

    CHARACTER(len=10) :: first_name = 'Jeremiah    '
    CHARACTER :: initial = 'J'
    CHARACTER(len=16) :: last_name =  'Johnson  '
    CHARACTER(len=9)  :: class = 'COSC 1972'
    INTEGER :: grade = 100
    WRITE(*,*)
    WRITE(*,100) first_name,initial,last_name, grade, class
    100 FORMAT(A10,1X, A1, 1X, A10,4X,I3,T51,A9)
    WRITE(*,*)
end program XT
