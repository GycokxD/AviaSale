package kg.attractor.aviasale.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SearchCriteria {
    private Integer fromCityId;
    private Integer toCityId;
    private LocalDate departureDate;
    private LocalDate returnDate;
}
