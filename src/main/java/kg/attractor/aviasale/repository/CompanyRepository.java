package kg.attractor.aviasale.repository;

import kg.attractor.aviasale.model.Company;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface CompanyRepository extends JpaRepository<Company, Integer> {
    @Query("SELECT c FROM Company c JOIN c.user u WHERE u.email = :email")
    Optional<Company> findByUserEmail(String email);

    boolean existsByName(String name);
}