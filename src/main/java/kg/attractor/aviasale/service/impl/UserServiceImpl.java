package kg.attractor.aviasale.service.impl;

import kg.attractor.aviasale.dto.RegisterDTO;
import kg.attractor.aviasale.model.Role;
import kg.attractor.aviasale.model.User;
import kg.attractor.aviasale.repository.RoleRepository;
import kg.attractor.aviasale.repository.UserRepository;
import kg.attractor.aviasale.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.Collections;

@Service
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final PasswordEncoder passwordEncoder;

    @Autowired
    public UserServiceImpl(UserRepository userRepository, RoleRepository roleRepository, PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public void registerUser(RegisterDTO dto) {
        if (!dto.getPassword().equals(dto.getConfirmPassword())) {
            throw new IllegalArgumentException("Passwords do not match");
        }

        if (userRepository.findByEmail(dto.getEmail()).isPresent()) {
            throw new IllegalArgumentException("Email already exists");
        }

        if (userRepository.findByPhoneNumber(dto.getPhoneNumber()).isPresent()) {
            throw new IllegalArgumentException("Phone number already exists");
        }

        Role userRole = roleRepository.findByRole("USER")
                .orElseThrow(() -> new IllegalStateException("USER role not found. Please ensure roles are initialized."));

        User user = User.builder()
                .name(dto.getName())
                .surname(dto.getSurname())
                .email(dto.getEmail())
                .phoneNumber(dto.getPhoneNumber())
                .password(passwordEncoder.encode(dto.getPassword()))
                .enabled(true)
                .roles(Collections.singleton(userRole))
                .build();

        try {
            userRepository.save(user);
        } catch (Exception e) {
            throw new IllegalStateException("Failed to save user. Please try again.", e);
        }
    }
}