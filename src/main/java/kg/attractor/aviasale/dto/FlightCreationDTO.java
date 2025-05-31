package kg.attractor.aviasale.dto;

import jakarta.validation.constraints.Future;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.time.LocalDateTime;

@Data
public class FlightCreationDTO {
    @NotBlank(message = "Flight number is required")
    private String flightNumber;

    @NotNull(message = "Departure city is required")
    private Long departureCityId;

    @NotNull(message = "Arrival city is required")
    private Long arrivalCityId;

    @NotNull(message = "Departure time is required")
    @Future(message = "Departure time must be in the future")
    private LocalDateTime departureTime;

    @NotNull(message = "Arrival time is required")
    @Future(message = "Arrival time must be in the future")
    private LocalDateTime arrivalTime;
}