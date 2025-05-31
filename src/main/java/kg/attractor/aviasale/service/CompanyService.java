package kg.attractor.aviasale.service;

import kg.attractor.aviasale.dto.FlightCreationDTO;
import kg.attractor.aviasale.model.Booking;
import kg.attractor.aviasale.model.Company;
import kg.attractor.aviasale.model.Flight;
import kg.attractor.aviasale.model.Ticket;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.web.multipart.MultipartFile;

import java.util.Optional;

public interface CompanyService {
    Optional<Company> getCompanyByEmail(String email);

    void createFlight(String companyEmail, FlightCreationDTO dto);

    Page<Flight> getCompanyFlights(String companyEmail, Pageable pageable);

    Page<Ticket> getFlightTickets(Integer flightId, Pageable pageable);

    Page<Booking> getCompanyBookings(String companyEmail, Pageable pageable);

    void uploadLogo(String companyEmail, MultipartFile file);
}
