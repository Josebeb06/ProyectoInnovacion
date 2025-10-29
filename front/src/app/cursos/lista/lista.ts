import { Component, OnInit } from '@angular/core';
import { ActivatedRoute } from '@angular/router';
import { CursoService } from '../../services/curso.service';
import { UsuariosService } from '../../services/usuarios.service';
import { RouterModule } from '@angular/router';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-lista-cursos',
  templateUrl: './lista.html',
  styleUrls: ['./lista.scss'],
  imports: [CommonModule, RouterModule],
})
export class ListaCursosComponent implements OnInit {
  cursos: any[] = [];
  creador: any;
  usuarioActual: any;

  constructor(
    private route: ActivatedRoute,
    private cursoService: CursoService,
    private usuarioService: UsuariosService
  ) {}

  ngOnInit(): void {
    // Obtener usuario logueado
    const usuarioLog = localStorage.getItem('usuario');
    if (usuarioLog) {
      this.usuarioActual = JSON.parse(usuarioLog);
    }

    // Cargar cursos del creador
    this.route.paramMap.subscribe(params => {
      const id = Number(params.get('id'));
      if (id) {
        this.usuarioService.getUsuarioById(id).subscribe(u => (this.creador = u));
        this.cursoService.getCursosPorCreador(id).subscribe(c => {
          console.log('Cursos recibidos:', c);
          this.cursos = c;
        });
      }
    });
  }

  puedeVerCurso(curso: any): boolean {
    // Si el curso no es premium o el usuario actual sí es premium, puede verlo
    return !curso.esPremium || (this.usuarioActual && this.usuarioActual.premium);
  }
}
