package com.in.repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.in.entity.Employee;

public interface EmployeeRepo extends JpaRepository<Employee, Long> {
	List<Employee> findByName(String name);
}
