import { Component } from '@angular/core';
import { Dog } from 'src/app/model/dog';
import { DogService } from 'src/app/service/dog.service';

@Component({
  selector: 'app-home',
  templateUrl: './home.component.html',
  styleUrls: ['./home.component.css']
})
export class HomeComponent {
    // to display the dog record
    dogs: Dog[] = []

    constructor(
      private dogService: DogService,
      ){  }
  
    ngOnInit(): void {
      this.dogService.getDogData().subscribe ((data: Dog[]) =>
        {this.dogs = data});    
    }
}
