import { CommonModule } from '@angular/common';
import { Component, OnInit } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { ActivatedRoute } from '@angular/router';

@Component({
  selector: 'app-detalle',
  templateUrl: './detalle.html',
  styleUrls: ['./detalle.scss'],
  imports: [FormsModule, CommonModule], 

})
export class DetalleComponent implements OnInit {
  cursoId!: number;
  curso: any = null;

  constructor(private route: ActivatedRoute) {}

  ngOnInit(): void {
    this.cursoId = Number(this.route.snapshot.paramMap.get('id'));
    this.cargarCurso();
  }

  cargarCurso() {
    // simulación de lectura desde JSON local
    const cursos = [
      { id: 1, titulo: 'Terapia física básica', descripcion: 'Contenido gratuito sobre fisioterapia', premium: false },
      { id: 2, titulo: 'Nutrición deportiva', descripcion: 'Curso premium con asesoría personalizada', premium: true },
    ];

    this.curso = cursos.find(c => c.id === this.cursoId);
  }
}
