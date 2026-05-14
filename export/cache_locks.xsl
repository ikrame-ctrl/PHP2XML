<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html>
      <head>
        <title>cache_locks</title>
        <style>
          body { font-family: Arial, sans-serif; margin: 20px; }
          table { border-collapse: collapse; width: 100%; margin-top: 20px; }
          th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
          th { background-color: #4CAF50; color: white; }
          tr:nth-child(even) { background-color: #f2f2f2; }
          tr:hover { background-color: #e9f7e9; }
          .error { color: #d9534f; padding: 10px; margin: 10px 0; border: 1px solid #d9534f; }
          .pagination { margin-top: 20px; }
          .pagination a { display: inline-block; padding: 8px 16px; text-decoration: none; border: 1px solid #ddd; margin: 0 4px; }
          .pagination a.active { background-color: #4CAF50; color: white; border: 1px solid #4CAF50; }
          .pagination a:hover:not(.active) { background-color: #ddd; }
        </style>
      </head>
      <body>
        <h1>Table: cache_locks</h1>
        
        <xsl:choose>
          <xsl:when test="cache_locks/record">
            <table>
              <thead>
                <tr>
                  <xsl:for-each select="cache_locks/record[1]/*">
                    <th><xsl:value-of select="local-name()"/></th>
                  </xsl:for-each>
                </tr>
              </thead>
              <tbody>
                <xsl:for-each select="cache_locks/record">
                  <tr>
                    <xsl:for-each select="./*">
                      <td><xsl:value-of select="."/></td>
                    </xsl:for-each>
                  </tr>
                </xsl:for-each>
              </tbody>
            </table>
          </xsl:when>
          <xsl:otherwise>
            <div class="error">Aucune donnée disponible dans cette table.</div>
          </xsl:otherwise>
        </xsl:choose>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>