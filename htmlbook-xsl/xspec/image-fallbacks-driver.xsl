<xsl:stylesheet version="2.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:h="http://www.w3.org/1999/xhtml"
                xmlns:exsl="http://exslt.org/common"
                exclude-result-prefixes="h exsl">

  <xsl:import href="../epub.xsl"/>

  <xsl:param name="image.fallbacks.uri"
             select="resolve-uri('fixtures/image-fallbacks.xml', static-base-uri())"/>

  <!-- The bundled Saxon HE does not implement exsl:node-set(). In XSLT 2.0
       temporary trees already are node sets. This adapter is test-only;
       consider exercising real EXSLT behavior in epubrenderer integration tests. -->
  <xsl:function name="exsl:node-set">
    <xsl:param name="tree"/>
    <xsl:sequence select="$tree"/>
  </xsl:function>

  <xsl:template match="h:html">
    <xsl:call-template name="opf.manifest"/>
  </xsl:template>
</xsl:stylesheet>
