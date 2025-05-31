package kg.attractor.aviasale.repository;

import kg.attractor.aviasale.model.TicketClass;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface TicketClassRepository extends JpaRepository<TicketClass, Integer> {
    Optional<TicketClass> findByTicketClass(String ticketClass);
}
