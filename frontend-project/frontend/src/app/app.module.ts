import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';

import { AppRoutingModule } from './app-routing.module';
import { AppComponent } from './app.component';
import { FormsModule } from '@angular/forms';
import { HttpClientModule} from '@angular/common/http';
import { DogDataComponent } from './controller/admin/dog-data/dog-data.component';
import { AddDogComponent } from './controller/admin/add-dog/add-dog.component';
import { WelcomeComponent } from './controller/user/welcome/welcome.component';
import { LogInComponent } from './controller/user/log-in/log-in.component';
import { EditDogComponent } from './controller/admin/edit-dog/edit-dog.component';
import { HomeComponent } from './controller/user/home/home.component';
import { ContactComponent } from './controller/user/contact/contact.component';


@NgModule({
  declarations: [
    AppComponent,
    DogDataComponent,
    AddDogComponent,
    WelcomeComponent,
    LogInComponent,
    EditDogComponent,
    HomeComponent,
    ContactComponent
  ],
  imports: [
    BrowserModule,
    AppRoutingModule,
    FormsModule,
    HttpClientModule
  ],
  providers: [],
  bootstrap: [AppComponent]
})
export class AppModule { }
