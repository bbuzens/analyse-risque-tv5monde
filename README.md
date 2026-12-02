# Analyse de risque de l'incident TV5Monde

Analyse de risque de la cyberattaque subie par TV5Monde en avril 2015, menée à partir du retour d'expérience présenté par l'ANSSI au SSTIC 2017 : [Retour technique de l'incident de TV5Monde](https://www.sstic.org/2017/presentation/2017_cloture/).

Travail individuel réalisé en septembre 2026 pour le cours d'analyse de risques du Mastère Spécialisé Cybersécurité de CentraleSupélec.

## Démarche

Le système d'information n'est connu que par la conférence. Chaque élément de l'analyse est donc justifié par un extrait horodaté de l'intervention.

1. Retranscrire le flux de valeur métier de la chaîne : production, diffusion, communication.
2. En déduire les biens essentiels et les événements redoutés, avec le critère de sécurité atteint.
3. Reconstituer l'architecture du système d'information et identifier les biens supports.
4. Relever les mesures de sécurité en place et les vulnérabilités exploitées par l'attaquant.
5. Rattacher mesures et vulnérabilités à chaque bien support.

Le vocabulaire (bien essentiel, bien support, événement redouté) est celui de la [base de connaissances EBIOS 2010](https://ssi.univ-lille.fr/fileadmin/user_upload/ssi/documents/EBIOS-2-BasesDeConnaissances-2010-01-25.pdf), retenue par le cours.

## Principaux constats

- L'attaquant est entré par l'accès VPN du prestataire, protégé par une simple authentification par mot de passe.
- Des comptes par défaut jamais changés et des mots de passe consignés dans la documentation lui ont ouvert les équipements.
- L'absence de cloisonnement entre bureautique, serveurs et administration de l'Active Directory lui a permis d'atteindre le contrôleur de domaine puis le réseau de diffusion.
- L'externalisation de l'administration avait réduit la connaissance interne du système et la capacité de réaction.

## Contenu

| Fichier | Rôle |
| --- | --- |
| `risques_tp1.adoc` | L'analyse, en AsciiDoc, avec ses schémas Mermaid |
| `docker-compose.yml` | Serveur Kroki local pour le rendu des schémas |
| `generate_report.sh` | Génération du PDF en local |

## Générer le PDF

Le PDF est produit à chaque push par la CI (onglet Actions, artefact `analyse-risque-tv5monde`). En local :

```bash
gem install asciidoctor-pdf asciidoctor-kroki
./generate_report.sh
```

## Limites

- Les schémas reconstituent l'architecture à partir des seuls propos de la conférence : ils restent incomplets et approximatifs.
- L'analyse s'arrête à l'identification des biens, des mesures et des vulnérabilités. Les scénarios de risque, leur évaluation et le plan de traitement restent à construire, de préférence avec la méthode EBIOS Risk Manager actuelle.
