package kg.attractor.aviasale.service.impl;

import kg.attractor.aviasale.dto.FlightCreationDTO;
import kg.attractor.aviasale.model.*;
import kg.attractor.aviasale.repository.*;
import kg.attractor.aviasale.service.CompanyService;
import lombok.extern.slf4j.Slf4j;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.util.Optional;

@Slf4j
@Service
public class CompanyServiceImpl implements CompanyService {

    private final UserRepository userRepository;
    private final CompanyRepository companyRepository;
    private final FlightRepository flightRepository;
    private final CityRepository cityRepository;
    private final TicketClassRepository ticketClassRepository;
    private final TicketRepository ticketRepository;
    private final BookingRepository bookingRepository;

    private final String uploadDir = "uploads/logos/";

    @Autowired
    public CompanyServiceImpl(UserRepository userRepository, CompanyRepository companyRepository,
                              FlightRepository flightRepository, CityRepository cityRepository,
                              TicketClassRepository ticketClassRepository, TicketRepository ticketRepository,
                              BookingRepository bookingRepository) {
        this.userRepository = userRepository;
        this.companyRepository = companyRepository;
        this.flightRepository = flightRepository;
        this.cityRepository = cityRepository;
        this.ticketClassRepository = ticketClassRepository;
        this.ticketRepository = ticketRepository;
        this.bookingRepository = bookingRepository;
    }

    @Override
    public Optional<Company> getCompanyByEmail(String email) {
        log.debug("Fetching company for email: {}", email);
        return companyRepository.findByUserEmail(email);
    }

    @Override
    public void createFlight(String companyEmail, FlightCreationDTO dto) {
        log.debug("Creating flight for company email: {}", companyEmail);
        User user = userRepository.findByEmail(companyEmail)
                .orElseThrow(() -> new IllegalArgumentException("Company user not found"));
        Company company = companyRepository.findByUserEmail(companyEmail)
                .orElseThrow(() -> new IllegalArgumentException("Company not found"));

        if (flightRepository.existsByFlightNumber(dto.getFlightNumber())) {
            throw new IllegalArgumentException("Flight number already exists");
        }

        City departureCity = cityRepository.findById(dto.getDepartureCityId())
                .orElseThrow(() -> new IllegalArgumentException("Departure city not found"));
        City arrivalCity = cityRepository.findById(dto.getArrivalCityId())
                .orElseThrow(() -> new IllegalArgumentException("Arrival city not found"));

        Flight flight = Flight.builder()
                .flightNumber(dto.getFlightNumber())
                .departureCity(departureCity)
                .arrivalCity(arrivalCity)
                .departureTime(dto.getDepartureTime())
                .arrivalTime(dto.getArrivalTime())
                .company(company)
                .build();
        flightRepository.save(flight);

        TicketClass economy = ticketClassRepository.findByTicketClass("ECONOMY")
                .orElseThrow(() -> new IllegalStateException("ECONOMY class not found"));
        TicketClass business = ticketClassRepository.findByTicketClass("BUSINESS")
                .orElseThrow(() -> new IllegalStateException("BUSINESS class not found"));

        for (int i = 1; i <= 7; i++) {
            Ticket ticket = Ticket.builder()
                    .flight(flight)
                    .seatNumber("A" + i)
                    .ticketClass(economy)
                    .price(new BigDecimal("100.00"))
                    .isAvailable(true)
                    .createdDate(LocalDateTime.now())
                    .build();
            ticketRepository.save(ticket);
        }

        for (int i = 1; i <= 3; i++) {
            Ticket ticket = Ticket.builder()
                    .flight(flight)
                    .seatNumber("B" + i)
                    .ticketClass(business)
                    .price(new BigDecimal("200.00"))
                    .isAvailable(true)
                    .createdDate(LocalDateTime.now())
                    .build();
            ticketRepository.save(ticket);
        }
    }

    @Override
    public Page<Flight> getCompanyFlights(String companyEmail, Pageable pageable) {
        log.debug("Fetching flights for company email: {}", companyEmail);
        Company company = companyRepository.findByUserEmail(companyEmail)
                .orElseThrow(() -> new IllegalArgumentException("Company not found"));
        return flightRepository.findByCompanyId(company.getId(), pageable);
    }

    @Override
    public Page<Ticket> getFlightTickets(Integer flightId, Pageable pageable) {
        log.debug("Fetching tickets for flight ID: {}", flightId);
        return ticketRepository.findByFlightId(flightId, pageable);
    }

    @Override
    public Page<Booking> getCompanyBookings(String companyEmail, Pageable pageable) {
        log.debug("Fetching bookings for company email: {}", companyEmail);
        Company company = companyRepository.findByUserEmail(companyEmail)
                .orElseThrow(() -> new IllegalArgumentException("Company not found"));
        return bookingRepository.findByTicketFlightCompanyId(company.getId(), pageable);
    }

    @Override
    public void uploadLogo(String companyEmail, MultipartFile file) {
        log.debug("Uploading logo for company email: {}", companyEmail);
        if (file.isEmpty()) {
            throw new IllegalArgumentException("No file uploaded");
        }
        if (!file.getContentType().startsWith("image/")) {
            throw new IllegalArgumentException("File must be an image");
        }

        Company company = companyRepository.findByUserEmail(companyEmail)
                .orElseThrow(() -> new IllegalArgumentException("Company not found"));

        try {
            String fileName = company.getId() + "_" + file.getOriginalFilename();
            Path path = Paths.get(uploadDir + fileName);
            Files.createDirectories(path.getParent());
            Files.write(path, file.getBytes());
            company.setLogo("/logos/" + fileName);
            companyRepository.save(company);
        } catch (IOException e) {
            log.error("Failed to upload logo for {}: {}", companyEmail, e.getMessage());
            throw new IllegalArgumentException("Failed to upload logo: " + e.getMessage());
        }
    }
}