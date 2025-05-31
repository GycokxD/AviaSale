package kg.attractor.aviasale.service;

import kg.attractor.aviasale.model.Booking;
import kg.attractor.aviasale.model.Company;
import kg.attractor.aviasale.model.Flight;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface AdminService {
    void createCompany(String name, String email, String password, String phoneNumber);

    void toggleCompanyStatus(Integer companyId, boolean freeze);

    Page<Company> getAllCompanies(Pageable pageable);

    Page<Flight> getCompanyFlights(Integer companyId, Pageable pageable);

    long getBookingCount(Integer companyId);

    Page<Booking> getFlightBookings(Integer flightId, Pageable pageable);
}
