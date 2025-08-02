package org.group5.backendproject.Controller;

import org.group5.backendproject.Model.Dog;
import org.group5.backendproject.Service.IDogService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
public class MyController {
   @Autowired
   private IDogService dogService;

   @GetMapping("/dogs")
   public String findDogs(Model model) {
       List<Dog> dogs = dogService.findAll();
       model.addAttribute("dogs", dogs);
       return "showDogs";
   }

   @GetMapping("/add-dog")
   public String showAddDogPage(Model model) {
       model.addAttribute("dog", new Dog());
       return "addDog";
   }

   @PostMapping("/add-dog")
   public String addDog(@ModelAttribute Dog dog) {
       dogService.saveDog(dog);
       return "redirect:/dogs";
   }


   @GetMapping("/search")
   public String searchDog(@RequestParam("id") long id, Model model) {
       Dog dog = dogService.getDogById(id);
       if (dog != null) {
           model.addAttribute("dog", dog);
       } else {
           model.addAttribute("error", "Dog not found");
       }
       return "searchDog";
   }


   @GetMapping("/edit-dog/{id}")
   public String editDogForm(@PathVariable long id, Model model) {
       Dog dog = dogService.getDogById(id);
       if (dog != null) {
           model.addAttribute("dog", dog);
           return "editDog";
       } else {
           // Handle not found scenario
           return "notFound";
       }
   }

   @PostMapping("/edit-dog/{id}")
   public String updateDog(@PathVariable long id, @ModelAttribute Dog updatedDog) {
       Dog existingDog = dogService.getDogById(id);
       if (existingDog != null) {
           existingDog.setBreed(updatedDog.getBreed());
           existingDog.setAge(updatedDog.getAge());
           existingDog.setGender(updatedDog.getGender());
           existingDog.setImage(updatedDog.getImage());
           existingDog.setStatus(updatedDog.getStatus());
           existingDog.setStory(updatedDog.getStory());

           dogService.saveDog(existingDog);
           return "redirect:/dogs";
       } else {
           // Handle not found scenario
           return "notFound";
       }
   }

   @GetMapping("/delete-dog/{id}")
   public String deleteDog(@PathVariable long id) {
       dogService.deleteDog(id);
       return "redirect:/dogs";
   }
}