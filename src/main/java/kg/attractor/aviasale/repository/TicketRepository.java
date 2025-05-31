package kg.attractor.aviasale.repository;

import kg.attractor.aviasale.model.Ticket;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.time.LocalDate;

public interface TicketRepository extends JpaRepository<Ticket, Integer> {

    @Query("SELECT t FROM Ticket t " +
            "WHERE t.flight.departureCity.id = :fromCityId " +
            "AND t.flight.arrivalCity.id = :toCityId " +
            "AND CAST(t.flight.departureTime AS localdate) = :departureDate " +
            "AND t.isAvailable = true")
    Page<Ticket> findAvailableTickets(
            @Param("fromCityId") Integer fromCityId,
            @Param("toCityId") Integer toCityId,
            @Param("departureDate") LocalDate departureDate,
            Pageable pageable
    );

    Page<Ticket> findByFlightId(Integer flightId, Pageable pageable);
}