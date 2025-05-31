package kg.attractor.aviasale.repository;

import kg.attractor.aviasale.model.Ticket;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Repository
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

    @Query("SELECT t FROM Ticket t " +
            "JOIN t.flight f " +
            "JOIN f.departureCity dc " +
            "JOIN f.arrivalCity ac " +
            "WHERE t.isAvailable = true " +
            "AND dc.name = :fromCity " +
            "AND ac.name = :toCity " +
            "AND f.departureTime >= :departureStart " +
            "AND f.arrivalTime <= :arrivalEnd")
    Page<Ticket> findAvailableTickets(@Param("fromCity") String fromCity,
                                      @Param("toCity") String toCity,
                                      @Param("departureStart") LocalDateTime departureStart,
                                      @Param("arrivalEnd") LocalDateTime arrivalEnd,
                                      Pageable pageable);
}