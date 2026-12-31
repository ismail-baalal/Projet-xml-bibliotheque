# Projet XML – Gestion d'une bibliothèque

## Présentation

Ce projet consiste à concevoir un document XML permettant de représenter les informations d'une bibliothèque, notamment les étudiants et les livres qu'ils empruntent.

Il permet de suivre les informations des étudiants, les dates de prêt ainsi que l'état de restitution des livres.

## Objectifs du travail

Le projet comprend les étapes suivantes :

1. Structuration des informations d'une bibliothèque dans un document XML.
2. Définition de la structure du document à l'aide d'une DTD.
3. Exploitation des éléments et des attributs XML.
4. Utilisation de XPath pour sélectionner les données.
5. Transformation du document XML en HTML à l'aide de XSLT.
6. Présentation des informations des étudiants et de leurs emprunts sous forme de tableaux.

## Technologies utilisées

- **XML :** structuration des données.
- **DTD :** définition des règles de structure.
- **XPath :** sélection des éléments et des attributs.
- **XSLT :** transformation du document XML.
- **HTML et CSS :** présentation des résultats.
- **Oxygen XML Editor :** création et transformation des documents.

## Organisation du projet

| Fichier / Dossier | Description |
|---|---|
| `biblio.xml` | Document XML contenant les étudiants et leurs livres |
| `biblio.dtd` | Définition de la structure XML |
| `biblio.xsl` | Feuille de transformation XML vers HTML |
| `resultats/` | Résultat de la transformation |
| `screenshots/` | Capture d'écran du résultat obtenu |

## Résultat obtenu

### Présentation HTML de la bibliothèque

La transformation XSLT permet d'afficher les informations des étudiants, leurs livres empruntés, les dates de prêt ainsi que le nombre de livres rendus et non rendus.

![Résultat HTML de la bibliothèque](screenshots/01-resultat-bibliotheque.png)

## Conclusion

Ce travail a permis de mettre en pratique les technologies XML et XSLT à travers la structuration des données d'une bibliothèque, l'exploitation des informations des étudiants et la génération d'une présentation HTML claire et organisée.