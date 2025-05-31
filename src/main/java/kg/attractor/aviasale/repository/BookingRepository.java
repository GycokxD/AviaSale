package kg.attractor.aviasale.repository;

import kg.attractor.aviasale.model.Booking;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface BookingRepository extends JpaRepository<Booking, Integer> {
    Page<Booking> findByUserId(Integer userId, Pageable pageable);
    Page<Booking> findByTicketFlightCompanyId(Integer companyId, Pageable pageable);

    @Query("SELECT COUNT(b) FROM Booking b WHERE b.ticket.flight.company.id = :companyId AND b.isConfirmed = :isConfirmed")
    long countByTicketFlightCompanyIdAndIsConfirmed(@Param("companyId") Integer companyId, @Param("isConfirmed") boolean isConfirmed);

    @Query("SELECT b FROM Booking b WHERE b.ticket.flight.id = :flightId")
    Page<Booking> findByTicketFlightId(@Param("flightId") Integer flightId, Pageable pageable);
}