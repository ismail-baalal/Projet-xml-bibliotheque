<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">

        <html>
        <head>
            <meta charset="UTF-8"/>
            <title>Gestion de la bibliothèque</title>

            <style>
                * {
                    box-sizing: border-box;
                }

                body {
                    font-family: Arial, sans-serif;
                    background-color: #f4f1ed;
                    margin: 0;
                    padding: 25px;
                    color: #383432;
                }

                .container {
                    max-width: 1250px;
                    margin: auto;
                }

                h1 {
                    text-align: center;
                    color: #443936;
                    font-size: 27px;
                    margin-bottom: 6px;
                }

                .subtitle {
                    text-align: center;
                    color: #887d76;
                    font-size: 13px;
                    margin-bottom: 25px;
                }

                .students-grid {
                    display: grid;
                    grid-template-columns: repeat(2, minmax(0, 1fr));
                    gap: 20px;
                    align-items: start;
                }

                .student-card {
                    background: white;
                    border: 1px solid #e4dbd4;
                    border-radius: 7px;
                    padding: 18px;
                }

                .student-title {
                    color: #684b43;
                    font-size: 18px;
                    font-weight: bold;
                    border-bottom: 2px solid #b77b62;
                    padding-bottom: 10px;
                    margin-bottom: 14px;
                }

                .student-info {
                    background-color: #f8f5f1;
                    padding: 12px;
                    border-radius: 5px;
                    margin-bottom: 17px;
                    line-height: 1.8;
                    font-size: 12px;
                }

                .student-info strong {
                    color: #684b43;
                }

                table {
                    width: 100%;
                    border-collapse: collapse;
                }

                th {
                    background-color: #443936;
                    color: white;
                    padding: 11px 5px;
                    font-size: 11px;
                }

                td {
                    padding: 11px 5px;
                    text-align: center;
                    font-size: 12px;
                    border-bottom: 1px solid #e9e2dc;
                }

                tr:nth-child(even) {
                    background-color: #f8f5f1;
                }

                .book-title {
                    font-weight: bold;
                    color: #51413d;
                }

                .rendu {
                    color: #42694b;
                    background-color: #e8f1e7;
                    padding: 5px 8px;
                    border-radius: 4px;
                    font-weight: bold;
                    white-space: nowrap;
                }

                .non-rendu {
                    color: #a15c3c;
                    background-color: #f9e9df;
                    padding: 5px 8px;
                    border-radius: 4px;
                    font-weight: bold;
                    white-space: nowrap;
                }

                .summary {
                    display: flex;
                    justify-content: center;
                    gap: 7px;
                    flex-wrap: wrap;
                    margin-top: 16px;
                }

                .summary-item {
                    padding: 8px;
                    border-radius: 4px;
                    font-size: 11px;
                    font-weight: bold;
                }

                .total-books {
                    background-color: #eee8e2;
                    color: #5b4942;
                }

                .total-rendu {
                    background-color: #e8f1e7;
                    color: #42694b;
                }

                .total-non-rendu {
                    background-color: #f9e9df;
                    color: #a15c3c;
                }

                .footer {
                    text-align: center;
                    color: #887d76;
                    margin-top: 24px;
                    padding-top: 15px;
                    border-top: 1px solid #ddd2ca;
                    font-size: 12px;
                }

                @media (max-width: 750px) {
                    .students-grid {
                        grid-template-columns: 1fr;
                    }
                }
            </style>
        </head>

        <body>

            <div class="container">

                <h1>Bibliothèque</h1>

                <p class="subtitle">
                    Gestion des étudiants et suivi des emprunts de livres
                </p>

                <div class="students-grid">

                    <xsl:for-each select="biblio/etudiant">

                        <div class="student-card">

                            <div class="student-title">
                                Étudiant :
                                <xsl:value-of select="@prenom"/>
                                <xsl:text> </xsl:text>
                                <xsl:value-of select="@nom"/>
                            </div>

                            <div class="student-info">

                                <strong>Code :</strong>
                                <xsl:value-of select="@code"/>

                                <br/>

                                <strong>Nom :</strong>
                                <xsl:value-of select="@nom"/>

                                <br/>

                                <strong>Prénom :</strong>
                                <xsl:value-of select="@prenom"/>

                                <br/>

                                <strong>Âge :</strong>
                                <xsl:value-of select="@age"/>
                                ans

                            </div>

                            <table>

                                <tr>
                                    <th>ID</th>
                                    <th>Titre</th>
                                    <th>Date de prêt</th>
                                    <th>Rendu</th>
                                </tr>

                                <xsl:for-each select="livre">

                                    <tr>
                                        <td>
                                            <xsl:value-of select="@id"/>
                                        </td>

                                        <td class="book-title">
                                            <xsl:value-of select="@titre"/>
                                        </td>

                                        <td>
                                            <xsl:value-of select="@datePret"/>
                                        </td>

                                        <td>
                                            <xsl:choose>

                                                <xsl:when test="@rendu='oui'">
                                                    <span class="rendu">Oui</span>
                                                </xsl:when>

                                                <xsl:otherwise>
                                                    <span class="non-rendu">Non</span>
                                                </xsl:otherwise>

                                            </xsl:choose>
                                        </td>
                                    </tr>

                                </xsl:for-each>

                            </table>

                            <div class="summary">

                                <span class="summary-item total-books">
                                    Total :
                                    <xsl:value-of select="count(livre)"/>
                                </span>

                                <span class="summary-item total-rendu">
                                    Rendus :
                                    <xsl:value-of select="count(livre[@rendu='oui'])"/>
                                </span>

                                <span class="summary-item total-non-rendu">
                                    Non rendus :
                                    <xsl:value-of select="count(livre[@rendu='non'])"/>
                                </span>

                            </div>

                        </div>

                    </xsl:for-each>

                </div>

                <div class="footer">
                    Gestion de la bibliothèque – Rapport des emprunts
                    <br/>
                    Nombre total d'étudiants :
                    <xsl:value-of select="count(biblio/etudiant)"/>
                    |
                    Nombre total de livres :
                    <xsl:value-of select="count(biblio/etudiant/livre)"/>
                </div>

            </div>

        </body>
        </html>

    </xsl:template>

</xsl:stylesheet>
