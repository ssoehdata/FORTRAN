
! Interface Subroutine example: 


INTERFACE
    SUBROUTINE sort (array, n)
    IMPLICIT NONE 
    REAL,DIMENSION(:), INTENT(INOUT) :: array
    INTEGER, INTENT(IN) :: n
    END SUBROUTINE sort
END INTERFACE 

! ****************************************
! Interface Blocks:
! ****************************************

! Notes on usage: 

! 1)   Prefer usage of procedures in modules and access them
!      by USE association (i.e. avoid Interface Blocks).

! 2) Interface Blocks must not specify the interface of a procedure 
!    already in a module available by USE association.

! 3) Common usage for interface blocks is to provide explicit interfaces
!    to separately compiled procedures written in earlier versions of 
!    Fortran or in other languages (e.g. C / C++).This usage allows for
!    modern Fortran programs an explicit interface with full argument
!    checking, while allowing older or non-Fortran programst to 
!    continue to use the procedures unchanged.

! 4) Provide an easy way to make the interfaces for large library
!    of old subroutines or functions available to all calling 
!    program units is to place them in a module, and then to USE
!    that module in each calling program unit. For example, the 
!    interface to subroutine sort could be placed in a module
!    in this manner: 

    MODULE interface_definitions
        INTERFACE 
            SUBROUTINE sort (array, n)
                IMPLICIT NONE
                REAL, DIMENSION(:), INTENT(INOUT) :: array
                INTEGER, INTENT(IN) :: n
                END SUBROUTINE sort

                ...
                    (insert other procedure  interfaces here)
                ...
         END INTERFACE
    END MODULE interface_definitions



   ! 5)  Each interface is a separate scoping unit, so the same 
   !     variable name may appear in an interface and in a program 
   !     including that interface without causing a conflict. 
   !
   ! 6)  Names used for dummy arguments in an interface block do not
   !     have to be the same as the names used  for the dummmy arguments
   !     in the corresponding procedures. 
   !     The dummy arguments in the interface block MUST match the names
   !     in the corresponding  procedures in type, intent, array, size, etc.
   ! 
   ! 7)  An interface block is an independent scoping unit, so any 
   !     dummy variables used in the interface block MUST BE DECLARED
   !     SEPARATELY WITHIN THE BLOCK, even if they were declared in 
   !     the surrounding scoping unit.


   ! Notes on interfaces:



  PROGRAM test_interface

    REAL,DIMENSION(10)  :: x, y         ! x and y declared in main
    INTEGER  :: n                       ! n declared in main

    ...

    INTERFACE
        SUBROUTINE proc (x,y,n)
        IMPLICIT NONE
        REAL, DIMENSION(:), INTENT(INOUT) :: x ! Declared in interface block
        REAL, DIMENSION(:), INTENT(INOUT) :: y ! Declared in interface block
        INTEGER, INTENT(IN) :: n
        END SUBROUTINE proc
    END INTERFACE


! Note Fortran 2003 and on includes an IMPORT statement that can modify
! this behaviour. If an IMPORT statement appears in an interface definition
! then the variables specified in the IMPORT statement will be imported from
! the host scoping unit. 
! If the IMPORT statement appears without a list of variables, then all of 
! the variables in the host scoping unit will be imported. 
! Examples:

    IMPORT :: a, b      ! Import variables a and b only 
    IMPORT              ! import all variables in host scoping unit 
