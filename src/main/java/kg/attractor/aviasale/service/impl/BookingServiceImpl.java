package kg.attractor.aviasale.service.impl;

import kg.attractor.aviasale.model.Booking;
import kg.attractor.aviasale.model.Ticket;
import kg.attractor.aviasale.model.User;
import kg.attractor.aviasale.repository.BookingRepository;
import kg.attractor.aviasale.repository.TicketRepository;
import kg.attractor.aviasale.repository.UserRepository;
import kg.attractor.aviasale.service.BookingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;

@Service
public class BookingServiceImpl implements BookingService {

    private final BookingRepository bookingRepository;
    private final TicketRepository ticketRepository;
    private final UserRepository userRepository;

    @Autowired
    public BookingServiceImpl(BookingRepository bookingRepository, TicketRepository ticketRepository, UserRepository userRepository) {
        this.bookingRepository = bookingRepository;
        this.ticketRepository = ticketRepository;
        this.userRepository = userRepository;
    }

    @Override
    public void createBooking(String userEmail, Integer ticketId, String seatNumber) {
        User user = userRepository.findByEmail(userEmail)
                .orElseThrow(() -> new IllegalArgumentException("User not found"));
        Ticket ticket = ticketRepository.findById(ticketId)
                .orElseThrow(() -> new IllegalArgumentException("Ticket not found"));

        if (!ticket.isAvailable()) {
            throw new IllegalArgumentException("Ticket is already booked");
        }
        if (!ticket.getSeatNumber().equals(seatNumber)) {
            throw new IllegalArgumentException("Invalid seat number");
        }

        ticket.setAvailable(false);
        ticketRepository.save(ticket);

        Booking booking = Booking.builder()
                .ticket(ticket)
                .user(user)
                .bookingTime(LocalDateTime.now())
                .isConfirmed(true)
                .build();
        bookingRepository.save(booking);
    }
}