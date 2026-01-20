<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:bn="http://tempuri.org/benhnhan.xsd"
    exclude-result-prefixes="bn">

	<xsl:output method="html" indent="yes"/>

	<xsl:template match="/">
		<html>
			<head>
				<style>
					td
					{
					border:2px solid black;
					}
					.noboder
					{
					border:0;
					}
					table{
					width:100%}
					.header
					{
					fort-weight: bold;
					background: red;
					}

				</style>
			</head>
			<body>
				<table>
					<tr class="noborder">
						<td colspan="1">Bệnh Viện Đa Khoa</td>
						<td colspan="4">Danh Sách Bệnh Nhân</td>
					</tr>
					<tr class="noborder">
						<td colspan="2">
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
				<td>Mã BN</td>
				<td>Họ tên</td>
				<td>Ngày nhập viện</td>
				<td>Số ngày điều trị</td>
				<td>Số tiền phải trả</td>
			</tr>
			<xsl:apply-templates select="bn:benhnhan"/>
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
				<xsl:value-of select="bn:ngaynhapvien"/>
			</td>
			<td>
				<xsl:value-of select="bn:ngaydieutri * 150000"/>
			</td>
		</tr>
	</xsl:template>

</xsl:stylesheet>
