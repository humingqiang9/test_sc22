import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpErrorResponse } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

export interface ApiResponse<T = any> {
  data?: T;
  message?: string;
  status?: number;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = 'https://api.example.com'; // Replace with your API base URL

  constructor(private http: HttpClient) { }

  /**
   * Generic GET request
   * @param endpoint The API endpoint to call
   * @param options Optional HTTP options
   * @returns Observable of ApiResponse
   */
  getData<T>(endpoint: string, options?: any): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    return this.http.get<T>(url, options).pipe(
      retry(1), // Retry once if request fails
      catchError(this.handleError)
    );
  }

  /**
   * Generic POST request
   * @param endpoint The API endpoint to call
   * @param body The request body
   * @param options Optional HTTP options
   * @returns Observable of ApiResponse
   */
  postData<T>(endpoint: string, body: any, options?: any): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    return this.http.post<T>(url, body, options).pipe(
      catchError(this.handleError)
    );
  }

  /**
   * Generic PUT request
   * @param endpoint The API endpoint to call
   * @param body The request body
   * @param options Optional HTTP options
   * @returns Observable of ApiResponse
   */
  putData<T>(endpoint: string, body: any, options?: any): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    return this.http.put<T>(url, body, options).pipe(
      catchError(this.handleError)
    );
  }

  /**
   * Generic DELETE request
   * @param endpoint The API endpoint to call
   * @param options Optional HTTP options
   * @returns Observable of ApiResponse
   */
  deleteData<T>(endpoint: string, options?: any): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    return this.http.delete<T>(url, options).pipe(
      catchError(this.handleError)
    );
  }

  /**
   * Handle HTTP errors
   * @param error The HttpErrorResponse
   * @returns Observable with error message
   */
  private handleError(error: HttpErrorResponse): Observable<never> {
    let errorMessage = 'An unknown error occurred';

    if (error.error instanceof ErrorEvent) {
      // Client-side error
      errorMessage = `Error: ${error.error.message}`;
    } else {
      // Server-side error
      errorMessage = `Error Code: ${error.status}\nMessage: ${error.message}`;
    }

    console.error(errorMessage);
    return throwError(() => new Error(errorMessage));
  }
}
