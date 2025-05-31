package kg.attractor.aviasale.service.impl;

import kg.attractor.aviasale.model.Ticket;
import kg.attractor.aviasale.repository.TicketRepository;
import kg.attractor.aviasale.service.TicketService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class TicketServiceImpl implements TicketService {

    private final TicketRepository ticketRepository;

    @Autowired
    public TicketServiceImpl(TicketRepository ticketRepository) {
        this.ticketRepository = ticketRepository;
    }

    @Override
    public Ticket getTicketById(Integer ticketId) {
        return ticketRepository.findById(ticketId)
                .orElseThrow(() -> new IllegalArgumentException("Ticket not found with ID: " + ticketId));
    }

    @Override
    public List<Ticket> getAvailableSeats(Integer flightId) {
        return ticketRepository.findByFlightId(flightId, null).getContent().stream()
                .filter(Ticket::isAvailable)
                .collect(Collectors.toList());
    }

    @Override
    public Page<Ticket> searchTickets(String fromCity, String toCity, LocalDate departureDate, LocalDate returnDate, Pageable pageable) {
        LocalDateTime departureStart = departureDate.atStartOfDay();
        LocalDateTime arrivalEnd = returnDate.atTime(23, 59, 59);
        return ticketRepository.findAvailableTickets(fromCity.trim(), toCity.trim(), departureStart, arrivalEnd, pageable);
    }
}