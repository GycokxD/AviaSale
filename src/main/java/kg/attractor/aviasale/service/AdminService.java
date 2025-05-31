package kg.attractor.aviasale.service;

import kg.attractor.aviasale.model.Company;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface AdminService {
    void createCompany(String name, String email, String password, String phoneNumber);

    void toggleCompanyStatus(Integer companyId, boolean freeze);

    Page<Company> getAllCompanies(Pageable pageable);
}
