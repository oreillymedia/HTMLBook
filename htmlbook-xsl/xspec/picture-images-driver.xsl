<xsl:stylesheet version="2.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:exsl="http://exslt.org/common"
                xmlns:h="http://www.w3.org/1999/xhtml"
                exclude-result-prefixes="exsl h">
  <xsl:import href="../epub.xsl"/>

  <!-- Saxon HE needs this test adapter; renderer integration exercises real EXSLT. -->
  <xsl:function name="exsl:node-set">
    <xsl:param name="nodes"/>
    <xsl:sequence select="$nodes"/>
  </xsl:function>

  <!-- Avoid XSpec 0.4's context/call bug while exercising the complete manifest. -->
  <xsl:template match="h:html">
    <xsl:call-template name="opf.manifest"/>
  </xsl:template>

  <xsl:template match="h:html[@data-test-parameters]">
    <xsl:call-template name="opf.manifest">
      <xsl:with-param name="generate.ncx.toc" select="0"/>
      <xsl:with-param name="css.filename" select="'custom.css'"/>
      <xsl:with-param name="generate.cover.html" select="1"/>
      <xsl:with-param name="generate.root.chunk" select="1"/>
    </xsl:call-template>
  </xsl:template>

  <xsl:template match="h:html[@data-test-images]">
    <xsl:call-template name="manifest-images"/>
  </xsl:template>

  <!-- Model a caller whose customized img ID collides with a source-only ID. -->
  <xsl:template match="h:img[@data-test-opf-id]" mode="opf.id">
    <xsl:value-of select="@data-test-opf-id"/>
  </xsl:template>
</xsl:stylesheet>
