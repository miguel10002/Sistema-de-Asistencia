package com.example.registroasistencia.app.models;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Asistencia {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @JsonFormat(pattern = "dd-MM-yyyy")
    @JsonProperty("fechaIngreso")
    private LocalDate fechaIngreso;

    @Column(name = "ingreso_confirmado")
    @JsonProperty("ingresoConfirmado")
    private Boolean ingresoConfirmado;

    @JsonProperty("salidaConfirmado")
    private Boolean salidaConfirmado;

    @ManyToOne
    @JoinColumn(name = "estudiante_id")
    private Estudiante estudiante;

}
