package kg.attractor.aviasale.service;

import kg.attractor.aviasale.dto.SearchCriteria;
import kg.attractor.aviasale.model.Flight;
import kg.attractor.aviasale.model.Ticket;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface FlightSearchService {
    Page<Ticket> findTickets(SearchCriteria criteria, Pageable pageable);

    Page<Flight> findFlights(SearchCriteria criteria, Pageable pageable);
}
