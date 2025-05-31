package kg.attractor.aviasale.controller;

import kg.attractor.aviasale.model.City;
import kg.attractor.aviasale.repository.CityRepository;
import kg.attractor.aviasale.service.TicketService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.stream.Collectors;

@Controller
public class SearchController {

    private final CityRepository cityRepository;
    private final TicketService ticketService;

    @Autowired
    public SearchController(CityRepository cityRepository, TicketService ticketService) {
        this.cityRepository = cityRepository;
        this.ticketService = ticketService;
    }

    @GetMapping("/search/suggestions")
    public @ResponseBody List<String> getCitySuggestions(@RequestParam String query) {
        return cityRepository.findAll().stream()
                .map(City::getName)
                .filter(name -> name.toLowerCase().startsWith(query.toLowerCase()))
                .limit(5)
                .collect(Collectors.toList());
    }

    @GetMapping("/search")
    public String searchTickets(@RequestParam String fromCity, @RequestParam String toCity,
                                @RequestParam String departureDate, @RequestParam String returnDate,
                                Model model, @RequestParam(defaultValue = "0") int page,
                                @RequestParam(defaultValue = "10") int size) {
        LocalDate depDate = LocalDate.parse(departureDate, DateTimeFormatter.ISO_LOCAL_DATE);
        LocalDate retDate = LocalDate.parse(returnDate, DateTimeFormatter.ISO_LOCAL_DATE);

        model.addAttribute("tickets", ticketService.searchTickets(fromCity, toCity, depDate, retDate, PageRequest.of(page, size)));
        model.addAttribute("fromCity", fromCity);
        model.addAttribute("toCity", toCity);
        model.addAttribute("departureDate", departureDate);
        model.addAttribute("returnDate", returnDate);
        return "homepage";
    }
}