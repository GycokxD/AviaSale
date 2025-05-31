package kg.attractor.aviasale.service;

import kg.attractor.aviasale.dto.ProfileDTO;
import kg.attractor.aviasale.model.Booking;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface ProfileService {
    ProfileDTO getProfile(String email);

    void updateProfile(String email, ProfileDTO dto);

    Page<Booking> getUserBookings(String email, Pageable pageable);
}
