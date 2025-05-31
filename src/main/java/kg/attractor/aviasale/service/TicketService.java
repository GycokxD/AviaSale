package kg.attractor.aviasale.service;

import kg.attractor.aviasale.model.Ticket;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.time.LocalDate;
import java.util.List;

public interface TicketService {
    Ticket getTicketById(Integer ticketId);

    List<Ticket> getAvailableSeats(Integer flightId);

    Page<Ticket> searchTickets(String fromCity, String toCity, LocalDate departureDate, LocalDate returnDate, Pageable pageable);
}
