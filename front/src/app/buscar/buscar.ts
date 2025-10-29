import { Component, OnDestroy } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router, RouterModule } from '@angular/router';
import { HttpClientModule } from '@angular/common/http';
import { UsuariosService, Usuario } from '../services/usuarios.service';
import { Subject, Subscription } from 'rxjs';
import { debounceTime, distinctUntilChanged, switchMap } from 'rxjs/operators';

@Component({
  selector: 'app-buscar',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterModule, HttpClientModule],
  templateUrl: './buscar.html',
  styleUrls: ['./buscar.scss']
})
export class BuscarComponent implements OnDestroy {
  query = '';
  results: Usuario[] = [];
  loading = false;
  private search$ = new Subject<string>();
  private sub!: Subscription;

  constructor(private usuariosService: UsuariosService, private router: Router) {
    // debounce para no golpear el backend en cada tecla
    this.sub = this.search$.pipe(
      debounceTime(300),
      distinctUntilChanged(),
      switchMap(q => {
        this.loading = true;
        return this.usuariosService.searchUsers(q);
      })
    ).subscribe({
      next: res => {
        this.results = res || [];
        this.loading = false;
      },
      error: () => {
        this.results = [];
        this.loading = false;
      }
    });
  }

  onInput(q: string) {
    this.query = q;
    this.search$.next(q);
  }

  clear() {
    this.query = '';
    this.results = [];
  }

  // Al hacer click en un usuario
  verPerfil(usuario: Usuario) {
    if (usuario.role === 'creador') {
      // vamos a lista de cursos filtrada por creatorId (query param)
      this.router.navigate(['/cursos'], { queryParams: { creatorId: usuario.id } });
    } else {
      // si quieres un detalle de usuario, podrías crear /perfil/:id
      this.router.navigate(['/perfil'], { queryParams: { userId: usuario.id } });
    }
  }

  ngOnDestroy() {
    this.sub?.unsubscribe();
  }

  verCursos(id: number) {
    this.router.navigate(['/cursos/creador', id]);
  }
}
