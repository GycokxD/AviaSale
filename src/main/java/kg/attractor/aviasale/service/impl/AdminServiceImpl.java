package kg.attractor.aviasale.service.impl;

import kg.attractor.aviasale.model.Booking;
import kg.attractor.aviasale.model.Company;
import kg.attractor.aviasale.model.Flight;
import kg.attractor.aviasale.model.Role;
import kg.attractor.aviasale.model.User;
import kg.attractor.aviasale.repository.*;
import kg.attractor.aviasale.service.AdminService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.Collections;

@Service
public class AdminServiceImpl implements AdminService {

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final CompanyRepository companyRepository;
    private final PasswordEncoder passwordEncoder;
    private final BookingRepository bookingRepository;
    private final FlightRepository flightRepository;

    @Autowired
    public AdminServiceImpl(UserRepository userRepository, RoleRepository roleRepository,
                            CompanyRepository companyRepository, PasswordEncoder passwordEncoder,
                            BookingRepository bookingRepository, FlightRepository flightRepository) {
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
        this.companyRepository = companyRepository;
        this.passwordEncoder = passwordEncoder;
        this.bookingRepository = bookingRepository;
        this.flightRepository = flightRepository;
    }

    @Override
    public void createCompany(String name, String email, String password, String phoneNumber) {
        if (userRepository.findByEmail(email).isPresent()) {
            throw new IllegalArgumentException("Email already exists");
        }
        if (userRepository.findByPhoneNumber(phoneNumber).isPresent()) {
            throw new IllegalArgumentException("Phone number already exists");
        }
        if (companyRepository.existsByName(name)) {
            throw new IllegalArgumentException("Company name already exists");
        }

        Role companyRole = roleRepository.findByRole("COMPANY")
                .orElseThrow(() -> new IllegalStateException("COMPANY role not found"));

        User user = User.builder()
                .name(name)
                .surname("Company")
                .email(email)
                .phoneNumber(phoneNumber)
                .password(passwordEncoder.encode(password))
                .enabled(true)
                .roles(Collections.singleton(companyRole))
                .build();
        userRepository.save(user);

        Company company = Company.builder()
                .name(name)
                .user(user)
                .build();
        companyRepository.save(company);
    }

    @Override
    public void toggleCompanyStatus(Integer companyId, boolean freeze) {
        Company company = companyRepository.findById(companyId)
                .orElseThrow(() -> new IllegalArgumentException("Company not found"));

        if (freeze) {
            long activeBookings = bookingRepository.countByTicketFlightCompanyIdAndIsConfirmed(companyId, true);
            if (activeBookings > 0) {
                throw new IllegalArgumentException("Cannot freeze company with active bookings");
            }
        }

        User user = company.getUser();
        user.setEnabled(!freeze);
        userRepository.save(user);
    }

    @Override
    public Page<Company> getAllCompanies(Pageable pageable) {
        return companyRepository.findAll(pageable);
    }

    @Override
    public Page<Flight> getCompanyFlights(Integer companyId, Pageable pageable) {
        return flightRepository.findByCompanyId(companyId, pageable);
    }

    @Override
    public long getBookingCount(Integer companyId) {
        return bookingRepository.countByTicketFlightCompanyIdAndIsConfirmed(companyId, true);
    }

    @Override
    public Page<Booking> getFlightBookings(Integer flightId, Pageable pageable) {
        return bookingRepository.findByTicketFlightId(flightId, pageable);
    }
}