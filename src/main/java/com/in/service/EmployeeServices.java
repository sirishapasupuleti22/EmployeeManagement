package com.in.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.in.entity.Employee;
import com.in.repo.EmployeeRepo;

@Service
public class EmployeeServices implements IEmplyeeservice{
	                  @Autowired
	                 EmployeeRepo repo;

						@Override
						public void addEmployee(Employee e) {
							 repo.save(e);
							
						}
					
						@Override
						public Iterable <Employee> getAllEmployees() {
						              List<Employee> all = repo.findAll();
							return all;
						}
					
						@Override
						public Optional<Employee> getEmployeeById(Long id) {
							        Optional<Employee> byId = repo.findById(id);
							                 return byId;
						}
					
						@Override
						public void updateEmployee(Employee e) {
							     repo.save(e);
							
						}
					
						@Override
						public void deleteEmployee(Long id) {
							    repo.deleteById(id);
							
						}
					
					}
