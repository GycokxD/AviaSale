package kg.attractor.aviasale.controller;

import jakarta.validation.Valid;
import kg.attractor.aviasale.dto.FlightCreationDTO;
import kg.attractor.aviasale.repository.CityRepository;
import kg.attractor.aviasale.service.CompanyService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.security.Principal;

@Controller
public class CompanyController {

    private final CompanyService companyService;
    private final CityRepository cityRepository;

    @Autowired
    public CompanyController(CompanyService companyService, CityRepository cityRepository) {
        this.companyService = companyService;
        this.cityRepository = cityRepository;
    }

    @GetMapping("/company")
    public String showCompanyDashboard(Model model, Principal principal,
                                       @RequestParam(defaultValue = "0") int page,
                                       @RequestParam(defaultValue = "10") int size) {
        model.addAttribute("flights", companyService.getCompanyFlights(principal.getName(), PageRequest.of(page, size)));
        model.addAttribute("flightCreation", new FlightCreationDTO());
        model.addAttribute("cities", cityRepository.findAll());
        return "company/dashboard";
    }

    @PostMapping("/company/flight/create")
    public String createFlight(@Valid FlightCreationDTO flightCreation, BindingResult result, Model model, Principal principal) {
        if (result.hasErrors()) {
            model.addAttribute("flightCreation", flightCreation);
            model.addAttribute("flights", companyService.getCompanyFlights(principal.getName(), PageRequest.of(0, 10)));
            model.addAttribute("cities", cityRepository.findAll());
            return "company/dashboard";
        }
        try {
            companyService.createFlight(principal.getName(), flightCreation);
            return "redirect:/company?success=Flight created successfully";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("flightCreation", flightCreation);
            model.addAttribute("flights", companyService.getCompanyFlights(principal.getName(), PageRequest.of(0, 10)));
            model.addAttribute("cities", cityRepository.findAll());
            return "company/dashboard";
        }
    }

    @GetMapping("/company/flight/{flightId}/tickets")
    public String viewFlightTickets(@PathVariable Integer flightId, Model model,
                                    @RequestParam(defaultValue = "0") int page,
                                    @RequestParam(defaultValue = "10") int size) {
        model.addAttribute("tickets", companyService.getFlightTickets(flightId, PageRequest.of(page, size)));
        return "company/tickets";
    }

    @GetMapping("/company/bookings")
    public String viewCompanyBookings(Model model, Principal principal,
                                      @RequestParam(defaultValue = "0") int page,
                                      @RequestParam(defaultValue = "10") int size) {
        model.addAttribute("bookings", companyService.getCompanyBookings(principal.getName(), PageRequest.of(page, size)));
        return "company/bookings";
    }

    @PostMapping("/company/upload-logo")
    public String uploadLogo(@RequestParam("logo") MultipartFile file, Principal principal, Model model) {
        try {
            companyService.uploadLogo(principal.getName(), file);
            return "redirect:/company?success=Logo uploaded successfully";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("flights", companyService.getCompanyFlights(principal.getName(), PageRequest.of(0, 10)));
            model.addAttribute("flightCreation", new FlightCreationDTO());
            model.addAttribute("cities", cityRepository.findAll());
            return "company/dashboard";
        }
    }
}