package com.cloudmigration.employee.repository;

import com.cloudmigration.employee.model.Employee;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface EmployeeRepository extends JpaRepository<Employee, Long> {
    
    List<Employee> findByDepartment(String department);
    
    List<Employee> findByIsActiveTrue();
    
    List<Employee> findByIsActiveFalse();
    
    List<Employee> findByFirstNameContainingIgnoreCaseOrLastNameContainingIgnoreCase(
        String firstName, String lastName);
    
    boolean existsByEmail(String email);
}
