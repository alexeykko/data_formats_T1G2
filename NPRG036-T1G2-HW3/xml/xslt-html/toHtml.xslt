<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" indent="yes" doctype-system="about:legacy-compat"/>
    <xsl:template match="/">
        <html>
            <head>
                <title>Clients</title>
                <style>
                    body {
                        margin: 20px;
                    }
                    h1 {
                        color: #121212;
                    }
                    .client {
                        border: 1px solid black; padding: 15px; margin-bottom: 20px; background-color: #f7f7f7
                    }
                    .client h2 {
                        margin-top: 0; color: #1d1d1d;
                    }
                    table {
                        border-collapse: collapse; width: 100%; margin-top: 10px; background-color: white;
                    }
                    th, td {
                        border: 1px solid black; padding: 8px;
                    }
                    th {
                        background-color: #f1a8a8; color: white;
                    }
                </style>
            </head>
            <body>
                <h1>List of clients</h1>
                <xsl:apply-templates select="Clients/Client"/>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="Client">
        <div class="client">
            <h2><xsl:value-of select="first_name"/><xsl:text> </xsl:text><xsl:value-of select="last_name"/></h2>
            <p>Email: <xsl:value-of select="e-mail"/></p>
            <xsl:if test="middle_name">
                <p>Middle Names: 
                    <xsl:for-each select="middle_name">
                        <xsl:value-of select="."/><xsl:if test="position() != last()">, </xsl:if>
                    </xsl:for-each>
                </p>
            </xsl:if>

            <p>Client of banks:
                <xsl:for-each select="client_of"><span class="ref">(<xsl:value-of select="@ref"/>) </span></xsl:for-each>
            </p>

            <xsl:if test="Account">
                <h2>Accounts:</h2>
                <table>
                    <tr>
                        <th>Number</th>
                        <th>Amount</th>
                        <th>Interest rate</th>
                        <th>Bank</th>
                    </tr>
                    <xsl:apply-templates select="Account"/>
                </table>
            </xsl:if>
        </div>
    </xsl:template>

    <xsl:template match="Account">
        <tr>
            <td><xsl:value-of select="number"/></td>
            <td><xsl:value-of select="amount"/></td>
            <td><xsl:value-of select="interest"/></td>
            <td><xsl:value-of select="account_at/@ref"/></td>
        </tr>
    </xsl:template>

</xsl:stylesheet>