package com.cloudmigration.employee.controller;

import com.cloudmigration.employee.model.Employee;
import com.cloudmigration.employee.service.EmployeeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/")
public class EmployeeController {

    @Autowired
    private EmployeeService employeeService;

    @GetMapping
    public String index(Model model) {
        model.addAttribute("employees", employeeService.getActiveEmployees());
        return "index";
    }

    @GetMapping("/employees/new")
    public String showCreateForm(Model model) {
        model.addAttribute("employee", new Employee());
        return "employee-form";
    }

    @GetMapping("/employees/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        return employeeService.getEmployeeById(id)
            .map(employee -> {
                model.addAttribute("employee", employee);
                return "employee-form";
            })
            .orElseGet(() -> {
                redirectAttributes.addFlashAttribute("error", "Employee not found");
                return "redirect:/";
            });
    }

    @PostMapping("/employees/save")
    public String saveEmployee(@ModelAttribute Employee employee, RedirectAttributes redirectAttributes) {
        try {
            employeeService.saveEmployee(employee);
            redirectAttributes.addFlashAttribute("success", "Employee saved successfully");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error saving employee: " + e.getMessage());
        }
        return "redirect:/";
    }

    @GetMapping("/employees/delete/{id}")
    public String deleteEmployee(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            employeeService.deleteEmployee(id);
            redirectAttributes.addFlashAttribute("success", "Employee deleted successfully");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error deleting employee");
        }
        return "redirect:/";
    }

    @GetMapping("/employees/deactivate/{id}")
    public String deactivateEmployee(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            employeeService.deactivateEmployee(id);
            redirectAttributes.addFlashAttribute("success", "Employee deactivated");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error deactivating employee");
        }
        return "redirect:/";
    }
}
