package org.group5.backendproject.Repository;

import org.group5.backendproject.Model.Dog; //change this later
import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;
@Repository
public interface DogRepository extends CrudRepository<Dog, Long> {
}
