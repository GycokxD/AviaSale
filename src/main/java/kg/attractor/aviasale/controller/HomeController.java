package kg.attractor.aviasale.controller;

import kg.attractor.aviasale.dto.SearchCriteria;
import kg.attractor.aviasale.model.Ticket;
import kg.attractor.aviasale.model.User;
import kg.attractor.aviasale.repository.CityRepository;
import kg.attractor.aviasale.repository.UserRepository;
import kg.attractor.aviasale.service.FlightSearchService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestParam;

import java.security.Principal;
import java.util.Optional;

@Controller
public class HomeController {

    private final CityRepository cityRepository;
    private final FlightSearchService flightSearchService;
    private final UserRepository userRepository;

    @Autowired
    public HomeController(CityRepository cityRepository,
                          FlightSearchService flightSearchService,
                          UserRepository userRepository) {
        this.cityRepository = cityRepository;
        this.flightSearchService = flightSearchService;
        this.userRepository = userRepository;
    }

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
            Page<Ticket> tickets = flightSearchService.findTickets(criteria, pageable);
            model.addAttribute("tickets", tickets);
        }

        return "homepage";
    }
}