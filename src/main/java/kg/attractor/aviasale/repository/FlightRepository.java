package kg.attractor.aviasale.repository;

import kg.attractor.aviasale.model.Flight;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;

@Repository
public interface FlightRepository extends JpaRepository<Flight, Integer> {
    Page<Flight> findByCompanyId(Integer companyId, Pageable pageable);
    boolean existsByFlightNumber(String flightNumber);

    @Query("SELECT f FROM Flight f WHERE f.departureCity.id = :fromCityId AND f.arrivalCity.id = :toCityId " +
            "AND f.departureTime BETWEEN :startDate AND :endDate")
    Page<Flight> findFlightsByCitiesAndDate(
            @Param("fromCityId") Integer fromCityId,
            @Param("toCityId") Integer toCityId,
            @Param("startDate") LocalDateTime startDate,
            @Param("endDate") LocalDateTime endDate,
            Pageable pageable
    );
}