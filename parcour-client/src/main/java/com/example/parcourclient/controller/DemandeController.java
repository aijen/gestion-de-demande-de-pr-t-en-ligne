package com.example.parcourclient.controller;

import com.example.parcourclient.model.Demande;
import com.example.parcourclient.service.DemandeProducer;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.UUID;

@RestController
@RequestMapping("/api/demandes")
public class DemandeController {
    private final DemandeProducer producer;

    public DemandeController(DemandeProducer producer) {
        this.producer = producer;
    }

    @PostMapping
    public ResponseEntity<String> creerDemande(@RequestBody Demande demande) {
        Demande nouvelleDemande = new Demande(
                demande.id() != null ? demande.id() : UUID.randomUUID().toString(),
                demande.description(),
                "EN_COURS"
        );
        producer.envoyerDemande(nouvelleDemande);
        return ResponseEntity.ok("Demande créée avec succès et envoyée à Kafka");
    }
}
