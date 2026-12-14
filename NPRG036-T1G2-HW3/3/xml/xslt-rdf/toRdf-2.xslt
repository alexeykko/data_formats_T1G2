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

    <xsl:template match="Bank">
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; a ex:Bank .&#10;</xsl:text>
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; ex:name "</xsl:text><xsl:value-of select="name"/><xsl:text>"@</xsl:text><xsl:value-of select="name/@xml:lang"/><xsl:text> .&#10;</xsl:text>
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; ex:bank_number "</xsl:text><xsl:value-of select="bank_number"/><xsl:text>"^^xsd:integer .&#10;</xsl:text>
        <xsl:apply-templates select="Branch"/>
        <xsl:text>&#10;</xsl:text>
    </xsl:template>

    <xsl:template match="Branch">
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; a ex:Branch .&#10;</xsl:text>
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; ex:opening_hour "</xsl:text><xsl:value-of select="opening_hour"/><xsl:text>"^^xsd:time .&#10;</xsl:text>
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; ex:closing_hour "</xsl:text><xsl:value-of select="closing_hour"/><xsl:text>"^^xsd:time .&#10;</xsl:text>
        <xsl:text>&lt;</xsl:text><xsl:value-of select="@id"/><xsl:text>&gt; ex:branch_of &lt;</xsl:text><xsl:value-of select="../@id"/><xsl:text>&gt; .&#10;</xsl:text>
    </xsl:template>
</xsl:stylesheet>