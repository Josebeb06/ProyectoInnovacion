import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router, RouterModule } from '@angular/router';

@Component({
  selector: 'app-navbar',
  standalone: true,
  imports: [CommonModule, RouterModule],
  templateUrl: './navbar.html',
  styleUrls: ['./navbar.scss']
})
export class NavbarComponent {
  usuario: any;

  constructor(private router: Router) {
    const storedUser = localStorage.getItem('usuario');
    if (storedUser) this.usuario = JSON.parse(storedUser);
  }

  logout() {
    localStorage.removeItem('usuario');
    this.router.navigate(['/login']);
  }

  irPerfil() {
    this.router.navigate(['/perfil']);
  }

  irFeed() {
    this.router.navigate(['/feed']);
  }

  irBuscar() {
    this.router.navigate(['/buscar']);
  }
}
