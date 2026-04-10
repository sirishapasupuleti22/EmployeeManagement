package com.in.controller;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.in.entity.Employee;
import com.in.service.EmployeeServices;


	@Controller
	@RequestMapping("/employee")
	public class EmployeeController {

	    @Autowired
	    private EmployeeServices service;

	    @GetMapping("/")
	    public String home() {
	        return "home";
	    }

	    @RequestMapping("/list")
	    public String listEmployees(Model model) {
	    	   System.out.println("inside list");
	        model.addAttribute("employees", service.getAllEmployees());
	        return "list-employees";
	    }

	    @GetMapping("/add")
	    public String addForm(Model model) {
	        model.addAttribute("employee", new Employee());
	        return "add-employee";
	    }

	    @PostMapping("/save")
	    public String saveEmployee(@ModelAttribute Employee employee) {
	        service.addEmployee(employee);
	        return "redirect:/employee/list";
	    }
	   
	    @GetMapping("/edit/{id}")
	 public String updateEmp(@PathVariable  Long id,Model model) {
	    	   System.out.println("inside edit");
	    	   Employee emp= service.getEmployeeById(id).get();
	    	   model.addAttribute("emp",emp);
	    	       return "update_employee";
	    	     }
	   @PostMapping("/update")
	    public String updateEmployee(@ModelAttribute Employee emp) {
	    	   service.updateEmployee(emp);
	    	   System.out.println("inside update");
	    	   return "redirect:/employee/list";
	    } 
	   @GetMapping("/delete/{id}")
		 public String deleteEmp(@PathVariable  Long id) {
		    	     service.deleteEmployee(id);
		    	       return "redirect:/employee/list";
		    	     }
	   
	    
	    
	    
	    
	    

	}
