import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataResponse {
  id: number;
  name: string;
  value: string;
  timestamp: string;
}

@Injectable({
  providedIn: 'root'
})
export class HttpDataService {

  private readonly apiUrl = 'https://jsonplaceholder.typicode.com/posts';

  constructor(private http: HttpClient) {}

  /**
   * Получение данных через HTTP GET запрос
   */
  getData(): Observable<DataResponse[]> {
    return this.http.get<DataResponse[]>(this.apiUrl);
  }

  /**
   * Получение данных по ID
   * @param id - ID записи
   */
  getDataById(id: number): Observable<DataResponse> {
    return this.http.get<DataResponse>(`${this.apiUrl}/${id}`);
  }

  /**
   * Создание новой записи через POST запрос
   * @param data - Данные для создания
   */
  createData(data: Partial<DataResponse>): Observable<DataResponse> {
    return this.http.post<DataResponse>(this.apiUrl, data);
  }

  /**
   * Обновление записи через PUT запрос
   * @param id - ID записи
   * @param data - Данные для обновления
   */
  updateData(id: number, data: Partial<DataResponse>): Observable<DataResponse> {
    return this.http.put<DataResponse>(`${this.apiUrl}/${id}`, data);
  }

  /**
   * Удаление записи через DELETE запрос
   * @param id - ID записи
   */
  deleteData(id: number): Observable<void> {
    return this.http.delete<void>(`${this.apiUrl}/${id}`);
  }
}
