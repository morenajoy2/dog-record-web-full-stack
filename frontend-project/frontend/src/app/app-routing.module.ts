import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { DogDataComponent } from './controller/admin/dog-data/dog-data.component';
import { WelcomeComponent } from './controller/user/welcome/welcome.component';
import { LogInComponent } from './controller/user/log-in/log-in.component';
// import { UserDataComponent } from './controller/admin/user-data/user-data.component';
import { AddDogComponent } from './controller/admin/add-dog/add-dog.component';
import { EditDogComponent } from './controller/admin/edit-dog/edit-dog.component';
import { HomeComponent } from './controller/user/home/home.component';
import { ContactComponent } from './controller/user/contact/contact.component';

const routes: Routes = [
  { path: '', redirectTo: '/user/welcome', pathMatch: 'full'},

  // For admin pages
  { path: 'admin/dogs', component: DogDataComponent }, // Dog data page
  { path: 'admin/dogs/add-dog', component: AddDogComponent }, // Add Dog Form page
  { path: 'admin/dogs/edit-dog/:id', component: EditDogComponent }, // Edit dog form page  

  // For user pages
  { path: 'user/welcome', component: WelcomeComponent }, // Welcome page
  { path: 'user/welcome/log-in', component: LogInComponent }, // Log In page
  { path: 'user/welcome/log-in/home', component: HomeComponent }, // Home page
  { path: 'user/welcome/log-in/home/contact/:id', component: ContactComponent }, // Contact page
];

@NgModule({
  imports: [RouterModule.forRoot(routes)],
  exports: [RouterModule]
})
export class AppRoutingModule { }