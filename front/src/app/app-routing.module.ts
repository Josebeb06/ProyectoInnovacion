// src/app/app-routing.module.ts
import { provideRouter, Routes } from '@angular/router';
import { LoginComponent } from './auth/login/login';
import { RegisterComponent } from './auth/register/register';
import { ListaCursosComponent } from './cursos/lista/lista';
import { DetalleComponent } from './cursos/detalle/detalle';
import { FeedComponent } from './feed/feed';
import { BuscarComponent } from './buscar/buscar';

export const appRoutes: Routes = [
  { path: 'login', component: LoginComponent },
  { path: 'register', component: RegisterComponent },
  { path: 'feed', component: FeedComponent },
  { path: 'buscar', component: BuscarComponent},
  { path: 'cursos/creador/:id', component: ListaCursosComponent },
  { path: 'cursos/:id', component: DetalleComponent },
  { path: '', redirectTo: 'login', pathMatch: 'full' },
  { path: '**', redirectTo: 'login' } 
];

// Esto se importa directamente en main.ts
export const AppRouting = provideRouter(appRoutes);
