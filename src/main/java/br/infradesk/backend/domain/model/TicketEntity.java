package br.infradesk.backend.domain.model;

import br.infradesk.backend.domain.enums.PriorityTicket;
import br.infradesk.backend.domain.enums.TicketStatus;
import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "tickets")
public class TicketEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(nullable = false)
    private String title;

    @Column(nullable = false, columnDefinition = "TEXT")
    private String description;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private PriorityTicket priorityTicket;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private TicketStatus ticketStatus;

    @ManyToOne
    private UserEntity user;

    @ManyToOne
    private UserEntity technician;

    @Column(nullable = false)
    private LocalDateTime createdAt;
}
