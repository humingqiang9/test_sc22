import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiResponse<T = any> {
  data?: T;
  message?: string;
  status?: number;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = ''; // You can set your base URL here

  constructor(private http: HttpClient) { }

  /**
   * GET request
   */
  get<T>(url: string, options?: { headers?: HttpHeaders; params?: HttpParams }): Observable<ApiResponse<T>> {
    return this.http.get<ApiResponse<T>>(this.baseUrl + url, options);
  }

  /**
   * POST request
   */
  post<T>(url: string, body: any, options?: { headers?: HttpHeaders; params?: HttpParams }): Observable<ApiResponse<T>> {
    return this.http.post<ApiResponse<T>>(this.baseUrl + url, body, options);
  }

  /**
   * PUT request
   */
  put<T>(url: string, body: any, options?: { headers?: HttpHeaders; params?: HttpParams }): Observable<ApiResponse<T>> {
    return this.http.put<ApiResponse<T>>(this.baseUrl + url, body, options);
  }

  /**
   * DELETE request
   */
  delete<T>(url: string, options?: { headers?: HttpHeaders; params?: HttpParams }): Observable<ApiResponse<T>> {
    return this.http.delete<ApiResponse<T>>(this.baseUrl + url, options);
  }

  /**
   * Set base URL for all requests
   */
  setBaseUrl(url: string): void {
    this.baseUrl = url;
  }
}