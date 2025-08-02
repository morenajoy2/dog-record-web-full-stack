import { Component } from '@angular/core';
import { ActivatedRoute, Params } from '@angular/router';
import { Dog } from 'src/app/model/dog';
import { DogService } from 'src/app/service/dog.service';

@Component({
  selector: 'app-contact',
  templateUrl: './contact.component.html',
  styleUrls: ['./contact.component.css']
})
export class ContactComponent {
    // to display the dog record
    dog: Dog = new Dog()
    dogs: Dog[] = []


    constructor(
      private dogService: DogService,
      private route: ActivatedRoute){  }
  
    ngOnInit(): void {
      this.route.params.subscribe((params: Params) => {
          const id = params['id'];
          this.dogService.getDog(id).subscribe(data => {
            this.dog = data
          });
      }) 

      this.dogService.getDogData().subscribe(data => {
        this.dogs = data;
      })
    }
}
