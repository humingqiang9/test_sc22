! Fortran function to calculate the square root
real function calculate_sqrt(x)
    implicit none
    real, intent(in) :: x
    
    ! Check if the input is non-negative
    if (x < 0.0) then
        print *, 'Error: Cannot calculate square root of negative number'
        calculate_sqrt = -1.0  ! Return error value
        return
    end if
    
    ! Calculate square root using built-in sqrt function
    calculate_sqrt = sqrt(x)
end function calculate_sqrt

! Example program to test the function
program test_sqrt
    implicit none
    real :: result
    real :: test_value
    real, external :: calculate_sqrt  ! Declare the external function
    
    ! Test with a positive value
    test_value = 16.0
    result = calculate_sqrt(test_value)
    print *, 'Square root of ', test_value, ' is ', result
    
    ! Test with zero
    test_value = 0.0
    result = calculate_sqrt(test_value)
    print *, 'Square root of ', test_value, ' is ', result
    
    ! Test with negative value (should show error)
    test_value = -4.0
    result = calculate_sqrt(test_value)
    print *, 'Result for negative input: ', result
end program test_sqrt