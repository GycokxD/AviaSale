package kg.attractor.aviasale.repository;

import kg.attractor.aviasale.model.TicketClass;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface TicketClassRepository extends JpaRepository<TicketClass, Integer> {
    Optional<TicketClass> findByTicketClass(String ticketClass);
}
