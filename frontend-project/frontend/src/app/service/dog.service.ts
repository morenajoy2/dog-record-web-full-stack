 
import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs'
import { Dog } from 'src/app/model/dog';

@Injectable({
  providedIn: 'root'
})
export class DogService {
  adminUrl: string

  constructor( private http: HttpClient ) {
    this.adminUrl = 'http://localhost:18081/api'+ '/admin';
  }
  
    public getDogData(): Observable<Dog[]> {
      return this.http.get<Dog[]>(this.adminUrl + '/dogs');
    }
    
    public getDog(id: number): Observable<Dog> {
      return this.http.get<Dog>(this.adminUrl + '/dogs/search-dog/' + id.toString());
    }
    
    public addDog(newDog: Dog): Observable<Dog> {
      return this.http.post<Dog>(this.adminUrl + '/dogs/add-dog', newDog);
    }
    
    public editDog(id: number, editedDog: Dog): Observable<Dog> {
      return this.http.put<Dog>(this.adminUrl + '/dogs/edit-dog/' + id.toString(), editedDog);
    }
    
    public deleteDog(id: number): Observable<Dog> {
      return this.http.delete<Dog>(this.adminUrl + '/dogs/'+ id.toString());
    }
}





