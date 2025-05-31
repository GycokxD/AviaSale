package kg.attractor.aviasale.service;

public interface BookingService {
    void createBooking(String userEmail, Integer ticketId, String seatNumber);
}
