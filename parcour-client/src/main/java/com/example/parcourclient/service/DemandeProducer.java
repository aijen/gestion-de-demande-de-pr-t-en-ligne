package com.example.parcourclient.service;

import com.example.parcourclient.model.Demande;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.stereotype.Service;

@Service
public class DemandeProducer {
    private static final String TOPIC = "demandes-topic";
    private final KafkaTemplate<String, Object> kafkaTemplate;

    public DemandeProducer(KafkaTemplate<String, Object> kafkaTemplate) {
        this.kafkaTemplate = kafkaTemplate;
    }

    public void envoyerDemande(Demande demande) {
        kafkaTemplate.send(TOPIC, demande.id(), demande);
        System.out.println("Demande envoyée au topic : " + demande);
    }
}
