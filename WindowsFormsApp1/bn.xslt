<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:bn="http://tempuri.org/bn.xsd" exclude-result-prefixes="bn"
>
    <xsl:output method="html" indent="yes"/>

    <xsl:template match="/">
		<html>
			<head>
				<style>
					table {
					border-collapse: collapse;
					width: 100%;
					margin-bottom: 20px; /* cách giữa các bảng */
					}
					td {
					border: 1px solid black;
					padding: 5px;
					width: 20%; /* mỗi ô 20% */
					}
					.no td {
					border: 0;
					font-weight: bold;
					}
					.header {
					font-weight: bold;
					background: red;
					}
				</style>
			</head>
			<body>
				<table>
					<tr class="no">
						<td colspan="1">Bệnh viện đa khoa</td>
						<td colspan="3">Danh sách bệnh nhân</td>
					</tr>
					<tr class="no">
						<td colspan="1">
							Khoa:
							<xsl:value-of select="bn:bvdk/bn:khoa/bn:tenkhoa"/>
						</td>
						<td colspan="3">
							Phòng:
							<xsl:value-of select="bn:bvdk/bn:khoa/bn:phong"/>
						</td>
					</tr>
				</table>
				<xsl:apply-templates select="bn:bvdk/bn:khoa"/>
			</body>
		</html>
    </xsl:template>
	<xsl:template match="bn:khoa">
		<table>
			<tr class="header">
				<td>Ma so bn</td>
				<td>Ho ten</td>
				<td>ngay nhap vien</td>
				<td>so ngay dieu tri</td>
				<td>so tien phai tra</td>
			</tr>
			<xsl:apply-templates select="bn:benhnhan"></xsl:apply-templates>
		</table>
	</xsl:template>
	<xsl:template match="bn:benhnhan">
		<tr>
			<td>
				<xsl:value-of select="@masobn"/>
			</td>
			<td>
				<xsl:value-of select="bn:hoten"/>
			</td>
			<td>
				<xsl:value-of select="bn:ngaynhapvien"/>
			</td>
			<td>
				<xsl:value-of select="bn:ngaydieutri"/>
			</td>
			<td>
				<xsl:value-of select="bn:ngaydieutri *150000"/>
			</td>
		</tr>
	</xsl:template>
</xsl:stylesheet>
