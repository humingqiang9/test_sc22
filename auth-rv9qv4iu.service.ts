import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id: number;
  username: string;
  email: string;
  // otros campos según sea necesario
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  constructor() {
    // Verificar si hay un usuario en localStorage al inicializar el servicio
    const storedUser = localStorage.getItem('currentUser');
    if (storedUser) {
      this.currentUserSubject.next(JSON.parse(storedUser));
    }
  }

  login(username: string, password: string): Observable<any> {
    // Simulación de una llamada de autenticación
    return new Observable(observer => {
      // Aquí normalmente harías una llamada HTTP a tu API
      setTimeout(() => {
        if (username === 'admin' && password === 'password') {
          const mockUser: User = {
            id: 1,
            username: 'admin',
            email: 'admin@example.com'
          };
          
          // Almacenar el usuario en localStorage
          localStorage.setItem('currentUser', JSON.stringify(mockUser));
          this.currentUserSubject.next(mockUser);
          
          observer.next({ success: true, user: mockUser });
          observer.complete();
        } else {
          observer.error({ message: 'Credenciales inválidas' });
        }
      }, 1000);
    });
  }

  logout(): void {
    // Eliminar el usuario del localStorage
    localStorage.removeItem('currentUser');
    this.currentUserSubject.next(null);
  }

  isLoggedIn(): boolean {
    return this.currentUserSubject.value !== null;
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  register(userData: any): Observable<any> {
    // Simulación de registro de usuario
    return new Observable(observer => {
      // Aquí normalmente harías una llamada HTTP a tu API
      setTimeout(() => {
        observer.next({ success: true, message: 'Usuario registrado exitosamente' });
        observer.complete();
      }, 1000);
    });
  }

  changePassword(oldPassword: string, newPassword: string): Observable<any> {
    // Simulación de cambio de contraseña
    return new Observable(observer => {
      setTimeout(() => {
        observer.next({ success: true, message: 'Contraseña cambiada exitosamente' });
        observer.complete();
      }, 1000);
    });
  }
}