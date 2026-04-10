package com.in.service;

import java.util.Optional;

import com.in.entity.Employee;

public interface IEmplyeeservice {
	public void addEmployee(Employee e);

	public Iterable<Employee>getAllEmployees();

	public Optional getEmployeeById(Long id);

	public void updateEmployee(Employee e);

	 public void deleteEmployee(Long id);


}
