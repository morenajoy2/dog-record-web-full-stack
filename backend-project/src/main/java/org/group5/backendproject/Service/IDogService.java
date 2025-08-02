package org.group5.backendproject.Service;

import org.group5.backendproject.Model.Dog;

import java.util.List;

public interface IDogService {
    List<Dog> findAll();
    void saveDog(Dog dog);
    Dog getDogById(long id);
    void updateDog(long id, Dog updatedDog);
    void deleteDog(long id);
}