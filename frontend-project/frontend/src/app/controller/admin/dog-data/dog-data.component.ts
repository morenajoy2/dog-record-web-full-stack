import { Component, OnInit } from '@angular/core';
import { Router } from '@angular/router';
import { Dog } from 'src/app/model/dog';
import { DogService } from 'src/app/service/dog.service';

@Component({
  selector: 'app-dog-data',
  templateUrl: './dog-data.component.html',
  styleUrls: ['./dog-data.component.css']
})
export class DogDataComponent implements OnInit {
  dogData: Dog[] = [];

  constructor(
    private dogService: DogService,
    private route: Router
  ) {}

    ngOnInit(): void {
      this.getDogData();
    }

    private getDogData() {
      this.dogService.getDogData().subscribe(
        dogList => { 
          this.dogData = dogList;
      })
    }

    editDog(id: number) {
      this.route.navigate(['admin/dogs/edit-dog/' + id.toString()]);
    }

    deleteDog(id: number) {
      this.dogService.deleteDog(id).subscribe(
        data => {
          console.log(data);
          this.getDogData();
        }
      )
    }

}

