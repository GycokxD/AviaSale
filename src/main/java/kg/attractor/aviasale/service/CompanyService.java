package kg.attractor.aviasale.service;

import kg.attractor.aviasale.dto.FlightCreationDTO;
import kg.attractor.aviasale.model.Booking;
import kg.attractor.aviasale.model.Flight;
import kg.attractor.aviasale.model.Ticket;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface CompanyService {
    void createFlight(String companyEmail, FlightCreationDTO dto);

    Page<Flight> getCompanyFlights(String companyEmail, Pageable pageable);

    Page<Ticket> getFlightTickets(Integer flightId, Pageable pageable);

    Page<Booking> getCompanyBookings(String companyEmail, Pageable pageable);
}
