package kg.attractor.aviasale.controller;

import kg.attractor.aviasale.dto.SearchCriteria;
import kg.attractor.aviasale.model.Flight;
import kg.attractor.aviasale.model.Ticket;
import kg.attractor.aviasale.model.User;
import kg.attractor.aviasale.repository.CityRepository;
import kg.attractor.aviasale.repository.UserRepository;
import kg.attractor.aviasale.service.CompanyService;
import kg.attractor.aviasale.service.FlightSearchService;
import lombok.AllArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;

import java.security.Principal;
import java.util.Optional;

@Controller
@AllArgsConstructor(onConstructor_ = {@Autowired})
public class HomeController {

    private final CityRepository cityRepository;
    private final FlightSearchService flightSearchService;
    private final UserRepository userRepository;
    private final CompanyService companyService;

    @GetMapping("/")
    public String home(@ModelAttribute SearchCriteria criteria,
                       @RequestParam(defaultValue = "0") int page,
                       @RequestParam(defaultValue = "10") int size,
                       Model model,
                       Principal principal) {

        if (principal != null) {
            Optional<User> user = userRepository.findByEmail(principal.getName());
            user.ifPresent(u -> model.addAttribute("currentUser", u));
        }

        model.addAttribute("cities", cityRepository.findAll());
        model.addAttribute("criteria", criteria);

        if (criteria.getFromCityId() != null && criteria.getToCityId() != null
                && criteria.getDepartureDate() != null && criteria.getReturnDate() != null) {

            Pageable pageable = PageRequest.of(page, size);
            Page<Flight> flights = flightSearchService.findFlights(criteria, pageable);
            model.addAttribute("flights", flights);
        }

        return "homepage";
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
            return "tickets";
        } catch (Exception e) {
            model.addAttribute("error", "Unable to load tickets");
            model.addAttribute("tickets", Page.empty());
            return "tickets";
        }
    }
}