<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" indent="yes"/>
    
    <xsl:template match="/">
        <html>
            <head>
                <title>Relevé des Crédits</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 20px; }
                    h1 { color: #00552b; }
                    table { border-collapse: collapse; width: 100%; margin-top: 20px; }
                    th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
                    th { background-color: #e6f9e6; }
                    .credit { color: green; font-weight: bold; }
                </style>
            </head>
            <body>
                <h1>Détail des Opérations de type CREDIT</h1>
                <p><strong>RIB :</strong> <xsl:value-of select="releve/@RIB"/></p>
                
                <table>
                    <tr>
                        <th>Type</th>
                        <th>Date</th>
                        <th>Montant</th>
                        <th>Description</th>
                    </tr>
                    <!-- On sélectionne uniquement les opérations avec l'attribut type='CREDIT' -->
                    <xsl:for-each select="releve/operations/operation[@type='CREDIT']">
                        <tr>
                            <td class="credit"><xsl:value-of select="@type"/></td>
                            <td><xsl:value-of select="@date"/></td>
                            <td class="credit"><xsl:value-of select="format-number(@montant, '#,##0.00')"/> DH</td>
                            <td><xsl:value-of select="@description"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
                
            </body>
        </html>
    </xsl:template>
    
</xsl:stylesheet>