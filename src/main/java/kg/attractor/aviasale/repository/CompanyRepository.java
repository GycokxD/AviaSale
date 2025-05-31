package kg.attractor.aviasale.repository;

import kg.attractor.aviasale.model.Company;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CompanyRepository extends JpaRepository<Company, Integer> {
    boolean existsByName(String name);
    Page<Company> findAll(Pageable pageable);
}