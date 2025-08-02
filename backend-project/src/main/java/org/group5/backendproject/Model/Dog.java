package org.group5.backendproject.Model;

import javax.persistence.*;
import java.util.Objects;

@Entity
@Table(name="dogs")
public class Dog {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private long id;

    private String image;
    private String breed;
    private int age;
    private String gender;
    private String status;
    private String story;

    public Dog() {
    }

    public Dog(long id, String image, String breed, int age, String gender, String status, String story) {
        this.id = id;
        this.breed = breed;
        this.age = age;
        this.gender = gender;
        this.image = image;
        this.status = status;
        this.story = story;
    }

    public long getId() {
        return id;
    }

    public void setId(long id) {
        this.id = id;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public String getBreed() {
        return breed;
    }

    public void setBreed(String breed) {
        this.breed = breed;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

     public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getStory() {
        return story;
    }

    public void setStory(String story) {
        this.story = story;
    }

    @Override
    public int hashCode() {
        int hash = 7;
        hash = 79 * hash + Objects.hashCode(this.id);
        hash = 79 * hash + Objects.hashCode(this.image);
        hash = 79 * hash + Objects.hashCode(this.breed);
        hash = 79 * hash + this.age;
        hash = 79 * hash + Objects.hashCode(this.gender);
        hash = 79 * hash + Objects.hashCode(this.status);
        hash = 79 * hash + Objects.hashCode(this.story);
        return hash;
    }
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Dog dog = (Dog) o;
        return id == dog.id && age == dog.age && Objects.equals(breed, dog.breed) &&
                Objects.equals(gender, dog.gender) && Objects.equals(story, dog.story) &&
                Objects.equals(image, dog.image) && Objects.equals(status, dog.status);
    }

    @Override
    public String toString() {
        return "Dog{" +
                "id=" + id +
                ", image" + image + '\'' +
                ", breed='" + breed + '\'' +
                ", age=" + age +
                ", gender='" + gender + '\'' +
                ", status='" + status + '\'' +
                ", story='" + story + '\'' +
                '}';
    }



}
