package org.group5.backendproject.Controller;

import org.group5.backendproject.Model.Dog;
import org.group5.backendproject.Service.IDogService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@CrossOrigin(origins = "http://localhost:4200")

@RestController
public class MyRestController {
    @Autowired
    private IDogService dogService;

    @RequestMapping("/api/admin/dogs")
    public List<Dog> findDogs() {
        return dogService.findAll();
    }

    @RequestMapping(value = "/api/admin/dogs/search-dog/{id}")
    public Dog searchDog(@PathVariable long id) {
        return dogService.getDogById(id);
    }

    @RequestMapping(value = "/api/admin/dogs/add-dog", method = RequestMethod.POST)
    public void addDogSubmit(@RequestBody Dog dog) {
        dogService.saveDog(dog);
    }

    @RequestMapping(value = "/api/admin/dogs/edit-dog/{id}", method = RequestMethod.PUT)
    public void editDogSubmit(@PathVariable long id, Dog updatedDog) {
        dogService.updateDog(id,updatedDog);
    }

    @RequestMapping(value = "/api/admin/dogs/{id}", method = RequestMethod.DELETE)
    public void deleteDog(@PathVariable long id) {
        dogService.deleteDog(id);
    }

    

}
