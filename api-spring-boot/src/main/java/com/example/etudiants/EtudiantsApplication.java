package com.example.etudiants;

import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;

import java.time.LocalDate;

@SpringBootApplication
public class EtudiantsApplication {

    public static void main(String[] args) {
        SpringApplication.run(EtudiantsApplication.class, args);
    }

    @Bean
    CommandLineRunner initData(EtudiantRepository repository) {
        return args -> {
            if (repository.count() == 0) {
                repository.save(new Etudiant(null, "12345678", "Ahmed Ben Ali", LocalDate.of(2001, 3, 15)));
                repository.save(new Etudiant(null, "23456789", "Sarra Trabelsi", LocalDate.of(2002, 7, 22)));
                repository.save(new Etudiant(null, "34567890", "Mohamed Karim", LocalDate.of(2000, 11, 5)));
                repository.save(new Etudiant(null, "45678901", "Fatma Bouzid", LocalDate.of(2003, 1, 30)));
                repository.save(new Etudiant(null, "56789012", "Yassine Mejri", LocalDate.of(2001, 9, 18)));
                System.out.println("✅ Données initiales insérées avec succès !");
            }
        };
    }
}
