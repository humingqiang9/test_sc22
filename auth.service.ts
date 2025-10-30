import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id?: number;
  username: string;
  email: string;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  constructor() {
    // Verificar si hay un usuario en localStorage al iniciar
    this.checkStoredUser();
  }

  private checkStoredUser(): void {
    const storedUser = localStorage.getItem('currentUser');
    if (storedUser) {
      this.currentUserSubject.next(JSON.parse(storedUser));
    }
  }

  login(username: string, password: string): Observable<boolean> {
    // Simulación de autenticación - en una aplicación real, esto sería una llamada HTTP
    return new Observable(observer => {
      // Simulamos una API de autenticación
      setTimeout(() => {
        if (username && password) {
          const user: User = {
            id: 1,
            username: username,
            email: `${username}@example.com`
          };
          
          // Almacenar usuario en localStorage
          localStorage.setItem('currentUser', JSON.stringify(user));
          this.currentUserSubject.next(user);
          observer.next(true);
        } else {
          observer.next(false);
        }
        observer.complete();
      }, 500);
    });
  }

  logout(): void {
    // Eliminar usuario de localStorage
    localStorage.removeItem('currentUser');
    this.currentUserSubject.next(null);
  }

  register(username: string, email: string, password: string): Observable<boolean> {
    // Simulación de registro - en una aplicación real, esto sería una llamada HTTP
    return new Observable(observer => {
      setTimeout(() => {
        // Simulamos que el registro es exitoso
        const user: User = {
          id: Date.now(), // ID temporal
          username: username,
          email: email
        };
        
        // Almacenar usuario en localStorage
        localStorage.setItem('currentUser', JSON.stringify(user));
        this.currentUserSubject.next(user);
        observer.next(true);
        observer.complete();
      }, 500);
    });
  }

  isAuthenticated(): boolean {
    return this.currentUserSubject.value !== null;
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  // Método para verificar si hay un token o sesión activa
  hasActiveSession(): boolean {
    const user = localStorage.getItem('currentUser');
    return user !== null && user !== 'null';
  }
}