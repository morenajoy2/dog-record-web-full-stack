import { Component, OnInit } from '@angular/core';
import { ActivatedRoute, Params, Route, Router } from '@angular/router';
import { Dog } from 'src/app/model/dog';
import { DogService } from 'src/app/service/dog.service';

@Component({
  selector: 'app-edit-dog',
  templateUrl: './edit-dog.component.html',
  styleUrls: ['./edit-dog.component.css']
})
export class EditDogComponent implements OnInit{

  dog: Dog = new Dog();
  id: number = 0;


  constructor(
    private dogService: DogService,
    private route: Router,
    private aroute: ActivatedRoute
  ) {}

  ngOnInit(): void {
    this.id = this.aroute.snapshot.params['id'];

    this.dogService.getDog(this.id).subscribe(
      data => {
        this.dog = data;
      }, error => {console.log(error);
      });
  }

  saveDog() {
    this.dogService.addDog(this.dog).subscribe(
      data => {
        console.log(data);
        this.route.navigate(['/admin/dogs']);
      }
    )
  }

  onSubmit() {
    this.saveDog();
  }
  
}
