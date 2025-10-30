program random_file_writer
    implicit none
    character(len=100) :: input_filename, output_filename
    character(len=1000) :: line
    integer :: input_unit, output_unit, iostat, seed_size
    integer, allocatable :: seed(:)
    
    ! Solicitar el nombre del archivo de entrada
    write(*,*) 'Ingrese el nombre del archivo de entrada:'
    read(*,*) input_filename
    
    ! Abrir archivo de entrada
    open(newunit=input_unit, file=trim(input_filename), status='old', iostat=iostat)
    if (iostat /= 0) then
        write(*,*) 'Error: No se pudo abrir el archivo de entrada.'
        stop
    end if
    
    ! Generar nombre aleatorio para el archivo de salida
    call random_seed(size=seed_size)
    allocate(seed(seed_size))
    call system_clock(seed(1))
    call random_seed(put=seed)
    
    call generate_random_filename(output_filename)
    
    ! Abrir archivo de salida
    open(newunit=output_unit, file=trim(output_filename), iostat=iostat)
    if (iostat /= 0) then
        write(*,*) 'Error: No se pudo crear el archivo de salida.'
        close(input_unit)
        stop
    end if
    
    ! Copiar datos del archivo de entrada al de salida
    do
        read(input_unit, '(A)', iostat=iostat) line
        if (iostat /= 0) exit
        write(output_unit, '(A)') trim(line)
    end do
    
    ! Cerrar archivos
    close(input_unit)
    close(output_unit)
    
    write(*,*) 'Datos copiados al archivo:', trim(output_filename)

contains

    subroutine generate_random_filename(filename)
        character(len=*), intent(out) :: filename
        integer :: i, rand_int
        character(len=1) :: rand_char
        
        filename = 'random_output_'
        
        do i = 1, 10  ! Añadir 10 caracteres aleatorios
            call random_number()
            rand_int = int(rand_int * 36.0)  ! 26 letras + 10 dígitos
            if (rand_int < 10) then
                rand_char = char(ichar('0') + rand_int)
            else
                rand_char = char(ichar('a') + rand_int - 10)
            end if
            filename = trim(filename) // rand_char
        end do
        
        filename = trim(filename) // '.txt'
    end subroutine generate_random_filename

end program random_file_writer