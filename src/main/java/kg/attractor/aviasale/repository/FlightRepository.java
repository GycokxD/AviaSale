package kg.attractor.aviasale.repository;

import kg.attractor.aviasale.model.Flight;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface FlightRepository extends JpaRepository<Flight, Integer> {
    Page<Flight> findByCompanyId(Integer companyId, Pageable pageable);
    boolean existsByFlightNumber(String flightNumber);
}