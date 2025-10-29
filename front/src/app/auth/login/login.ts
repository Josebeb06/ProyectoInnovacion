import { Component } from '@angular/core';
import { Router, RouterModule } from '@angular/router';
import { AuthService } from '../../services/auth.service';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-login',
  templateUrl: './login.html',
  styleUrls: ['./login.scss'],
  imports: [CommonModule, FormsModule, RouterModule],
  standalone: true
})
export class LoginComponent {
  email: string = '';
  password: string = '';
  errorMsg: string = '';

  constructor(private authService: AuthService, private router: Router) {}

  login() {
    this.authService.login(this.email, this.password).subscribe({
      next: (usuario) => {
        // Guardar usuario en localStorage/sessionStorage
        localStorage.setItem('usuario', JSON.stringify(usuario));
        // Redirigir al feed
        this.router.navigate(['/feed']);
      },
      error: (err) => {
        this.errorMsg = err.error || 'Error al iniciar sesión';
      }
    });
  }
}
