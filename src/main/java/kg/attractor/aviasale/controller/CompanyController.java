package kg.attractor.aviasale.controller;

import jakarta.validation.Valid;
import kg.attractor.aviasale.dto.FlightCreationDTO;
import kg.attractor.aviasale.model.Booking;
import kg.attractor.aviasale.model.Company;
import kg.attractor.aviasale.model.Ticket;
import kg.attractor.aviasale.repository.CityRepository;
import kg.attractor.aviasale.service.CompanyService;
import lombok.AllArgsConstructor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.security.Principal;
import java.util.Objects;
import java.util.Optional;

@Controller
@RequestMapping("/company")
@AllArgsConstructor(onConstructor_ = {@Autowired})
public class CompanyController {

    private static final Logger log = LoggerFactory.getLogger(CompanyController.class);

    private final CompanyService companyService;
    private final CityRepository cityRepository;

    @GetMapping
    public String showCompanyDashboard(Model model, Principal principal,
                                       @RequestParam(defaultValue = "0") int page,
                                       @RequestParam(defaultValue = "10") int size) {
        try {
            String email = principal.getName();
            Optional<Company> companyOpt = companyService.getCompanyByEmail(email);
            if (companyOpt.isEmpty()) {
                log.warn("No company found for email: {}", email);
                model.addAttribute("company", null);
            } else {
                Company company = companyOpt.get();
                model.addAttribute("company", company);
                model.addAttribute("flights", companyService.getCompanyFlights(email, PageRequest.of(page, size)));
            }
            model.addAttribute("flightCreation", new FlightCreationDTO());
            model.addAttribute("cities", cityRepository.findAll());
            return "company/dashboard";
        } catch (Exception e) {
            model.addAttribute("error", "Unable to load dashboard");
            return "company/dashboard";
        }
    }

    @PostMapping("/flight/create")
    public String createFlight(@Valid FlightCreationDTO flightCreation, BindingResult result, Model model, Principal principal) {
        String email = principal.getName();
        Optional<Company> companyOpt = companyService.getCompanyByEmail(email);
        if (companyOpt.isEmpty()) {
            model.addAttribute("error", "Company not found");
            return "company/dashboard";
        }

        if (result.hasErrors()) {
            model.addAttribute("flightCreation", flightCreation);
            model.addAttribute("flights", companyService.getCompanyFlights(email, PageRequest.of(0, 10)));
            model.addAttribute("cities", cityRepository.findAll());
            model.addAttribute("company", companyOpt.get());
            model.addAttribute("result", result);
            return "company/dashboard";
        }

        if (flightCreation.getDepartureCityId().equals(flightCreation.getArrivalCityId())) {
            result.rejectValue("arrivalCityId", "error.arrivalCityId", "Departure and arrival cities must be different");
        }

        if (flightCreation.getDepartureTime() != null && flightCreation.getArrivalTime() != null &&
                !flightCreation.getDepartureTime().isBefore(flightCreation.getArrivalTime())) {
            result.rejectValue("arrivalTime", "error.arrivalTime", "Arrival time must be after departure time");
        }

        try {
            companyService.createFlight(email, flightCreation);
            return "redirect:/company?success=Flight created successfully";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("flightCreation", flightCreation);
            model.addAttribute("flights", companyService.getCompanyFlights(email, PageRequest.of(0, 10)));
            model.addAttribute("cities", cityRepository.findAll());
            model.addAttribute("company", companyOpt.get());
            return "company/dashboard";
        }
    }

    @GetMapping("/flight/{flightId}/tickets")
    public String viewFlightTickets(@PathVariable Integer flightId, Model model,
                                    @RequestParam(defaultValue = "0") int page,
                                    @RequestParam(defaultValue = "10") int size) {
        try {
            Page<Ticket> tickets = companyService.getFlightTickets(flightId, PageRequest.of(page, size));
            if (tickets.isEmpty()) {
                model.addAttribute("error", "No tickets found for this flight");
            }
            model.addAttribute("tickets", tickets);
            return "company/tickets";
        } catch (Exception e) {
            log.error("Error loading tickets for flight ID {}: {}", flightId, e.getMessage());
            model.addAttribute("error", "Unable to load tickets");
            model.addAttribute("tickets", Page.empty());
            return "company/tickets";
        }
    }

    @GetMapping("/bookings")
    public String viewCompanyBookings(Model model, Principal principal,
                                      @RequestParam(defaultValue = "0") int page,
                                      @RequestParam(defaultValue = "10") int size) {
        try {
            String email = principal.getName();
            Page<Booking> bookings = companyService.getCompanyBookings(email, PageRequest.of(page, size));
            if (bookings.isEmpty()) {
                model.addAttribute("error", "No bookings found for your flights");
            }
            model.addAttribute("bookings", bookings);
            return "company/bookings";
        } catch (Exception e) {
            log.error("Error loading bookings for {}: {}", principal.getName(), e.getMessage());
            model.addAttribute("error", "Unable to load bookings");
            model.addAttribute("bookings", Page.empty());
            return "company/bookings";
        }
    }

    @PostMapping("/upload-logo")
    public String uploadLogo(@RequestParam("logo") MultipartFile file, Principal principal, Model model) {
        String email = principal.getName();
        Optional<Company> companyOpt = companyService.getCompanyByEmail(email);
        if (companyOpt.isEmpty()) {
            model.addAttribute("error", "Company not found");
            return "company/dashboard";
        }

        try {
            companyService.uploadLogo(email, file);
            return "redirect:/company?success=Logo uploaded successfully";
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("flights", companyService.getCompanyFlights(email, PageRequest.of(0, 10)));
            model.addAttribute("flightCreation", new FlightCreationDTO());
            model.addAttribute("cities", cityRepository.findAll());
            model.addAttribute("company", companyOpt.get());
            return "company/dashboard";
        }
    }
}