import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { Dog } from 'src/app/model/dog';
import { DogService } from 'src/app/service/dog.service';
@Component({
  selector: 'app-add-dog',
  templateUrl: './add-dog.component.html',
  styleUrls: ['./add-dog.component.css']
})
export class AddDogComponent {
  newDog: Dog = new Dog();

  constructor(
    private dogService: DogService,
    private route: Router
  ) {}

  saveDog() {
    this.dogService.addDog(this.newDog).subscribe(
      data => {
        console.log(data);
        this.route.navigate(['/admin/dogs']);
      }
    )
  }

  onSubmit() {
    console.log(this.newDog);
    this.saveDog();
  }

}