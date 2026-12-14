<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="text" encoding="UTF-8"/>
    <xsl:template match="/">
        <xsl:text>@prefix rdfs: &lt;http://www.w3.org/2000/01/rdf-schema#&gt; .&#10;</xsl:text>
        <xsl:text>@prefix rdf: &lt;http://www.w3.org/1999/02/22-rdf-syntax-ns#&gt; .&#10;</xsl:text>
        <xsl:text>@prefix xsd: &lt;http://www.w3.org/2001/XMLSchema#&gt; .&#10;</xsl:text>
        <xsl:text>@prefix foaf: &lt;http://xmlns.com/foaf/0.1/&gt; .&#10;</xsl:text>
        <xsl:text>@prefix ex: &lt;http://example.org/vocabulary/&gt; .&#10;</xsl:text>
        <xsl:text>@prefix ex2: &lt;https://example.org/resource/pages/&gt; .&#10;&#10;</xsl:text>
        <xsl:apply-templates/>
    </xsl:template>

    <xsl:template match="Client">
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; a ex:Client .&#10;</xsl:text>
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; ex:first_name "</xsl:text><xsl:value-of select="first_name"/><xsl:text>"@</xsl:text><xsl:value-of select="first_name/@xml:lang"/><xsl:text> .&#10;</xsl:text>
        <xsl:apply-templates select="middle_name"/>
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; ex:last_name "</xsl:text><xsl:value-of select="last_name"/><xsl:text>"@</xsl:text><xsl:value-of select="last_name/@xml:lang"/><xsl:text> .&#10;</xsl:text>
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; foaf:mbox &lt;mailto:</xsl:text><xsl:value-of select="e-mail"/><xsl:text>&gt; .&#10;</xsl:text>
        <xsl:apply-templates select="client_of"/>
        <xsl:apply-templates select="Account"/>
        <xsl:text>&#10;</xsl:text>
    </xsl:template>

    <xsl:template match="middle_name">
        <xsl:text>&lt;</xsl:text><xsl:value-of select="../@id"/><xsl:text>&gt; ex:middle_name "</xsl:text><xsl:value-of select="."/><xsl:text>"@</xsl:text><xsl:value-of select="@xml:lang"/><xsl:text> .&#10;</xsl:text>
    </xsl:template>

    <xsl:template match="client_of">
        <xsl:text>&lt;</xsl:text><xsl:value-of select="../@id"/><xsl:text>&gt; ex:client_of &lt;</xsl:text><xsl:value-of select="@ref"/><xsl:text>&gt; .&#10;</xsl:text>
    </xsl:template>

    <xsl:template match="Account">
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; a ex:Account .&#10;</xsl:text>
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; ex:number "</xsl:text><xsl:value-of select="number"/><xsl:text>"^^xsd:integer .&#10;</xsl:text>
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; ex:amount "</xsl:text><xsl:value-of select="amount"/><xsl:text>"^^xsd:decimal .&#10;</xsl:text>
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; ex:interest "</xsl:text><xsl:value-of select="interest"/><xsl:text>"^^xsd:decimal .&#10;</xsl:text>
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; ex:account_at &lt;</xsl:text><xsl:value-of select="account_at/@ref"/><xsl:text>&gt; .&#10;</xsl:text>
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; ex:account_of &lt;</xsl:text><xsl:value-of select="../@id"/><xsl:text>&gt; .&#10;</xsl:text>
    </xsl:template>
</xsl:stylesheet>