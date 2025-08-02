package org.group5.backendproject.Service;

import org.group5.backendproject.Model.Dog;
import org.group5.backendproject.Repository.DogRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class DogService implements IDogService {
    @Autowired
    private DogRepository repository;

    @Override
    public List<Dog> findAll() {
        return (List<Dog>) repository.findAll();
    }

    @Override
    public void saveDog(Dog dog) {
        repository.save(dog);
    }

    @Override
    public Dog getDogById(long id) {
        return repository.findById(id).orElse(null);
    }

    @Override
    public void updateDog(long id, Dog updatedDog) {
        Dog existingDog = repository.findById(id).orElse(null);

        if (existingDog != null) {
            existingDog.setBreed(updatedDog.getBreed());
            existingDog.setAge(updatedDog.getAge());
            existingDog.setGender(updatedDog.getGender());
            existingDog.setImage(updatedDog.getImage());
           existingDog.setStatus(updatedDog.getStatus());
            existingDog.setStory(updatedDog.getStory());

            repository.save(existingDog);
        }
    }

    @Override
    public void deleteDog(long id) {
        repository.deleteById(id);
    }
}
