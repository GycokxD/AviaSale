package kg.attractor.aviasale.controller;

import kg.attractor.aviasale.model.Ticket;
import kg.attractor.aviasale.service.BookingService;
import kg.attractor.aviasale.service.TicketService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.security.Principal;

@Controller
public class BookingController {

    private final BookingService bookingService;
    private final TicketService ticketService;

    @Autowired
    public BookingController(BookingService bookingService, TicketService ticketService) {
        this.bookingService = bookingService;
        this.ticketService = ticketService;
    }

    @GetMapping("/book/ticket")
    public String showBookingModal(@RequestParam Integer ticketId, Model model) {
        Ticket ticket = ticketService.getTicketById(ticketId);
        model.addAttribute("ticket", ticket);
        model.addAttribute("availableSeats", ticketService.getAvailableSeats(ticket.getFlight().getId()));
        return "fragments/bookingModal";
    }

    @PostMapping("/book/confirm")
    public String confirmBooking(@RequestParam Integer ticketId, @RequestParam String seatNumber, Principal principal) {
        bookingService.createBooking(principal.getName(), ticketId, seatNumber);
        return "redirect:/profile?success=Booking confirmed";
    }
}