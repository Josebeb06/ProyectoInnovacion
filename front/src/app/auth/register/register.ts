import { Component } from '@angular/core';
import { Router, RouterModule } from '@angular/router';
import { AuthService } from '../../services/auth.service';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-register',
  templateUrl: './register.html',
  styleUrls: ['./register.scss'],
  imports: [CommonModule, FormsModule, RouterModule],
  standalone: true
})

export class RegisterComponent {
  usuario: any = {
    username: '',
    email: '',
    password: '',
    role: 'usuario',
    fotoUrl: ''
  };
  errorMsg: string = '';

  constructor(private authService: AuthService, private router: Router) {}

  register() {
    this.authService.register(this.usuario).subscribe({
      next: (usuario) => {
        localStorage.setItem('usuario', JSON.stringify(usuario));
        this.router.navigate(['/login']);
      },
      error: (err) => {
        this.errorMsg = err.error || 'Error al registrarse';
      }
    });
  }
}

