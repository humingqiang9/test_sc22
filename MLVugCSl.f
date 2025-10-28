C     Fortran subroutine to calculate dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(N, A, B, RESULT)
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
      
      RESULT = 0.0
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
      
      RETURN
      END
      
C     Example program to demonstrate the subroutine
      PROGRAM TEST_DOT_PRODUCT
      INTEGER N
      PARAMETER (N = 5)
      REAL A(N), B(N), RESULT
      INTEGER I
      
      C Initialize test vectors
      DO I = 1, N
        A(I) = REAL(I)
        B(I) = REAL(I * 2)
      END DO
      
      C Calculate dot product
      CALL DOT_PRODUCT_VEC(N, A, B, RESULT)
      
      C Print result
      PRINT *, 'Dot product result: ', RESULT
      
      STOP
      END