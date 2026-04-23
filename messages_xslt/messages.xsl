<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:template match="/">
        <html>
            <head>
                <meta charset="UTF-8"/>
                <title>Список сообщений</title>
            </head>
            <body>
                <ul>
                    <xsl:apply-templates select="items/item[@parentid='0']"/>
                </ul>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="item">
        <li>
            <b><xsl:value-of select="@author"/></b>
            <xsl:text> пишет: </xsl:text>
            <xsl:value-of select="."/>

            <xsl:if test="/items/item[@parentid = current()/@id]">
                <ul>
                    <xsl:apply-templates select="/items/item[@parentid = current()/@id]"/>
                </ul>
            </xsl:if>
        </li>
    </xsl:template>

</xsl:stylesheet>