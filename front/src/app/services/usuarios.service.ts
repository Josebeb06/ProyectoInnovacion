// src/app/services/usuarios.service.ts
import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable, of } from 'rxjs';
import { catchError, map } from 'rxjs/operators';

export interface Usuario {
  id: number;
  username: string;
  email?: string;
  role?: string;
  premium?: boolean;
  fotoUrl?: string;
}

@Injectable({
  providedIn: 'root'
})
export class UsuariosService {
  private baseUrl = 'http://localhost:8080/usuarios';

  constructor(private http: HttpClient) {}

  /**
   * Intenta buscar en el backend con un endpoint tipo:
   * GET /usuarios/search?q=...
   * Si falla (no existe), hace GET /usuarios y filtra en el cliente.
   */
  searchUsers(q: string): Observable<Usuario[]> {
    if (!q || q.trim().length === 0) {
      // si q vacío, devolvemos lista vacía (o podríamos devolver todos)
      return of([]);
    }

    const qs = encodeURIComponent(q.trim());

    // 1) Intentamos endpoint /usuarios/search?q=
    return this.http.get<Usuario[]>(`${this.baseUrl}/search?q=${qs}`).pipe(
      catchError(() => {
        // 2) Fallback: obtener todos y filtrar localmente
        return this.http.get<Usuario[]>(this.baseUrl).pipe(
          map(list => list.filter(u =>
            (u.username || '').toLowerCase().includes(qs.toLowerCase()) ||
            (u.email || '').toLowerCase().includes(qs.toLowerCase())
          )),
          catchError(() => of([]))
        );
      })
    );
  }

    getUsuarios(): Observable<any[]> {
      return this.http.get<any[]>(this.baseUrl);
    }

    getUsuarioById(id: number): Observable<any> {
      return this.http.get<any>(`${this.baseUrl}/${id}`);
    }
    
    buscarUsuarios(query: string): Observable<any[]> {
      return this.http.get<any[]>(`${this.baseUrl}/buscar?query=${query}`);
    }

}
