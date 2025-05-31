<#macro bookingModal>
    <div class="modal fade" id="bookingModal" tabindex="-1" aria-labelledby="bookingModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="bookingModalLabel">Book Ticket</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p><strong>Price:</strong> $${ticket.price}</p>
                    <p><strong>Flight:</strong> ${ticket.flight.flightNumber} (${ticket.flight.departureCity.name} → ${ticket.flight.arrivalCity.name})</p>
                    <p><strong>Class:</strong> ${ticket.ticketClass.ticketClass}</p>
                    <form action="/book/confirm" method="post">
                        <div class="mb-3">
                            <label for="seatNumber" class="form-label">Select Seat</label>
                            <select id="seatNumber" name="seatNumber" class="form-select" required>
                                <#list availableSeats as seat>
                                    <option value="${seat.seatNumber}" <#if seat.seatNumber == ticket.seatNumber>selected</#if>>${seat.seatNumber}</option>
                                </#list>
                            </select>
                        </div>
                        <input type="hidden" name="ticketId" value="${ticket.id}">
                        <button type="submit" class="btn btn-primary w-100">Confirm Booking</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <script>
        var bookingModal = new bootstrap.Modal(document.getElementById('bookingModal'));
        bookingModal.show();
    </script>
</#macro>