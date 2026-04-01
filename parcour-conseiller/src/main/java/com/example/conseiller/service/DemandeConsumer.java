package com.example.conseiller.service;

import com.example.conseiller.model.Demande;
import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Service;

@Service
public class DemandeConsumer {

    @KafkaListener(topics = "demandes-topic", groupId = "conseiller-group")
    public void consommerDemande(Demande demande) {
        System.out.println("======================================");
        System.out.println("  NOUVELLE DEMANDE REÇUE PAR CONSEILLER ");
        System.out.println("  ID          : " + demande.id());
        System.out.println("  Description : " + demande.description());
        System.out.println("  Statut      : " + demande.statut());
        System.out.println("======================================");
    }
}
