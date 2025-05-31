package kg.attractor.aviasale.service.impl;

import kg.attractor.aviasale.dto.SearchCriteria;
import kg.attractor.aviasale.model.Flight;
import kg.attractor.aviasale.model.Ticket;
import kg.attractor.aviasale.repository.FlightRepository;
import kg.attractor.aviasale.repository.TicketRepository;
import kg.attractor.aviasale.service.FlightSearchService;
import lombok.AllArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;

@Service
@AllArgsConstructor(onConstructor_ = {@Autowired})
public class FlightSearchServiceImpl implements FlightSearchService {

    private final TicketRepository ticketRepository;
    private final FlightRepository flightRepository;

    @Override
    public Page<Ticket> findTickets(SearchCriteria criteria, Pageable pageable) {
        return ticketRepository.findAvailableTickets(
                criteria.getFromCityId(),
                criteria.getToCityId(),
                criteria.getDepartureDate(),
                pageable
        );
    }

    @Override
    public Page<Flight> findFlights(SearchCriteria criteria, Pageable pageable) {
        LocalDateTime departureStart = criteria.getDepartureDate().atStartOfDay();
        LocalDateTime departureEnd = criteria.getReturnDate().atTime(23, 59, 59);
        return flightRepository.findFlightsByCitiesAndDate(
                criteria.getFromCityId(),
                criteria.getToCityId(),
                departureStart,
                departureEnd,
                pageable
        );
    }
}