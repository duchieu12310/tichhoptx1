<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:dn="http://tempuri.org/dangky.xsd" exclude-result-prefixes="dn"
>
    <xsl:output method="html" indent="yes"/>

    <xsl:template match="/">
		<html>

			<head>
				<meta charset="utf-8"></meta>
				<style>
					body {
					font-family: "Times New Roman", serif;
					margin: 20px;
					}
					h2 {
					text-align: center;
					color: black;
					}
					table {
					border-collapse: collapse;
					width: 100%;
					margin: 10px 0;
					font-size: 14px;
					}
					th, td {
					border: 1px solid black;
					padding: 6px;
					text-align: center;
					}
					th {
					background-color: green;
					color: white;
					}
					.highlight {
					background-color: yellow;
					}
					.title-row {
					font-weight: bold;
					text-align: left;
					padding-left: 15px;
					background-color: #efefef;
					}
					2.'{
					width: 100%;
					}
				</style>
			</head>
				<body>
					<h2>Danh sach nghi</h2>
					<xsl:apply-templates select="dn:dangkynghi/dn:ngaylamviec"/>
				</body>
		
		</html>
    </xsl:template>
	<xsl:template match="dn:ngaylamviec">
		<table>
		<tr>
			<td colspan="4" border="0px">
				Ngay lam viec: <xsl:value-of select="@ngay"/>
			</td>
		</tr>
		<tr>
			<td>stt</td>
			<td>ma nv</td>
			<td>ly do</td>
			<td>don vi</td>
			<td>trang thai</td>
		</tr>
			<xsl:apply-templates select="dn:nhanvien"/>
		</table>
		
	</xsl:template>
	<xsl:template match="dn:nhanvien">
		<tr>
			<td>
				<xsl:value-of select="position()"/>
			</td>
			<td>
				<xsl:value-of select="@manv"/>
			</td>
			<td>
				<xsl:value-of select="dn:lydo"/>
			</td>
			<td>
				<xsl:value-of select="dn:donvi"/>
			</td>
			<xsl:choose>
			<xsl:when test="dn:trangthai='cho phe duyet'">
			<td class="highlight">
				<xsl:value-of select="dn:trangthai"/>
			</td>
			</xsl:when>
				<xsl:otherwise>
					<td>
						<xsl:value-of select="dn:trangthai"/>
					</td>
				</xsl:otherwise>
			</xsl:choose>
		</tr>
	</xsl:template>
</xsl:stylesheet>
