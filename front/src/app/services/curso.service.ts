import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class CursoService {
  private apiUrl = 'http://localhost:8080/cursos';

  constructor(private http: HttpClient) {}

  getAllCursos(): Observable<any[]> {
    return this.http.get<any[]>(this.apiUrl);
  }

  getCursosPorCreador(id: number) {
    return this.http.get<any[]>(`${this.apiUrl}/creador/${id}`);
  }
}
