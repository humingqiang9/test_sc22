! Função Fortran para calcular a raiz quadrada
function my_sqrt(x) result(res)
    implicit none
    real, intent(in) :: x
    real :: res
    
    ! Calcula a raiz quadrada usando o método de Newton
    if (x < 0.0) then
        res = -1.0  ! Retorna -1 para valores negativos
        return
    end if
    
    if (x == 0.0) then
        res = 0.0
        return
    end if
    
    res = x  ! Chute inicial
    do while (abs(res*res - x) > 1.0e-7)
        res = 0.5 * (res + x/res)
    end do
end function my_sqrt

! Programa de exemplo para testar a função
program test_sqrt
    implicit none
    real :: input_val, result_val
    
    interface
        function my_sqrt(x) result(res)
            real, intent(in) :: x
            real :: res
        end function my_sqrt
    end interface
    
    ! Testa com alguns valores
    input_val = 16.0
    result_val = my_sqrt(input_val)
    print *, 'Raiz quadrada de ', input_val, ' = ', result_val
    
    input_val = 25.0
    result_val = my_sqrt(input_val)
    print *, 'Raiz quadrada de ', input_val, ' = ', result_val
    
    input_val = 2.0
    result_val = my_sqrt(input_val)
    print *, 'Raiz quadrada de ', input_val, ' = ', result_val
end program test_sqrt