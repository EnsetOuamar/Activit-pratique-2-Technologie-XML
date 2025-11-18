<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" indent="yes"/>
    
    <xsl:template match="/">
        <html>
            <head>
                <title>Relevé de Compte</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 20px; }
                    h1, h2 { color: #003366; }
                    table { border-collapse: collapse; width: 100%; margin-top: 20px; }
                    th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
                    th { background-color: #f2f2f2; }
                    .credit { color: green; }
                    .debit { color: red; }
                    .summary { margin-top: 20px; padding: 15px; background-color: #fff; border: 1px solid #cce; }
                </style>
            </head>
            <body>
                <h1>Relevé de Compte Bancaire</h1>
                <p><strong>RIB :</strong> <xsl:value-of select="releve/@RIB"/></p>
                <p><strong>Date du relevé :</strong> <xsl:value-of select="releve/dateReleve"/></p>
                <p><strong>Solde :</strong> <xsl:value-of select="format-number(releve/solde, '#,##0.00')"/> DH</p>
                
                <h2>Détail des Opérations</h2>
                <p>Période du <xsl:value-of select="releve/operations/@dateDebut"/> au <xsl:value-of select="releve/operations/@dateFin"/></p>
                
        
                <div class="summary">
                    <strong>Total des crédits : </strong>
                    <span class="credit">
                        <xsl:value-of select="format-number(sum(releve/operations/operation[@type='CREDIT']/@montant), '#,##0.00')"/> DH
                    </span>
                    <br/>
                    <strong>Total des débits : </strong>
                    <span class="debit">
                        <xsl:value-of select="format-number(sum(releve/operations/operation[@type='DEBIT']/@montant), '#,##0.00')"/> DH
                    </span>
                </div>
                <table>
                    <tr>
                        <th>Type</th>
                        <th>Date</th>
                        <th>Montant</th>
                        <th>Description</th>
                    </tr>
                    <xsl:for-each select="releve/operations/operation">
                        <tr>
                            <td>
                                <xsl:attribute name="class">
                                    <xsl:choose>
                                        <xsl:when test="@type='CREDIT'">credit</xsl:when>
                                        <xsl:otherwise>debit</xsl:otherwise>
                                    </xsl:choose>
                                </xsl:attribute>
                                <xsl:value-of select="@type"/>
                            </td>
                            <td><xsl:value-of select="@date"/></td>
                            <td>
                                <xsl:attribute name="class">
                                    <xsl:choose>
                                        <xsl:when test="@type='CREDIT'">credit</xsl:when>
                                        <xsl:otherwise>debit</xsl:otherwise>
                                    </xsl:choose>
                                </xsl:attribute>
                                <xsl:value-of select="format-number(@montant, '#,##0.00')"/> DH
                            </td>
                            <td><xsl:value-of select="@description"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
            </body>
        </html>
    </xsl:template>
    
</xsl:stylesheet>