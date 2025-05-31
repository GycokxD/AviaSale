package kg.attractor.aviasale.service.impl;

import kg.attractor.aviasale.dto.SearchCriteria;
import kg.attractor.aviasale.model.Ticket;
import kg.attractor.aviasale.repository.TicketRepository;
import kg.attractor.aviasale.service.FlightSearchService;
import lombok.AllArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

@Service
@AllArgsConstructor(onConstructor_ = {@Autowired})
public class FlightSearchServiceImpl implements FlightSearchService {

    private final TicketRepository ticketRepository;

    @Override
    public Page<Ticket> findTickets(SearchCriteria criteria, Pageable pageable) {
        return ticketRepository.findAvailableTickets(
                criteria.getFromCityId(),
                criteria.getToCityId(),
                criteria.getDepartureDate(),
                pageable
        );
    }
}