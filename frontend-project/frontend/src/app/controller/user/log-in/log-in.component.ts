import { Component } from '@angular/core';
import { ActivatedRoute, Params, Router } from '@angular/router';

@Component({
  selector: 'app-log-in',
  templateUrl: './log-in.component.html',
  styleUrls: ['./log-in.component.css']
})

export class LogInComponent {
  username: string = '';
  password: string = '';
  errorMessage: string = ''; // New property to store error message

  adminCredentials = { username: 'admin', password: 'adminpassword' };
  userCredentials = { username: 'user', password: 'userpassword' };

  constructor(
    private route: ActivatedRoute,
    private router: Router
  ) {}

  Pass() {
    this.errorMessage = '';

    if (this.username === this.adminCredentials.username && this.password === this.adminCredentials.password) {
      this.router.navigate(['/admin/dogs']); 
    } else if (this.username === this.userCredentials.username && this.password === this.userCredentials.password) {
      this.router.navigate(['/user/welcome/log-in/home']);
    }
  }
}