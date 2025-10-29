import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class FeedService {
  private baseUrl = 'http://localhost:8080/feed';

  constructor(private http: HttpClient) {}

  getFeed(): Observable<any[]> {
    return this.http.get<any[]>(this.baseUrl);
  }

  addComment(feedId: number, texto: string, usuarioId: number) {
    return this.http.post<any>(`${this.baseUrl}/${feedId}/comment?usuarioId=${usuarioId}`, { texto });
  }
}
