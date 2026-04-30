<%@ taglib uri="/WEB-INF/lib/reports_tld.jar" prefix="rw" %> 
<%@ page language="java" import="java.io.*" errorPage="/rwerror.jsp" session="false" %>
<%@ page contentType="text/html;charset=ISO-8859-1" %>
<!--
<rw:report id="report"> 
<rw:objects id="objects">
<?xml version="1.0" encoding="WINDOWS-1252" ?>
<report name="REPORTE_CFI_PAGINADO" DTDVersion="9.0.2.0.10"
 unitOfMeasurement="centimeter">
  <xmlSettings xmlTag="REPORTE_CFI_PAGINADO" xmlPrologType="text">
  <![CDATA[<?xml version="1.0" encoding="&Encoding"?>]]>
  </xmlSettings>
  <reportHtmlEscapes>
    <beforeReportHtmlEscape>
    <![CDATA[<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html dir=&Direction>
<head>
<meta http-equiv="Content-Type"  content="text/html; charset=&Encoding">
</head>
<body bgcolor="#ffffff" leftmargin="200" topmargin="50">]]>
    </beforeReportHtmlEscape>
    <beforePageHtmlEscape>
    <![CDATA[#NULL#]]>
    </beforePageHtmlEscape>
    <afterPageHtmlEscape>
    <![CDATA[<p>&nbsp;</p>
<p>&nbsp;</p>
<p>&nbsp;</p>]]>
    </afterPageHtmlEscape>
    <beforeFormHtmlEscape>
    <![CDATA[<html dir=&Direction>
<body bgcolor="#ffffff">
<form method=post action="_action_">
<input name="hidden_run_parameters" type=hidden value="_hidden_">
<font color=red><!--error--></font>
<center>
<p><table border=0 cellspacing=0 cellpadding=0>
<tr>
<td><input type=submit></td>
<td width=15>
<td><input type=reset></td>
</tr>
</table>
<p><hr><p>
]]>
    </beforeFormHtmlEscape>
    <afterFormHtmlEscape>
    <![CDATA[<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html dir=&Direction>
<head>
<meta http-equiv="Content-Type"  content="text/html; charset=&Encoding">
<TITLE>Oracle HTML Navigator</TITLE>
<SCRIPT type="text/javascript" LANGUAGE = "JavaScript">

var jump_index = 1			// Jump to this page
var num_pages = &TotalPages			// Total number of pages
var basefilename = "&file_name"		// Base file name
var fileext = "&file_ext"		//File extension

/* jumps to "new_page" */
function new_page(form, new_page)
{
	form.reqpage.value = new_page;
	parent.frames[0].location = basefilename + "_" + new_page + "."+fileext;
}

/* go back one page */
function back(form)
{
	/* if we are not in first page */
	if (jump_index > 1)
	{
		jump_index--;
		new_page(form, jump_index);
	}
}

/* go forward one page */
function forward(form)
{
	/* if we are not in last page */
	if (jump_index < num_pages)
	{
		jump_index++;
		new_page(form, jump_index);
	}
}

/* go to first page */
function first(form)
{
	if(jump_index != 1)
	{
		jump_index = 1;
		new_page(form, jump_index);
	}
}

/* go to last page */
function last(form)
{
	if(jump_index != num_pages)
	{
		jump_index = num_pages;
		new_page(form, jump_index);
	}
}

/* go to the user specified page number */
function pagenum(form)
{
	/* sanity check */
	if (form.reqpage.value < 1)
	{
		form.reqpage.value = 1;
	}
	if (form.reqpage.value > num_pages)
	{
		form.reqpage.value = num_pages;
	}
	jump_index = form.reqpage.value;
	new_page(form, jump_index);
}
</SCRIPT>
</HEAD>

<BODY>
<FORM NAME="ThisForm" action="" onSubmit="pagenum(this); return false;">
<center><table><tr>
<td> <INPUT TYPE="button"  VALUE="<< " onClick="first(this.form)">
<td> <INPUT TYPE="button"  VALUE=" < " onClick="back(this.form)">
<td> <INPUT TYPE="button"  VALUE="Page:" onClick="pagenum(this.form)">
<td> <INPUT NAME="reqpage" VALUE="1" SIZE=2>
<td> <INPUT TYPE="button"  VALUE=" > " onClick="forward(this.form)">
<td> <INPUT TYPE="button"  VALUE=" >>" onClick="last(this.form)">
</table></center>
</FORM>
</body></html>]]>
    </afterFormHtmlEscape>
    <pageNavigationHtmlEscape>
    <![CDATA[#NULL#]]>
    </pageNavigationHtmlEscape>
  </reportHtmlEscapes>
  <data>
    <userParameter name="P_DIAS" datatype="character" width="30"
     precision="10" initialValue="2,3,4,5,6,7" defaultWidth="0"
     defaultHeight="0"/>
    <userParameter name="P_DIAS2" datatype="character" width="30"
     precision="10" initialValue="9,11,12,13,14,15" defaultWidth="0"
     defaultHeight="0"/>
    <userParameter name="P_DIAS3" datatype="character" width="30"
     precision="10" initialValue="16,17,18,19,20,21" defaultWidth="0"
     defaultHeight="0"/>
    <userParameter name="P_DIAS4" datatype="character" width="30"
     precision="10" initialValue="24,25,26,27,28,29" defaultWidth="0"
     defaultHeight="0"/>
    <userParameter name="P_COLUMNAS" datatype="character" precision="10"
     initialValue="1111111111111111111" defaultWidth="0" defaultHeight="0"/>
    <userParameter name="P_SQL" datatype="character" width="5000"
     precision="10"
     initialValue="SELECT CODIGO,NOMBRE_PROVINCIA,TO_CHAR(FECHA,&apos;DD&apos;) DIA,TOTAL,FECHA FROM (SELECT PROVINCIAS.CODIGO_PROVINCIA CODIGO,NOMBRE_PROVINCIA,TC.FECHA FECHA,SUM(TC.MONTO) TOTAL FROM DIRECCION.DISTRIBUCION_LE_BNA TC,DIRECCION.PROVINCIAS WHERE PROVINCIAS.CODIGO_PROVINCIA=TC.CODIGO_PROVINCIA AND CODIGO_INDICE IN(SELECT CODIGO_INDICE FROM DIRECCION.INDICES_REPORTES WHERE CODIGO_REPORTE=13) GROUP BY TC.FECHA,PROVINCIAS.CODIGO_PROVINCIA,NOMBRE_PROVINCIA UNION SELECT 100 CODIGO,&apos;SUB-TOTAL I&apos; NOMBRE_PROVINCIA,TC.FECHA FECHA,SUM(TC.MONTO) TOTAL FROM DIRECCION.DISTRIBUCION_LE_BNA TC,DIRECCION.PROVINCIAS WHERE PROVINCIAS.CODIGO_PROVINCIA=TC.CODIGO_PROVINCIA AND CODIGO_INDICE IN(SELECT CODIGO_INDICE FROM DIRECCION.INDICES_REPORTES WHERE CODIGO_REPORTE=13) GROUP BY TC.FECHA UNION SELECT (CASE WHEN CODIGO_DESTINO= 3 THEN 101  WHEN CODIGO_DESTINO=1 THEN 102 END) CODIGO,(CASE WHEN CODIGO_DESTINO= 3 THEN &apos;FONDO A.T.N.&apos;  WHEN CODIGO_DESTINO=1 THEN &apos;SISTEMA SEG.SOC.&apos; END) AS NOMBRE_PROVINCIA, FECHA AS FECHA_PROCESO,SUM(MONTO) AS TOTAL FROM DIRECCION.DISTRIBUCION_IMPUESTOS WHERE CODIGO_REGIMEN=5 AND CODIGO_ORIGEN=13 AND (CODIGO_DESTINO=1 OR CODIGO_DESTINO=3) GROUP BY CODIGO_DESTINO,FECHA UNION SELECT 103 CODIGO,&apos;SUB-TOTAL II&apos; NOMBRE_PROVINCIA, FECHA ,SUM(MONTO) AS TOTAL FROM DIRECCION.DISTRIBUCION_IMPUESTOS WHERE CODIGO_REGIMEN=5 AND CODIGO_ORIGEN=13 AND (CODIGO_DESTINO=1 OR CODIGO_DESTINO=3) GROUP BY CODIGO_DESTINO,FECHA UNION SELECT 103 CODIGO,&apos;SUB-TOTAL II&apos; NOMBRE_PROVINCIA,TC.FECHA FECHA,SUM(TC.MONTO) TOTAL FROM DIRECCION.DISTRIBUCION_LE_BNA TC WHERE  CODIGO_INDICE IN(SELECT CODIGO_INDICE FROM DIRECCION.INDICES_REPORTES WHERE CODIGO_REPORTE=13) GROUP BY TC.FECHA UNION SELECT 104 as CODIGO, &apos;RETENCION EXCEDENTE&apos; NOMBRE_PROVINCIA,FECHA,SUM(MONTO) AS TOTAL FROM DIRECCION.DISTRIBUCION_LE_BNA TC WHERE CODIGO_REGIMEN=5 AND (CODIGO_DESTINO=12) AND CODIGO_ORIGEN=13 GROUP BY FECHA  UNION SELECT 105 CODIGO,&apos;TOTAL&apos; NOMBRE_PROVINCIA, FECHA ,SUM(MONTO) AS TOTAL FROM DIRECCION.DISTRIBUCION_IMPUESTOS WHERE CODIGO_REGIMEN=5 AND CODIGO_ORIGEN=13 AND (CODIGO_DESTINO=1 OR CODIGO_DESTINO=3) GROUP BY CODIGO_DESTINO,FECHA UNION SELECT 105 CODIGO,&apos;TOTAL&apos; NOMBRE_PROVINCIA,TC.FECHA FECHA,SUM(TC.MONTO) TOTAL FROM DIRECCION.DISTRIBUCION_LE_BNA TC WHERE CODIGO_INDICE IN(SELECT CODIGO_INDICE FROM DIRECCION.INDICES_REPORTES WHERE CODIGO_REPORTE=13) GROUP BY TC.FECHA UNION SELECT 105 as CODIGO, &apos;TOTAL&apos; NOMBRE_PROVINCIA,FECHA,SUM(MONTO) AS TOTAL FROM DIRECCION.DISTRIBUCION_LE_BNA TC WHERE CODIGO_REGIMEN=5 AND (CODIGO_DESTINO=12) AND CODIGO_ORIGEN=13 GROUP BY FECHA UNION SELECT 105 CODIGO,&apos;TOTAL&apos; NOMBRE_PROVINCIA,TC.FECHA FECHA,SUM(TC.MONTO) TOTAL FROM DIRECCION.DISTRIBUCION_LE_BNA TC WHERE CODIGO_INDICE IN(SELECT CODIGO_INDICE FROM DIRECCION.INDICES_REPORTES WHERE CODIGO_REPORTE=13) GROUP BY TC.FECHA UNION SELECT 106 CODIGO,&apos;ACUMULADO  Catamarca - T. del Fuego&apos; NOMBRE_PROVINCIA,FECHA,SUM(TOTAL) AS TOTAL FROM (SELECT TC.FECHA FECHA,SUM(TC.MONTO) TOTAL FROM DIRECCION.DISTRIBUCION_LE_BNA TC WHERE CODIGO_DESTINO=11 GROUP BY TC.FECHA) GROUP BY FECHA UNION SELECT 108 CODIGO, &apos;N.B.I. (4% L.EY)&apos; NOMBRE_PROVINCIA,FECHA,SUM(MONTO) AS TOTAL FROM DIRECCION.DISTRIBUCION_LE_BNA WHERE CODIGO_REGIMEN=5 AND (CODIGO_DESTINO=11) AND CODIGO_ORIGEN=13 GROUP BY FECHA UNION SELECT 109 CODIGO,&apos;0.64 % GANANCIAS&apos; AS CODIGO,FECHA ,SUM(MONTO) AS TOTAL FROM DIRECCION.RECAUDACION_DIARIA WHERE RECAUDACION_DIARIA.CODIGO_ORIGEN=2 GROUP BY FECHA) WHERE TO_CHAR(FECHA, &apos;MM&apos;)=01 AND TO_CHAR(FECHA,&apos;YYYY&apos;)=2010"
     defaultWidth="0" defaultHeight="0"/>
    <userParameter name="P_UNIDAD_MONTO" datatype="character" precision="10"
     initialValue="1000000" defaultWidth="0" defaultHeight="0"/>
    <userParameter name="P_TITULO" datatype="character" width="200"
     precision="10"
     initialValue="GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO"
     defaultWidth="0" defaultHeight="0"/>
    <userParameter name="P_PERIODO" datatype="character" width="200"
     precision="10" initialValue="MES DE ENERO DE 2009" defaultWidth="0"
     defaultHeight="0"/>
    <userParameter name="P_CONDICION_INFORME" datatype="character" width="300"
     precision="10" defaultWidth="0" defaultHeight="0"/>
    <userParameter name="P_AUTOR" datatype="character" precision="10"
     initialValue="TRUE" defaultWidth="0" defaultHeight="0"/>
    <userParameter name="P_SUBTITULO" datatype="character" precision="10"
     initialValue="TRUE" defaultWidth="0" defaultHeight="0"/>
    <userParameter name="P_SUPERIOR" datatype="character" precision="10"
     initialValue="TRUE" defaultWidth="0" defaultHeight="0"/>
    <userParameter name="P_INFERIOR" datatype="character" precision="10"
     initialValue="TRUE" defaultWidth="0" defaultHeight="0"/>
    <dataSource name="Q_1">
      <select canParse="no">
      <![CDATA[SELECT SUM(MONTO/&P_UNIDAD_MONTO) AS MONTO,CODIGO, DIA,COL_SEMANA,NOMBRE_PROVINCIA FROM(
SELECT SUM(CASE WHEN DIA=NRO_DIA THEN TOTAL ELSE 0 END) AS MONTO,CODIGO, NOMBRE_PROVINCIA,
TO_CHAR((CASE WHEN (COL_SEMANA=1 OR COL_SEMANA=3 OR COL_SEMANA=6 OR COL_SEMANA=9) THEN 
TO_CHAR(CASE WHEN NRO_DIA<10 THEN (' ' ||NRO_DIA) ELSE TO_CHAR(NRO_DIA) END)  
WHEN COL_SEMANA=2 THEN 'I SEMANA'
ELSE '' END))  AS DIA,
COL_SEMANA FROM (&P_SQL),
(SELECT DISTINCT NRO_DIA,1 AS COL_SEMANA FROM DIRECCION.BNA_DIAS_LABORALES WHERE
NRO_DIA IN (&P_DIAS) AND SUBSTR(:P_COLUMNAS,1,1)=1
UNION
SELECT DISTINCT NRO_DIA,2 AS COL_SEMANA FROM DIRECCION.BNA_DIAS_LABORALES WHERE
NRO_DIA IN (&P_DIAS) AND SUBSTR(:P_COLUMNAS,2,1)=1)
GROUP BY CODIGO,NOMBRE_PROVINCIA,NRO_DIA,COL_SEMANA)
GROUP BY CODIGO,NOMBRE_PROVINCIA,DIA,COL_SEMANA]]>
      </select>
      <displayInfo x="3.09563" y="2.06375" width="1.77788" height="0.50788"/>
      <group name="G_2">
        <displayInfo x="2.87827" y="4.47663" width="4.40376" height="1.52797"
        />
        <dataItem name="CODIGO" oracleDatatype="number" columnOrder="26"
         width="22" defaultWidth="20000" defaultHeight="10000"
         columnFlags="33" defaultLabel="Codigo">
          <dataDescriptor expression="CODIGO" descriptiveExpression="CODIGO"
           order="2" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="NOMBRE_PROVINCIA" datatype="vchar2" columnOrder="29"
         width="200" defaultWidth="100000" defaultHeight="10000"
         columnFlags="33" defaultLabel="Nombre Provincia">
          <dataDescriptor expression="NOMBRE_PROVINCIA"
           descriptiveExpression="NOMBRE_PROVINCIA" order="5" width="200"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
      <group name="G_1">
        <displayInfo x="3.31484" y="7.90959" width="3.53064" height="1.52797"
        />
        <dataItem name="COL_SEMANA" oracleDatatype="number" columnOrder="28"
         width="2" defaultWidth="20000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col Semana">
          <dataDescriptor expression="COL_SEMANA"
           descriptiveExpression="COL_SEMANA" order="4"
           oracleDatatype="number" width="2" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="DIA" datatype="vchar2" columnOrder="27" width="41"
         defaultWidth="20000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Dia">
          <dataDescriptor expression="DIA" descriptiveExpression="DIA"
           order="3" width="41"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
      <group name="G_MONTO">
        <displayInfo x="3.68319" y="11.34256" width="2.79394" height="1.09389"
        />
        <dataItem name="MONTO" oracleDatatype="number" columnOrder="25"
         width="22" defaultWidth="90000" defaultHeight="10000"
         columnFlags="32" defaultLabel="Monto" breakOrder="none">
          <dataDescriptor expression="MONTO" descriptiveExpression="MONTO"
           order="1" oracleDatatype="number" width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <dataSource name="Q_2">
      <select canParse="no">
      <![CDATA[SELECT SUM(MONTO/&P_UNIDAD_MONTO) AS MONTO,CODIGO, DIA,COL_SEMANA,NOMBRE_PROVINCIA FROM(
SELECT SUM(CASE WHEN DIA=NRO_DIA THEN TOTAL ELSE 0 END) AS MONTO,CODIGO, NOMBRE_PROVINCIA,
TO_CHAR((CASE WHEN (COL_SEMANA=1 OR COL_SEMANA=3 OR COL_SEMANA=6 OR COL_SEMANA=9) THEN 
TO_CHAR(CASE WHEN NRO_DIA<10 THEN (' ' ||NRO_DIA) ELSE TO_CHAR(NRO_DIA) END)  
WHEN COL_SEMANA=4 THEN 'II SEMANA'
WHEN COL_SEMANA=5 THEN 'ACUMULADO'
ELSE '' END))  AS DIA,
COL_SEMANA FROM (&P_SQL),
(SELECT DISTINCT NRO_DIA,3 AS COL_SEMANA FROM DIRECCION.BNA_DIAS_LABORALES WHERE
NRO_DIA IN (&P_DIAS2) AND SUBSTR(:P_COLUMNAS,3,1)=1
UNION
SELECT DISTINCT NRO_DIA,4 AS COL_SEMANA FROM DIRECCION.BNA_DIAS_LABORALES WHERE
NRO_DIA IN (&P_DIAS2) AND SUBSTR(:P_COLUMNAS,4,1)=1
UNION
SELECT DISTINCT NRO_DIA,5 AS COL_SEMANA FROM DIRECCION.BNA_DIAS_LABORALES WHERE
NRO_DIA<=ANY(&P_DIAS2) AND SUBSTR(:P_COLUMNAS,5,1)=1)
GROUP BY CODIGO,NOMBRE_PROVINCIA,NRO_DIA,COL_SEMANA)
GROUP BY CODIGO,NOMBRE_PROVINCIA,DIA,COL_SEMANA]]>
      </select>
      <displayInfo x="11.50938" y="2.27552" width="1.77788" height="0.50788"/>
      <group name="G_5">
        <displayInfo x="9.67817" y="4.23850" width="4.56251" height="1.52797"
        />
        <dataItem name="CODIGO1" oracleDatatype="number" columnOrder="31"
         width="22" defaultWidth="20000" defaultHeight="10000"
         columnFlags="33" defaultLabel="Codigo1">
          <dataDescriptor expression="CODIGO" descriptiveExpression="CODIGO"
           order="2" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="NOMBRE_PROVINCIA1" datatype="vchar2" columnOrder="34"
         width="200" defaultWidth="100000" defaultHeight="10000"
         columnFlags="33" defaultLabel="Nombre Provincia1">
          <dataDescriptor expression="NOMBRE_PROVINCIA"
           descriptiveExpression="NOMBRE_PROVINCIA" order="5" width="200"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
      <group name="G_3">
        <displayInfo x="10.11473" y="7.67147" width="3.68939" height="1.52797"
        />
        <dataItem name="COL_SEMANA1" oracleDatatype="number" columnOrder="33"
         width="2" defaultWidth="20000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col Semana1">
          <dataDescriptor expression="COL_SEMANA"
           descriptiveExpression="COL_SEMANA" order="4"
           oracleDatatype="number" width="2" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="DIA1" datatype="vchar2" columnOrder="32" width="41"
         defaultWidth="100000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Dia1">
          <dataDescriptor expression="DIA" descriptiveExpression="DIA"
           order="3" width="41"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
      <group name="G_MONTO1">
        <displayInfo x="11.62069" y="10.97235" width="2.79394"
         height="1.09389"/>
        <dataItem name="MONTO1" oracleDatatype="number" columnOrder="30"
         width="22" defaultWidth="90000" defaultHeight="10000"
         columnFlags="32" defaultLabel="Monto1" breakOrder="none">
          <dataDescriptor expression="MONTO" descriptiveExpression="MONTO"
           order="1" oracleDatatype="number" width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <dataSource name="Q_3">
      <select canParse="no">
      <![CDATA[SELECT SUM(MONTO/&P_UNIDAD_MONTO) AS MONTO,CODIGO, DIA,COL_SEMANA,NOMBRE_PROVINCIA FROM(
SELECT SUM(CASE WHEN DIA=NRO_DIA THEN TOTAL ELSE 0 END) AS MONTO,CODIGO, NOMBRE_PROVINCIA,
TO_CHAR((CASE WHEN (COL_SEMANA=1 OR COL_SEMANA=3 OR COL_SEMANA=6 OR COL_SEMANA=9) THEN 
TO_CHAR(CASE WHEN NRO_DIA<10 THEN (' ' ||NRO_DIA) ELSE TO_CHAR(NRO_DIA) END)  
WHEN COL_SEMANA=7 THEN 'III SEMANA'
WHEN COL_SEMANA=8 THEN 'ACUMULADO'
ELSE '' END))  AS DIA,
COL_SEMANA FROM (&P_SQL),
(SELECT DISTINCT NRO_DIA,6 AS COL_SEMANA FROM DIRECCION.BNA_DIAS_LABORALES WHERE
NRO_DIA IN (&P_DIAS3) AND SUBSTR(:P_COLUMNAS,6,1)=1
UNION
SELECT DISTINCT NRO_DIA,7 AS COL_SEMANA FROM DIRECCION.BNA_DIAS_LABORALES WHERE
NRO_DIA IN (&P_DIAS3) AND SUBSTR(:P_COLUMNAS,7,1)=1
UNION
SELECT DISTINCT NRO_DIA,8 AS COL_SEMANA FROM DIRECCION.BNA_DIAS_LABORALES WHERE
NRO_DIA<=ANY(&P_DIAS3) AND SUBSTR(:P_COLUMNAS,8,1)=1)
GROUP BY CODIGO,NOMBRE_PROVINCIA,NRO_DIA,COL_SEMANA)
GROUP BY CODIGO,NOMBRE_PROVINCIA,DIA,COL_SEMANA]]>
      </select>
      <displayInfo x="17.46250" y="2.24885" width="1.77788" height="0.50788"/>
      <group name="G_8">
        <displayInfo x="16.61015" y="4.29121" width="4.56251" height="1.52797"
        />
        <dataItem name="CODIGO2" oracleDatatype="number" columnOrder="36"
         width="22" defaultWidth="20000" defaultHeight="10000"
         columnFlags="33" defaultLabel="Codigo2">
          <dataDescriptor expression="CODIGO" descriptiveExpression="CODIGO"
           order="2" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="NOMBRE_PROVINCIA2" datatype="vchar2" columnOrder="39"
         width="200" defaultWidth="100000" defaultHeight="10000"
         columnFlags="33" defaultLabel="Nombre Provincia2">
          <dataDescriptor expression="NOMBRE_PROVINCIA"
           descriptiveExpression="NOMBRE_PROVINCIA" order="5" width="200"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
      <group name="G_6">
        <displayInfo x="17.04671" y="7.72418" width="3.68939" height="1.52797"
        />
        <dataItem name="COL_SEMANA2" oracleDatatype="number" columnOrder="38"
         width="2" defaultWidth="20000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col Semana2">
          <dataDescriptor expression="COL_SEMANA"
           descriptiveExpression="COL_SEMANA" order="4"
           oracleDatatype="number" width="2" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="DIA2" datatype="vchar2" columnOrder="37" width="41"
         defaultWidth="100000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Dia2">
          <dataDescriptor expression="DIA" descriptiveExpression="DIA"
           order="3" width="41"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
      <group name="G_MONTO2">
        <displayInfo x="18.31454" y="11.28985" width="2.79394"
         height="1.09389"/>
        <dataItem name="MONTO2" oracleDatatype="number" columnOrder="35"
         width="22" defaultWidth="90000" defaultHeight="10000"
         columnFlags="32" defaultLabel="Monto2" breakOrder="none">
          <dataDescriptor expression="MONTO" descriptiveExpression="MONTO"
           order="1" oracleDatatype="number" width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <dataSource name="Q_4">
      <select canParse="no">
      <![CDATA[SELECT SUM(MONTO/&P_UNIDAD_MONTO) AS MONTO,CODIGO, DIA,COL_SEMANA,NOMBRE_PROVINCIA FROM(
SELECT SUM(CASE WHEN DIA=NRO_DIA THEN TOTAL ELSE 0 END) AS MONTO,CODIGO, NOMBRE_PROVINCIA,
TO_CHAR((CASE WHEN (COL_SEMANA=1 OR COL_SEMANA=3 OR COL_SEMANA=6 OR COL_SEMANA=9) THEN 
TO_CHAR(CASE WHEN NRO_DIA<10 THEN (' ' ||NRO_DIA) ELSE TO_CHAR(NRO_DIA) END)  
WHEN COL_SEMANA=10 THEN 'IV SEMANA'
WHEN COL_SEMANA=11 THEN 'TOTAL'
ELSE '' END))  AS DIA,
COL_SEMANA FROM (&P_SQL),
(SELECT DISTINCT NRO_DIA,9 AS COL_SEMANA FROM DIRECCION.BNA_DIAS_LABORALES WHERE
NRO_DIA IN (&P_DIAS4) AND SUBSTR(:P_COLUMNAS,9,1)=1
UNION
SELECT DISTINCT NRO_DIA,10 AS COL_SEMANA FROM DIRECCION.BNA_DIAS_LABORALES WHERE
NRO_DIA IN (&P_DIAS4) AND SUBSTR(:P_COLUMNAS,10,1)=1
UNION
SELECT DISTINCT NRO_DIA,11 AS COL_SEMANA FROM DIRECCION.BNA_DIAS_LABORALES WHERE
NRO_DIA<=ANY(&P_DIAS4) AND SUBSTR(:P_COLUMNAS,11,1)=1)
GROUP BY CODIGO,NOMBRE_PROVINCIA,NRO_DIA,COL_SEMANA)
GROUP BY CODIGO,NOMBRE_PROVINCIA,DIA,COL_SEMANA]]>
      </select>
      <displayInfo x="23.81250" y="2.24885" width="1.77788" height="0.50788"/>
      <group name="G_11">
        <displayInfo x="23.62150" y="4.18579" width="4.56251" height="1.52797"
        />
        <dataItem name="CODIGO3" oracleDatatype="number" columnOrder="41"
         width="22" defaultWidth="20000" defaultHeight="10000"
         columnFlags="33" defaultLabel="Codigo3">
          <dataDescriptor expression="CODIGO" descriptiveExpression="CODIGO"
           order="2" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="NOMBRE_PROVINCIA3" datatype="vchar2" columnOrder="44"
         width="200" defaultWidth="100000" defaultHeight="10000"
         columnFlags="33" defaultLabel="Nombre Provincia3">
          <dataDescriptor expression="NOMBRE_PROVINCIA"
           descriptiveExpression="NOMBRE_PROVINCIA" order="5" width="200"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
      <group name="G_9">
        <displayInfo x="24.05807" y="7.61876" width="3.68939" height="1.52797"
        />
        <dataItem name="COL_SEMANA3" oracleDatatype="number" columnOrder="43"
         width="2" defaultWidth="20000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col Semana3">
          <dataDescriptor expression="COL_SEMANA"
           descriptiveExpression="COL_SEMANA" order="4"
           oracleDatatype="number" width="2" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="DIA3" datatype="vchar2" columnOrder="42" width="41"
         defaultWidth="100000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Dia3">
          <dataDescriptor expression="DIA" descriptiveExpression="DIA"
           order="3" width="41"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
      <group name="G_MONTO3">
        <displayInfo x="24.50579" y="11.05173" width="2.79394"
         height="1.09389"/>
        <dataItem name="MONTO3" oracleDatatype="number" columnOrder="40"
         width="22" defaultWidth="90000" defaultHeight="10000"
         columnFlags="32" defaultLabel="Monto3" breakOrder="none">
          <dataDescriptor expression="MONTO" descriptiveExpression="MONTO"
           order="1" oracleDatatype="number" width="22" precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <dataSource name="Q_5">
      <select>
      <![CDATA[SELECT DISTINCT 1 AS REPETICION_FRAME FROM DUAL]]>
      </select>
      <displayInfo x="31.88240" y="2.24885" width="1.77788" height="0.50788"/>
      <group name="G_REPETICION_FRAME">
        <displayInfo x="30.64898" y="4.02673" width="4.24501" height="1.09389"
        />
        <dataItem name="REPETICION_FRAME" oracleDatatype="number"
         columnOrder="45" width="2" defaultWidth="90000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Repeticion Frame">
          <dataDescriptor expression="1"
           descriptiveExpression="REPETICION_FRAME" order="1" width="2"
           precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <crossProduct name="G_4">
      <displayInfo x="2.11646" y="3.71481" width="5.92739" height="6.30287"/>
      <dimension>
        <group name="G_2"/>
      </dimension>
      <dimension>
        <group name="G_1"/>
      </dimension>
      <summary name="SumMONTOPerCODIGO" source="MONTO" function="sum"
       width="22" precision="38" reset="G_2" compute="report"
       defaultWidth="90000" defaultHeight="10000" columnFlags="552"
       defaultLabel="Total:" productOrder="G_2">
        <displayInfo x="0.00000" y="0.00000" width="0.00000" height="0.00000"
        />
      </summary>
      <summary name="SumMONTOPerCOL_SEMANA" source="MONTO" function="sum"
       width="22" precision="38" reset="G_1" compute="report"
       defaultWidth="90000" defaultHeight="10000" columnFlags="552"
       defaultLabel="Total:" productOrder="G_1">
        <displayInfo x="0.00000" y="0.00000" width="0.00000" height="0.00000"
        />
      </summary>
    </crossProduct>
    <crossProduct name="G_7">
      <displayInfo x="8.91635" y="3.47669" width="6.08614" height="6.30287"/>
      <dimension>
        <group name="G_5"/>
      </dimension>
      <dimension>
        <group name="G_3"/>
      </dimension>
      <summary name="SumMONTO1PerCODIGO1" source="MONTO1" function="sum"
       width="22" precision="38" reset="G_5" compute="report"
       defaultWidth="90000" defaultHeight="10000" columnFlags="552"
       defaultLabel="Total:" productOrder="G_5">
        <displayInfo x="0.00000" y="0.00000" width="0.00000" height="0.00000"
        />
      </summary>
      <summary name="SumMONTO1PerCOL_SEMANA1" source="MONTO1" function="sum"
       width="22" precision="38" reset="G_3" compute="report"
       defaultWidth="90000" defaultHeight="10000" columnFlags="552"
       defaultLabel="Total:" productOrder="G_3">
        <displayInfo x="0.00000" y="0.00000" width="0.00000" height="0.00000"
        />
      </summary>
    </crossProduct>
    <crossProduct name="G_10">
      <displayInfo x="15.84833" y="3.52940" width="6.08614" height="6.30287"/>
      <dimension>
        <group name="G_8"/>
      </dimension>
      <dimension>
        <group name="G_6"/>
      </dimension>
      <summary name="SumMONTO2PerCODIGO2" source="MONTO2" function="sum"
       width="22" precision="38" reset="G_8" compute="report"
       defaultWidth="90000" defaultHeight="10000" columnFlags="552"
       defaultLabel="Total:" productOrder="G_8">
        <displayInfo x="0.00000" y="0.00000" width="0.00000" height="0.00000"
        />
      </summary>
      <summary name="SumMONTO2PerCOL_SEMANA2" source="MONTO2" function="sum"
       width="22" precision="38" reset="G_6" compute="report"
       defaultWidth="90000" defaultHeight="10000" columnFlags="552"
       defaultLabel="Total:" productOrder="G_6">
        <displayInfo x="0.00000" y="0.00000" width="0.00000" height="0.00000"
        />
      </summary>
    </crossProduct>
    <crossProduct name="G_13">
      <displayInfo x="22.85969" y="3.42398" width="6.08614" height="6.30287"/>
      <dimension>
        <group name="G_11"/>
      </dimension>
      <dimension>
        <group name="G_9"/>
      </dimension>
      <summary name="SumMONTO3PerCODIGO3" source="MONTO3" function="sum"
       width="22" precision="38" reset="G_11" compute="report"
       defaultWidth="90000" defaultHeight="10000" columnFlags="552"
       defaultLabel="Total:" productOrder="G_11">
        <displayInfo x="0.00000" y="0.00000" width="0.00000" height="0.00000"
        />
      </summary>
      <summary name="SumMONTO3PerCOL_SEMANA3" source="MONTO3" function="sum"
       width="22" precision="38" reset="G_9" compute="report"
       defaultWidth="90000" defaultHeight="10000" columnFlags="552"
       defaultLabel="Total:" productOrder="G_9">
        <displayInfo x="0.00000" y="0.00000" width="0.00000" height="0.00000"
        />
      </summary>
    </crossProduct>
    <summary name="SumMONTOPerReport" source="MONTO" function="sum" width="22"
     precision="38" reset="report" compute="report" defaultWidth="90000"
     defaultHeight="10000" columnFlags="552" defaultLabel="Total:">
      <displayInfo x="0.00000" y="0.00000" width="2.03181" height="0.50788"/>
    </summary>
    <summary name="SumMONTO1PerReport" source="MONTO1" function="sum"
     width="22" precision="38" reset="report" compute="report"
     defaultWidth="90000" defaultHeight="10000" columnFlags="552"
     defaultLabel="Total:">
      <displayInfo x="2.03181" y="0.00000" width="2.03181" height="0.50788"/>
    </summary>
    <summary name="SumMONTO2PerReport" source="MONTO2" function="sum"
     width="22" precision="38" reset="report" compute="report"
     defaultWidth="90000" defaultHeight="10000" columnFlags="552"
     defaultLabel="Total:">
      <displayInfo x="4.06363" y="0.00000" width="2.03181" height="0.50788"/>
    </summary>
    <summary name="SumMONTO3PerReport" source="MONTO3" function="sum"
     width="22" precision="38" reset="report" compute="report"
     defaultWidth="90000" defaultHeight="10000" columnFlags="552"
     defaultLabel="Total:">
      <displayInfo x="6.09544" y="0.00000" width="2.03181" height="0.50788"/>
    </summary>
    <formula name="DEVOLVER_UNIDAD_MONTO"
     source="devolver_unidad_montoformula" datatype="character" width="50"
     precision="10" defaultWidth="0" defaultHeight="0" columnFlags="16"
     breakOrder="none">
      <displayInfo x="8.25500" y="0.02667" width="2.03181" height="0.50788"/>
    </formula>
  </data>
  <layout>
  <section name="header" width="21.59000" height="27.94000">
    <body width="19.05000" height="22.86000">
      <location x="1.27000" y="2.54000"/>
    </body>
  </section>
  <section name="trailer" width="21.59000" height="27.94000">
    <body width="19.05000" height="22.86000">
      <location x="1.27000" y="2.54000"/>
    </body>
  </section>
  <section name="main" width="20.99996" height="28.99978"
   orientation="landscape">
    <body width="20.93764" height="25.43566">
      <location x="0.00000" y="2.06437"/>
      <frame name="M_1">
        <geometryInfo x="0.06263" y="0.06294" width="20.74974"
         height="25.31194"/>
        <generalLayout verticalElasticity="variable"
         horizontalElasticity="variable"/>
        <advancedLayout printObjectOnPage="firstPage"
         basePrintingOn="anchoringObject"/>
        <visualSettings hideLeftBorder="yes" hideRightBorder="yes"/>
        <field name="F_COL_SEMANA" source="COL_SEMANA" visible="no"
         minWidowLines="1" spacing="0" alignment="center">
          <font face="Arial" size="8" textColor="TextColor"/>
          <geometryInfo x="11.59123" y="0.12588" width="2.14188"
           height="0.44090"/>
          <generalLayout verticalElasticity="expand"/>
          <visualSettings hideLeftBorder="yes" hideRightBorder="yes"
           hideTopBorder="yes" hideBottomBorder="yes"/>
        </field>
        <field name="F_CODIGO" source="CODIGO" visible="no" minWidowLines="1"
         spacing="0" alignment="center">
          <font face="Arial" size="7" bold="yes"/>
          <geometryInfo x="6.87245" y="0.69329" width="4.78203"
           height="0.44090"/>
          <generalLayout verticalElasticity="expand"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
          <visualSettings lineForegroundColor="gray64" hideTopBorder="yes"
           hideBottomBorder="yes"/>
        </field>
        <rectangle name="B_11">
          <geometryInfo x="0.18759" y="0.12588" width="20.56247"
           height="1.00800"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
          <points>
            <point x="0.18759" y="0.12588"/>
            <point x="20.56247" y="1.00800"/>
          </points>
        </rectangle>
        <frame name="M_G_4_GRPFR">
          <geometryInfo x="6.74067" y="0.12588" width="7.05538"
           height="1.01482"/>
          <generalLayout pageBreakAfter="yes" verticalElasticity="variable"
           horizontalElasticity="variable"/>
          <advancedLayout>
            <anchor parentObjectName="B_11" parentEdgeType="top"
             parentEdgePercent="49" childEdgePercent="50"/>
          </advancedLayout>
          <visualSettings fillPattern="transparent" linePattern="solid"
           hideLeftBorder="yes" hideRightBorder="yes" hideTopBorder="yes"
           hideBottomBorder="yes"/>
          <repeatingFrame name="R_G_2" source="G_2" printDirection="down"
           minWidowRecords="1" columnMode="no">
            <geometryInfo x="6.74067" y="0.56679" width="7.05538"
             height="0.56710"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CODIGO NOT LIKE &apos;100&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   borderPattern="solid" borderForegroundColor="white"/>
                <cond name="first" column="CODIGO" exception="10"
                 lowValue="100" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <visualSettings fillPattern="transparent"
             lineForegroundColor="gray64" hideTopBorder="yes"
             hideBottomBorder="yes"/>
            <line name="B_20" arrow="none" stretchWithFrame="R_G_2">
              <geometryInfo x="0.00000" y="13.73312" width="0.00000"
               height="0.00000"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="0.00000" y="13.73312"/>
                <point x="0.00000" y="13.73312"/>
              </points>
            </line>
            <rectangle name="B_3">
              <geometryInfo x="6.86656" y="0.63004" width="4.72467"
               height="0.50385"/>
              <advancedLayout formatTrigger="b_3formattrigger"/>
              <visualSettings fillPattern="transparent"
               fillBackgroundColor="r100g100b75" linePattern="solid"
               hideLeftBorder="yes"/>
              <points>
                <point x="6.86656" y="0.63004"/>
                <point x="4.72467" y="0.50385"/>
              </points>
            </rectangle>
            <rectangle name="B_1">
              <geometryInfo x="6.74067" y="0.56710" width="4.91350"
               height="0.56679"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="b_1formattrigger"/>
              <visualSettings fillPattern="transparent" hideLeftBorder="yes"
               hideRightBorder="yes" hideTopBorder="yes"
               hideBottomBorder="yes"/>
              <points>
                <point x="6.74067" y="0.56710"/>
                <point x="4.91350" y="0.56679"/>
              </points>
            </rectangle>
            <line name="B_18" arrow="none">
              <geometryInfo x="6.74067" y="0.63004" width="4.91350"
               height="0.00000"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="b_18formattrigger"/>
              <visualSettings fillBackgroundColor="black" linePattern="solid"
               hideLeftBorder="yes" hideRightBorder="yes"/>
              <points>
                <point x="11.65417" y="0.63004"/>
                <point x="6.74067" y="0.63004"/>
              </points>
            </line>
            <field name="F_NOMBRE_PROVINCIA" source="NOMBRE_PROVINCIA"
             minWidowLines="1" spacing="0" alignment="start">
              <font face="Arial" size="7" bold="yes"/>
              <geometryInfo x="6.86656" y="0.69298" width="4.78761"
               height="0.44090"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException
                   label="(:NOMBRE_PROVINCIA LIKE &apos;TOTAL&apos;)">
                    <font face="Arial" size="8" bold="yes"/>
                    <formatVisualSettings fillPattern="solid"
                     fillForegroundColor="r75g100b75" borderPattern="solid"
                     borderForegroundColor="gray80"/>
                  <cond name="first" column="NOMBRE_PROVINCIA" exception="9"
                   lowValue="TOTAL" conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="f_nombre_provinciaformattrigge"/>
              <visualSettings fillPattern="transparent" hideLeftBorder="yes"
               hideTopBorder="yes" hideBottomBorder="yes"/>
            </field>
            <line name="B_5" arrow="none">
              <geometryInfo x="6.74067" y="1.13388" width="4.91350"
               height="0.00000"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="b_5formattrigger"/>
              <visualSettings fillBackgroundColor="r100g100b75"
               linePattern="solid"/>
              <points>
                <point x="11.65417" y="1.13388"/>
                <point x="6.74067" y="1.13388"/>
              </points>
            </line>
            <line name="B_6" arrow="none">
              <geometryInfo x="6.74067" y="0.56710" width="0.00000"
               height="0.56679"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="b_6formattrigger"/>
              <visualSettings fillBackgroundColor="r100g100b75"
               linePattern="solid" hideLeftBorder="yes" hideRightBorder="yes"/>
              <points>
                <point x="6.74067" y="0.56710"/>
                <point x="6.74067" y="1.13388"/>
              </points>
            </line>
          </repeatingFrame>
          <repeatingFrame name="R_G_1" source="G_1" printDirection="across"
           maxRecordsPerPage="0" minWidowRecords="1" columnMode="no">
            <geometryInfo x="11.65417" y="0.12588" width="2.14188"
             height="1.00800"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand"/>
            <visualSettings fillBackgroundColor="TableHeading"
             hideLeftBorder="yes" hideRightBorder="yes" hideTopBorder="yes"
             hideBottomBorder="yes"/>
            <field name="F_DIA" source="DIA" minWidowLines="1" spacing="0"
             alignment="center">
              <font face="Arial" size="8" bold="yes"/>
              <geometryInfo x="11.65448" y="0.12588" width="2.14157"
               height="0.44059"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException label="(:DIA LIKE &apos;I SEMANA&apos;)">
                    <font face="Arial" size="8" bold="yes"/>
                    <formatVisualSettings fillPattern="solid"
                     fillForegroundColor="r100g100b75" borderPattern="solid"
                     borderForegroundColor="gray80"/>
                  <cond name="first" column="DIA" exception="9"
                   lowValue="I SEMANA" conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout formatTrigger="f_diaformattrigger"/>
              <visualSettings fillPattern="transparent" linePattern="solid"/>
            </field>
            <repeatingFrame name="R_G_MONTO" source="G_MONTO"
             printDirection="down" minWidowRecords="1" columnMode="no">
              <geometryInfo x="11.65417" y="0.56710" width="2.14188"
               height="0.56679"/>
              <generalLayout verticalElasticity="expand"/>
              <advancedLayout formatTrigger="r_g_montoformattrigger"/>
              <visualSettings fillBackgroundColor="TableCell"
               hideLeftBorder="yes" hideRightBorder="yes" hideTopBorder="yes"
               hideBottomBorder="yes"/>
              <field name="F_MONTO" source="MONTO" minWidowLines="1"
               formatMask="NNNGNNNGNNNGNN0D00" spacing="0" alignment="end">
                <font face="Arial" size="7" bold="yes"/>
                <geometryInfo x="11.65417" y="0.69329" width="2.07894"
                 height="0.44059"/>
                <generalLayout verticalElasticity="expand">
                  <conditionalFormat>
                    <formatException
                     label="((:CODIGO LIKE &apos;100&apos;) and (:COL_SEMANA LIKE &apos;2&apos;)) "
                      >
                      <font face="Arial" size="8" bold="yes"/>
                      <formatVisualSettings fillPattern="solid"
                       fillForegroundColor="r100g100b75" borderPattern="solid"
                       borderForegroundColor="gray96"/>
                    <cond name="first" column="CODIGO" exception="9"
                     lowValue="100" conjunction="1"/>
                    </formatException>
                    <formatException label="(:CODIGO LIKE &apos;100&apos;)">
                      <font face="Arial" size="8" bold="yes"/>
                      <formatVisualSettings fillPattern="transparent"
                       borderPattern="solid"/>
                    <cond name="first" column="CODIGO" exception="9"
                     lowValue="100" conjunction="1"/>
                    </formatException>
                    <formatException
                     label="(:CODIGO NOT LIKE &apos;100&apos;)">
                      <font face="Arial" size="8"/>
                      <formatVisualSettings fillPattern="transparent"
                       borderPattern="solid" borderForegroundColor="white"/>
                    <cond name="first" column="CODIGO" exception="10"
                     lowValue="100" conjunction="1"/>
                    </formatException>
                  </conditionalFormat>
                </generalLayout>
                <advancedLayout formatTrigger="f_montoformattrigger"/>
                <visualSettings fillPattern="transparent"
                 lineForegroundColor="white" hideLeftBorder="yes"
                 hideRightBorder="yes" hideTopBorder="yes"/>
              </field>
              <line name="B_12" arrow="none" stretchWithFrame="R_G_MONTO">
                <geometryInfo x="11.65417" y="1.13388" width="2.14188"
                 height="0.00000"/>
                <advancedLayout printObjectOnPage="allPage"
                 basePrintingOn="enclosingObject"
                 formatTrigger="b_12formattrigger"/>
                <visualSettings fillBackgroundColor="r100g100b75"
                 linePattern="solid"/>
                <points>
                  <point x="11.65417" y="1.13388"/>
                  <point x="13.79606" y="1.13388"/>
                </points>
              </line>
              <line name="B_10" arrow="none" stretchWithFrame="R_G_MONTO">
                <geometryInfo x="11.65417" y="0.56679" width="0.00000"
                 height="0.56710"/>
                <advancedLayout formatTrigger="b_10formattrigger"/>
                <visualSettings linePattern="solid"/>
                <points>
                  <point x="11.65417" y="1.13388"/>
                  <point x="11.65417" y="0.56679"/>
                </points>
              </line>
              <line name="B_4" arrow="none" stretchWithFrame="R_G_MONTO">
                <geometryInfo x="13.79606" y="0.56710" width="0.00000"
                 height="0.56679"/>
                <advancedLayout formatTrigger="b_4formattrigger"/>
                <visualSettings linePattern="solid"/>
                <points>
                  <point x="13.79606" y="0.56710"/>
                  <point x="13.79606" y="1.13388"/>
                </points>
              </line>
            </repeatingFrame>
            <line name="B_25" arrow="none">
              <geometryInfo x="13.79606" y="0.12588" width="0.00000"
               height="0.44121"/>
              <visualSettings fillPattern="transparent" linePattern="solid"
               hideRightBorder="yes"/>
              <points>
                <point x="13.79606" y="0.12588"/>
                <point x="13.79606" y="0.56710"/>
              </points>
            </line>
          </repeatingFrame>
          <line name="B_23" arrow="none" stretchWithFrame="M_G_4_GRPFR">
            <geometryInfo x="11.65417" y="0.56710" width="2.14188"
             height="0.00000"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_23formattrigger"/>
            <visualSettings fillBackgroundColor="black" linePattern="solid"/>
            <points>
              <point x="11.65417" y="0.56710"/>
              <point x="13.79606" y="0.56710"/>
            </points>
          </line>
          <text name="B_7" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.74067" y="0.12588" width="4.91350"
             height="0.44121"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject" formatTrigger="b_7formattrigger"
            />
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="r100g100b75" linePattern="solid"
             hideTopBorder="yes"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[P A R T I C I P E S]]>
              </string>
            </textSegment>
          </text>
          <line name="B_17" arrow="none" stretchWithFrame="M_G_4_GRPFR">
            <geometryInfo x="6.74067" y="0.56710" width="4.91350"
             height="0.00000"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_17formattrigger"/>
            <visualSettings fillBackgroundColor="black" linePattern="solid"/>
            <points>
              <point x="11.65417" y="0.56710"/>
              <point x="6.74067" y="0.56710"/>
            </points>
          </line>
          <text name="B_24" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.74346" y="0.12867" width="4.91350"
             height="0.44121"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_24formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             hideTopBorder="yes"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes" italic="yes"/>
              <string>
              <![CDATA[PROVINCIAS]]>
              </string>
            </textSegment>
          </text>
          <line name="B_19" arrow="none">
            <geometryInfo x="6.74067" y="0.12588" width="0.00000"
             height="0.44121"/>
            <advancedLayout formatTrigger="b_19formattrigger"/>
            <visualSettings fillBackgroundColor="r100g100b75"
             linePattern="solid"/>
            <points>
              <point x="6.74067" y="0.12588"/>
              <point x="6.74067" y="0.56710"/>
            </points>
          </line>
          <line name="B_29" arrow="none" stretchWithFrame="M_G_4_GRPFR">
            <geometryInfo x="6.74067" y="0.12619" width="7.05538"
             height="0.00000"/>
            <advancedLayout formatTrigger="b_29formattrigger"/>
            <visualSettings fillBackgroundColor="r100g100b75"
             linePattern="solid" hideLeftBorder="yes" hideRightBorder="yes"
             hideTopBorder="yes"/>
            <points>
              <point x="6.74067" y="0.12619"/>
              <point x="13.79606" y="0.12619"/>
            </points>
          </line>
        </frame>
        <field name="F_CODIGO1" source="CODIGO1" visible="no"
         minWidowLines="1" spacing="0" alignment="center">
          <font face="helvetica" size="10" bold="yes" textColor="TextColor"/>
          <geometryInfo x="6.86656" y="1.88950" width="5.19131"
           height="0.56772"/>
          <generalLayout verticalElasticity="expand"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
          <visualSettings lineForegroundColor="gray64" hideTopBorder="yes"
           hideBottomBorder="yes"/>
        </field>
        <rectangle name="B_32">
          <geometryInfo x="0.18759" y="1.44890" width="20.49983"
           height="1.11373"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
          <points>
            <point x="0.18759" y="1.44890"/>
            <point x="20.49983" y="1.11373"/>
          </points>
        </rectangle>
        <frame name="M_G_7_GRPFR">
          <geometryInfo x="6.74067" y="1.44890" width="7.03771"
           height="1.00800"/>
          <generalLayout pageBreakAfter="yes" verticalElasticity="variable"
           horizontalElasticity="variable">
            <conditionalFormat>
              <formatException
               label="((:CODIGO1 LIKE &apos;109&apos;) or (:CODIGO1 LIKE &apos;118&apos;)) "
                >
                <font face="Courier New" size="12"/>
                <formatVisualSettings fillPattern="transparent"
                 borderPattern="solid" borderForegroundColor="white"/>
              <cond name="first" column="CODIGO1" exception="9" lowValue="109"
               conjunction="2"/>
              </formatException>
            </conditionalFormat>
          </generalLayout>
          <advancedLayout>
            <anchor parentObjectName="B_32" parentEdgeType="top"
             parentEdgePercent="49" childEdgePercent="50"/>
          </advancedLayout>
          <visualSettings fillPattern="transparent" hideLeftBorder="yes"
           hideTopBorder="yes" hideBottomBorder="yes"/>
          <repeatingFrame name="R_G_5" source="G_5" printDirection="down"
           minWidowRecords="1" columnMode="no">
            <geometryInfo x="6.74067" y="1.88981" width="7.03771"
             height="0.56710"/>
            <generalLayout verticalElasticity="expand"/>
            <advancedLayout formatTrigger="r_g_5formattrigger"/>
            <visualSettings hideLeftBorder="yes" hideRightBorder="yes"
             hideTopBorder="yes" hideBottomBorder="yes"/>
            <line name="B_35" arrow="none">
              <geometryInfo x="6.74346" y="1.88981" width="0.00000"
               height="0.56679"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="anchoringObject"
               formatTrigger="b_35formattrigger"/>
              <visualSettings fillBackgroundColor="r100g100b75"
               linePattern="solid" hideLeftBorder="yes" hideRightBorder="yes"/>
              <points>
                <point x="6.74346" y="1.88981"/>
                <point x="6.74346" y="2.45659"/>
              </points>
            </line>
            <line name="B_37" arrow="none" stretchWithFrame="R_G_5">
              <geometryInfo x="0.00000" y="13.73312" width="0.00000"
               height="0.00000"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="b_37formattrigger"/>
              <visualSettings fillBackgroundColor="black" linePattern="solid"/>
              <points>
                <point x="0.00000" y="13.73312"/>
                <point x="0.00000" y="13.73312"/>
              </points>
            </line>
            <line name="B_40" arrow="none" stretchWithFrame="R_G_5">
              <geometryInfo x="0.00000" y="13.73312" width="0.00000"
               height="0.00000"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="b_40formattrigger"/>
              <visualSettings fillBackgroundColor="r100g100b75"
               linePattern="solid" hideLeftBorder="yes" hideTopBorder="yes"/>
              <points>
                <point x="0.00000" y="13.73312"/>
                <point x="0.00000" y="13.73312"/>
              </points>
            </line>
            <line name="B_31" arrow="none" stretchWithFrame="R_G_5">
              <geometryInfo x="4.78761" y="2.14188" width="0.00000"
               height="0.00000"/>
              <advancedLayout formatTrigger="b_31formattrigger"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="4.78761" y="2.14188"/>
                <point x="4.78761" y="2.14188"/>
              </points>
            </line>
            <line name="B_14" arrow="none">
              <geometryInfo x="6.86656" y="1.88981" width="4.78761"
               height="0.00000"/>
              <advancedLayout formatTrigger="b_14formattrigger"/>
              <visualSettings linePattern="solid" hideLeftBorder="yes"
               hideRightBorder="yes"/>
              <points>
                <point x="6.86656" y="1.88981"/>
                <point x="11.65417" y="1.88981"/>
              </points>
            </line>
            <line name="B_38" arrow="none">
              <geometryInfo x="6.86656" y="1.88981" width="4.78761"
               height="0.00000"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"/>
              <visualSettings linePattern="solid"/>
              <points>
                <point x="11.65417" y="1.88981"/>
                <point x="6.86656" y="1.88981"/>
              </points>
            </line>
            <rectangle name="B_66">
              <geometryInfo x="6.74067" y="1.95678" width="4.91629"
               height="0.50012"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="b_66formattrigger"/>
              <visualSettings fillPattern="transparent"
               fillBackgroundColor="r100g100b75" linePattern="solid"
               hideLeftBorder="yes" hideRightBorder="yes" hideTopBorder="yes"
               hideBottomBorder="yes"/>
              <points>
                <point x="6.74067" y="1.95678"/>
                <point x="4.91629" y="0.50012"/>
              </points>
            </rectangle>
            <field name="F_NOMBRE_PROVINCIA1" source="NOMBRE_PROVINCIA1"
             minWidowLines="1" spacing="0" alignment="start">
              <font face="Arial" size="7" bold="yes"/>
              <geometryInfo x="6.86656" y="2.01569" width="4.78761"
               height="0.44090"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException
                   label="(:NOMBRE_PROVINCIA1 LIKE &apos;TOTAL&apos;)">
                    <font face="Arial" size="8" bold="yes"/>
                    <formatVisualSettings fillPattern="solid"
                     fillForegroundColor="r75g100b75" borderPattern="solid"
                     borderForegroundColor="gray80"/>
                  <cond name="first" column="NOMBRE_PROVINCIA1" exception="9"
                   lowValue="TOTAL" conjunction="1"/>
                  </formatException>
                  <formatException label="(:CODIGO1 NOT LIKE &apos;100&apos;)"
                    >
                    <font face="Arial" size="8"/>
                    <formatVisualSettings fillPattern="transparent"
                     borderPattern="solid" borderForegroundColor="white"/>
                  <cond name="first" column="CODIGO1" exception="10"
                   lowValue="100" conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="f_nombre_provincia1formattrigg"/>
              <visualSettings fillPattern="transparent"
               lineForegroundColor="gray64" hideRightBorder="yes"/>
            </field>
            <line name="B_41" arrow="none">
              <geometryInfo x="6.74067" y="2.45690" width="4.91350"
               height="0.00000"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="b_41formattrigger"/>
              <visualSettings fillBackgroundColor="r100g100b75"
               linePattern="solid"/>
              <points>
                <point x="6.74067" y="2.45690"/>
                <point x="11.65417" y="2.45690"/>
              </points>
            </line>
            <line name="B_33" arrow="none">
              <geometryInfo x="6.74067" y="1.95461" width="4.91350"
               height="0.00000"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="b_33formattrigger"/>
              <visualSettings fillBackgroundColor="black" linePattern="solid"
               hideLeftBorder="yes" hideRightBorder="yes"/>
              <points>
                <point x="11.65417" y="1.95461"/>
                <point x="6.74067" y="1.95461"/>
              </points>
            </line>
            <line name="B_34" arrow="none">
              <geometryInfo x="6.74346" y="1.88981" width="0.00000"
               height="0.56710"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="b_34formattrigger"/>
              <visualSettings fillBackgroundColor="r100g100b75"
               linePattern="solid" hideLeftBorder="yes" hideRightBorder="yes"/>
              <points>
                <point x="6.74346" y="1.88981"/>
                <point x="6.74346" y="2.45690"/>
              </points>
            </line>
          </repeatingFrame>
          <repeatingFrame name="R_G_3" source="G_3" printDirection="across"
           minWidowRecords="1" columnMode="no">
            <geometryInfo x="11.65417" y="1.44890" width="2.12421"
             height="1.00800"/>
            <generalLayout pageBreakAfter="yes" verticalElasticity="expand"
             horizontalElasticity="expand"/>
            <advancedLayout formatTrigger="r_g_3formattrigger"/>
            <visualSettings hideLeftBorder="yes" hideTopBorder="yes"
             hideBottomBorder="yes"/>
            <field name="F_COL_SEMANA1" source="COL_SEMANA1" visible="no"
             minWidowLines="1" spacing="0" alignment="center">
              <font face="helvetica" size="10" bold="yes"
               textColor="TextColor"/>
              <geometryInfo x="11.65417" y="1.44890" width="2.12421"
               height="0.44090"/>
              <generalLayout verticalElasticity="expand"/>
              <visualSettings lineForegroundColor="gray64" hideTopBorder="yes"
               hideBottomBorder="yes"/>
            </field>
            <field name="F_DIA1" source="DIA1" minWidowLines="1" spacing="0"
             alignment="center">
              <font face="Arial" size="8" bold="yes"/>
              <geometryInfo x="11.65417" y="1.44890" width="2.12421"
               height="0.44090"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException label="(:COL_SEMANA1 LIKE &apos;4&apos;)">
                    <font face="Arial" size="8" bold="yes"/>
                    <formatVisualSettings fillPattern="solid"
                     fillForegroundColor="r100g100b75" borderPattern="solid"
                     borderForegroundColor="gray64"/>
                  <cond name="first" column="COL_SEMANA1" exception="9"
                   lowValue="4" conjunction="1"/>
                  </formatException>
                  <formatException label="(:COL_SEMANA1 LIKE &apos;5&apos;)">
                    <font face="Arial" size="8" bold="yes"/>
                    <formatVisualSettings fillPattern="solid"
                     fillForegroundColor="r75g100b75" borderPattern="solid"
                     borderForegroundColor="gray64"/>
                  <cond name="first" column="COL_SEMANA1" exception="9"
                   lowValue="5" conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout formatTrigger="f_dia1formattrigger"/>
              <visualSettings fillPattern="transparent" linePattern="solid"/>
            </field>
            <repeatingFrame name="R_G_MONTO1" source="G_MONTO1"
             printDirection="down" minWidowRecords="1" columnMode="no">
              <geometryInfo x="11.65417" y="1.88981" width="2.12421"
               height="0.56710"/>
              <generalLayout verticalElasticity="expand"/>
              <advancedLayout formatTrigger="r_g_monto1formattrigger"/>
              <visualSettings fillBackgroundColor="TableCell"
               hideLeftBorder="yes" hideTopBorder="yes" hideBottomBorder="yes"/>
              <field name="F_MONTO1" source="MONTO1" minWidowLines="1"
               formatMask="NNNGNNNGNNNGNN0D0" spacing="0" alignment="end">
                <font face="Arial" size="7" bold="yes"/>
                <geometryInfo x="11.65417" y="2.01538" width="2.06127"
                 height="0.44152"/>
                <generalLayout verticalElasticity="expand">
                  <conditionalFormat>
                    <formatException
                     label="((:COL_SEMANA1 LIKE &apos;4&apos;) or (:COL_SEMANA1 LIKE &apos;5&apos;)) "
                      >
                      <font face="Arial" size="8" bold="yes"/>
                      <formatVisualSettings fillPattern="transparent"
                       borderPattern="solid" borderForegroundColor="gray64"/>
                    <cond name="first" column="COL_SEMANA1" exception="9"
                     lowValue="4" conjunction="2"/>
                    </formatException>
                    <formatException
                     label="((:CODIGO1 LIKE &apos;100&apos;) and (:COL_SEMANA1 LIKE &apos;4&apos;)) "
                      >
                      <font face="Arial" size="8"/>
                      <formatVisualSettings fillPattern="solid"
                       fillForegroundColor="r100g100b75" borderPattern="solid"
                       borderForegroundColor="gray64"/>
                    <cond name="first" column="CODIGO1" exception="9"
                     lowValue="100" conjunction="1"/>
                    </formatException>
                    <formatException
                     label="((:CODIGO1 LIKE &apos;100&apos;) and (:COL_SEMANA1 LIKE &apos;5&apos;)) "
                      >
                      <font face="Arial" size="8"/>
                      <formatVisualSettings fillPattern="solid"
                       fillForegroundColor="r75g100b75" borderPattern="solid"
                       borderForegroundColor="gray64"/>
                    <cond name="first" column="CODIGO1" exception="9"
                     lowValue="100" conjunction="1"/>
                    </formatException>
                    <formatException
                     label="((:CODIGO1 LIKE &apos;100&apos;) and (:COL_SEMANA1 LIKE &apos;3&apos;)) "
                      >
                      <font face="Arial" size="8" bold="yes"/>
                      <formatVisualSettings fillPattern="transparent"
                       borderPattern="solid" borderForegroundColor="gray64"/>
                    <cond name="first" column="CODIGO1" exception="9"
                     lowValue="100" conjunction="1"/>
                    </formatException>
                  </conditionalFormat>
                </generalLayout>
                <advancedLayout formatTrigger="f_monto1formattrigger"/>
                <visualSettings fillPattern="transparent" hideLeftBorder="yes"
                 hideRightBorder="yes"/>
              </field>
              <line name="B_16" arrow="none" stretchWithFrame="R_G_MONTO1">
                <geometryInfo x="11.65417" y="2.45690" width="2.12421"
                 height="0.00000"/>
                <advancedLayout printObjectOnPage="allPage"
                 basePrintingOn="enclosingObject"
                 formatTrigger="b_16formattrigger"/>
                <visualSettings linePattern="solid"/>
                <points>
                  <point x="11.65417" y="2.45690"/>
                  <point x="13.77838" y="2.45690"/>
                </points>
              </line>
              <line name="B_53" arrow="none" stretchWithFrame="R_G_MONTO1">
                <geometryInfo x="11.65417" y="1.88981" width="0.00000"
                 height="0.56710"/>
                <advancedLayout printObjectOnPage="allPage"
                 basePrintingOn="anchoringObject"
                 formatTrigger="b_53formattrigger"/>
                <visualSettings linePattern="solid" hideLeftBorder="yes"
                 hideRightBorder="yes" hideTopBorder="yes"
                 hideBottomBorder="yes"/>
                <points>
                  <point x="11.65417" y="1.88981"/>
                  <point x="11.65417" y="2.45690"/>
                </points>
              </line>
              <line name="B_51" arrow="none" stretchWithFrame="R_G_MONTO1">
                <geometryInfo x="13.77838" y="1.88981" width="0.00000"
                 height="0.56710"/>
                <advancedLayout printObjectOnPage="allPage"
                 basePrintingOn="enclosingObject"
                 formatTrigger="b_51formattrigger"/>
                <visualSettings linePattern="solid"/>
                <points>
                  <point x="13.77838" y="1.88981"/>
                  <point x="13.77838" y="2.45690"/>
                </points>
              </line>
              <line name="B_63" arrow="none" stretchWithFrame="R_G_MONTO1">
                <geometryInfo x="11.65417" y="2.45690" width="2.07894"
                 height="0.00000"/>
                <advancedLayout printObjectOnPage="allPage"
                 basePrintingOn="anchoringObject"
                 formatTrigger="b_63formattrigger"/>
                <visualSettings fillBackgroundColor="r100g100b75"
                 linePattern="solid" hideTopBorder="yes"/>
                <points>
                  <point x="11.65417" y="2.45690"/>
                  <point x="13.73312" y="2.45690"/>
                </points>
              </line>
            </repeatingFrame>
          </repeatingFrame>
          <text name="B_22" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.74067" y="1.44890" width="4.91350"
             height="0.44090"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_22formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="r100g100b75" linePattern="solid"
             hideTopBorder="yes"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[P A R T I C I P E S]]>
              </string>
            </textSegment>
          </text>
          <line name="B_13" arrow="none" stretchWithFrame="M_G_7_GRPFR">
            <geometryInfo x="6.86656" y="1.88981" width="6.91183"
             height="0.00000"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_13formattrigger"/>
            <visualSettings linePattern="solid" hideLeftBorder="yes"
             hideRightBorder="yes"/>
            <points>
              <point x="6.86656" y="1.88981"/>
              <point x="13.77838" y="1.88981"/>
            </points>
          </line>
          <text name="B_75" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.74346" y="1.45169" width="4.91350"
             height="0.44090"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_75formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             hideTopBorder="yes"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes" italic="yes"/>
              <string>
              <![CDATA[PROVINCIAS]]>
              </string>
            </textSegment>
          </text>
          <line name="B_36" arrow="none">
            <geometryInfo x="6.74346" y="1.44890" width="0.00000"
             height="0.44090"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_36formattrigger"/>
            <visualSettings fillBackgroundColor="r100g100b75"
             linePattern="solid"/>
            <points>
              <point x="6.74346" y="1.44890"/>
              <point x="6.74346" y="1.88981"/>
            </points>
          </line>
          <line name="B_39" arrow="none" stretchWithFrame="M_G_7_GRPFR">
            <geometryInfo x="6.74067" y="1.45076" width="7.03771"
             height="0.00000"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_39formattrigger"/>
            <visualSettings fillBackgroundColor="r100g100b75"
             linePattern="solid" hideLeftBorder="yes" hideRightBorder="yes"
             hideTopBorder="yes"/>
            <points>
              <point x="6.74067" y="1.45076"/>
              <point x="13.77838" y="1.45076"/>
            </points>
          </line>
        </frame>
        <rectangle name="B_30">
          <geometryInfo x="0.12495" y="2.74991" width="20.56247"
           height="1.02970"/>
          <generalLayout pageBreakAfter="yes"/>
          <advancedLayout printObjectOnPage="firstPage"
           basePrintingOn="enclosingObject"/>
          <visualSettings linePattern="solid"/>
          <points>
            <point x="0.12495" y="2.74991"/>
            <point x="20.56247" y="1.02970"/>
          </points>
        </rectangle>
        <frame name="M_G_10_GRPFR">
          <geometryInfo x="6.86656" y="2.77192" width="6.91183"
           height="1.00769"/>
          <generalLayout pageBreakAfter="yes" verticalElasticity="expand"
           horizontalElasticity="variable">
            <conditionalFormat>
              <formatException label="(:CODIGO2 LIKE &apos;118&apos;)">
                <font face="Courier New" size="12"/>
                <formatVisualSettings borderPattern="solid"
                 borderForegroundColor="white"/>
              <cond name="first" column="CODIGO2" exception="9" lowValue="118"
               conjunction="1"/>
              </formatException>
            </conditionalFormat>
          </generalLayout>
          <advancedLayout>
            <anchor parentObjectName="B_30" parentEdgeType="top"
             parentEdgePercent="40" childEdgePercent="50"/>
          </advancedLayout>
          <visualSettings linePattern="solid" hideLeftBorder="yes"
           hideRightBorder="yes" hideTopBorder="yes" hideBottomBorder="yes"/>
          <repeatingFrame name="R_G_6" source="G_6" printDirection="across"
           maxRecordsPerPage="44" minWidowRecords="1" columnMode="no">
            <geometryInfo x="11.65417" y="2.77192" width="2.12421"
             height="1.00769"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="variable"/>
            <visualSettings fillPattern="transparent" hideLeftBorder="yes"
             hideRightBorder="yes" hideTopBorder="yes" hideBottomBorder="yes"/>
            <field name="F_DIA2" source="DIA2" minWidowLines="1" spacing="0"
             alignment="center">
              <font face="Arial" size="8" bold="yes"/>
              <geometryInfo x="11.65417" y="2.77192" width="2.12421"
               height="0.43966"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException label="(:COL_SEMANA2 LIKE &apos;7&apos;)">
                    <font face="Arial" size="8" bold="yes"/>
                    <formatVisualSettings fillPattern="solid"
                     fillForegroundColor="r100g100b75" borderPattern="solid"
                     borderForegroundColor="gray64"/>
                  <cond name="first" column="COL_SEMANA2" exception="9"
                   lowValue="7" conjunction="1"/>
                  </formatException>
                  <formatException label="(:COL_SEMANA2 LIKE &apos;8&apos;)">
                    <font face="Arial" size="8" bold="yes"/>
                    <formatVisualSettings fillPattern="solid"
                     fillForegroundColor="r75g100b75" borderPattern="solid"
                     borderForegroundColor="gray64"/>
                  <cond name="first" column="COL_SEMANA2" exception="9"
                   lowValue="8" conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout formatTrigger="f_dia2formattrigger"/>
              <visualSettings fillPattern="transparent" linePattern="solid"/>
            </field>
            <repeatingFrame name="R_G_MONTO2" source="G_MONTO2"
             printDirection="down" minWidowRecords="1" columnMode="no">
              <geometryInfo x="11.65417" y="3.21159" width="2.12421"
               height="0.56803"/>
              <generalLayout verticalElasticity="expand"/>
              <advancedLayout formatTrigger="r_g_monto2formattrigger"/>
              <visualSettings fillBackgroundColor="TableCell"
               hideLeftBorder="yes" hideRightBorder="yes" hideTopBorder="yes"/>
              <field name="F_MONTO2" source="MONTO2" minWidowLines="1"
               formatMask="NNNGNNNGNNNGNN0D0" spacing="0" alignment="end">
                <font face="Arial" size="7" bold="yes"/>
                <geometryInfo x="11.65417" y="3.33747" width="2.06127"
                 height="0.44214"/>
                <generalLayout verticalElasticity="expand">
                  <conditionalFormat>
                    <formatException
                     label="((:CODIGO2 LIKE &apos;100&apos;) and (:COL_SEMANA2 LIKE &apos;6&apos;)) "
                      >
                      <font face="Arial" size="8" bold="yes"/>
                      <formatVisualSettings fillPattern="transparent"
                       borderPattern="solid" borderForegroundColor="gray64"/>
                    <cond name="first" column="CODIGO2" exception="9"
                     lowValue="100" conjunction="1"/>
                    </formatException>
                    <formatException
                     label="((:CODIGO2 LIKE &apos;100&apos;) and (:COL_SEMANA2 LIKE &apos;7&apos;)) "
                      >
                      <font face="Arial" size="8" bold="yes"/>
                      <formatVisualSettings fillPattern="solid"
                       fillForegroundColor="r100g100b75" borderPattern="solid"
                       borderForegroundColor="gray64"/>
                    <cond name="first" column="CODIGO2" exception="9"
                     lowValue="100" conjunction="1"/>
                    </formatException>
                    <formatException
                     label="((:CODIGO2 LIKE &apos;100&apos;) and (:COL_SEMANA2 LIKE &apos;8&apos;)) "
                      >
                      <font face="Arial" size="8" bold="yes"/>
                      <formatVisualSettings fillPattern="solid"
                       fillForegroundColor="r75g100b75" borderPattern="solid"
                       borderForegroundColor="gray64"/>
                    <cond name="first" column="CODIGO2" exception="9"
                     lowValue="100" conjunction="1"/>
                    </formatException>
                    <formatException
                     label="(((:CODIGO2 NOT LIKE &apos;100&apos;) and (:COL_SEMANA2 LIKE &apos;7&apos;)) or (:COL_SEMANA2 LIKE &apos;8&apos;))"
                      >
                      <font face="Arial" size="8" bold="yes"/>
                      <formatVisualSettings fillPattern="transparent"
                       borderPattern="solid" borderForegroundColor="gray64"/>
                    <cond name="first" column="CODIGO2" exception="10"
                     lowValue="100" conjunction="1"/>
                    </formatException>
                  </conditionalFormat>
                </generalLayout>
                <advancedLayout formatTrigger="f_monto2formattrigger"/>
                <visualSettings fillPattern="transparent" hideLeftBorder="yes"
                 hideRightBorder="yes" hideTopBorder="yes"
                 hideBottomBorder="yes"/>
              </field>
              <line name="B_28" arrow="none">
                <geometryInfo x="11.65417" y="3.21283" width="2.12421"
                 height="0.00000"/>
                <advancedLayout printObjectOnPage="allPage"
                 basePrintingOn="enclosingObject"
                 formatTrigger="b_28formattrigger"/>
                <visualSettings linePattern="solid" hideLeftBorder="yes"
                 hideRightBorder="yes" hideTopBorder="yes"/>
                <points>
                  <point x="11.65417" y="3.21283"/>
                  <point x="13.77838" y="3.21283"/>
                </points>
              </line>
              <line name="B_54" arrow="none" stretchWithFrame="R_G_MONTO2">
                <geometryInfo x="11.65417" y="3.21283" width="0.00000"
                 height="0.56679"/>
                <advancedLayout printObjectOnPage="allPage"
                 basePrintingOn="anchoringObject"
                 formatTrigger="b_54formattrigger"/>
                <visualSettings linePattern="solid" hideLeftBorder="yes"
                 hideRightBorder="yes" hideTopBorder="yes"
                 hideBottomBorder="yes"/>
                <points>
                  <point x="11.65417" y="3.77961"/>
                  <point x="11.65417" y="3.21283"/>
                </points>
              </line>
              <line name="B_52" arrow="none" stretchWithFrame="R_G_MONTO2">
                <geometryInfo x="13.77838" y="3.21283" width="0.00000"
                 height="0.56679"/>
                <advancedLayout printObjectOnPage="allPage"
                 basePrintingOn="enclosingObject"
                 formatTrigger="b_52formattrigger"/>
                <visualSettings linePattern="solid"/>
                <points>
                  <point x="13.77838" y="3.21283"/>
                  <point x="13.77838" y="3.77961"/>
                </points>
              </line>
              <line name="B_70" arrow="none" stretchWithFrame="R_G_MONTO2">
                <geometryInfo x="11.65417" y="3.77961" width="2.07894"
                 height="0.00000"/>
                <advancedLayout printObjectOnPage="allPage"
                 basePrintingOn="anchoringObject"
                 formatTrigger="b_70formattrigger"/>
                <visualSettings fillBackgroundColor="r100g100b75"
                 linePattern="solid" hideTopBorder="yes"/>
                <points>
                  <point x="11.65417" y="3.77961"/>
                  <point x="13.73312" y="3.77961"/>
                </points>
              </line>
              <line name="B_72" arrow="none" stretchWithFrame="R_G_MONTO2">
                <geometryInfo x="11.65417" y="3.77961" width="2.07894"
                 height="0.00000"/>
                <advancedLayout printObjectOnPage="allPage"
                 basePrintingOn="anchoringObject"
                 formatTrigger="b_72formattrigger"/>
                <visualSettings fillBackgroundColor="r100g100b75"
                 linePattern="solid" hideLeftBorder="yes"
                 hideRightBorder="yes"/>
                <points>
                  <point x="11.65417" y="3.77961"/>
                  <point x="13.73312" y="3.77961"/>
                </points>
              </line>
            </repeatingFrame>
            <field name="F_COL_SEMANA2" source="COL_SEMANA2" visible="no"
             minWidowLines="1" spacing="0" alignment="center">
              <font face="helvetica" size="10" bold="yes"
               textColor="TextColor"/>
              <geometryInfo x="11.68797" y="2.81781" width="2.06251"
               height="0.33114"/>
              <generalLayout verticalElasticity="expand"/>
              <visualSettings linePattern="solid" lineForegroundColor="gray64"
               hideTopBorder="yes" hideBottomBorder="yes"/>
            </field>
          </repeatingFrame>
          <line name="B_60" arrow="none" stretchWithFrame="M_G_10_GRPFR">
            <geometryInfo x="6.74067" y="3.21438" width="7.04050"
             height="0.00000"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_60formattrigger"/>
            <visualSettings linePattern="solid" hideLeftBorder="yes"
             hideRightBorder="yes"/>
            <points>
              <point x="6.74067" y="3.21438"/>
              <point x="13.78117" y="3.21438"/>
            </points>
          </line>
          <line name="B_57" arrow="none" stretchWithFrame="M_G_10_GRPFR">
            <geometryInfo x="6.74067" y="2.77192" width="7.03771"
             height="0.00000"/>
            <advancedLayout formatTrigger="b_57formattrigger"/>
            <visualSettings linePattern="solid" hideLeftBorder="yes"
             hideRightBorder="yes"/>
            <points>
              <point x="6.74067" y="2.77192"/>
              <point x="13.77838" y="2.77192"/>
            </points>
          </line>
        </frame>
        <field name="F_CODIGO3" source="CODIGO3" visible="no"
         minWidowLines="1" spacing="0" alignment="center">
          <font face="helvetica" size="10" bold="yes" textColor="TextColor"/>
          <geometryInfo x="9.14673" y="4.53368" width="1.42503"
           height="0.56710"/>
          <generalLayout verticalElasticity="expand"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
          <visualSettings linePattern="solid" lineForegroundColor="gray64"
           hideTopBorder="yes" hideBottomBorder="yes"/>
        </field>
        <repeatingFrame name="R_G_8" source="G_8" printDirection="down"
         minWidowRecords="1" columnMode="no">
          <geometryInfo x="6.74067" y="3.21159" width="7.03771"
           height="0.56803"/>
          <generalLayout verticalElasticity="expand">
            <conditionalFormat>
              <formatException
               label="((:CODIGO2 LIKE &apos;109&apos;) or (:CODIGO2 LIKE &apos;118&apos;)) "
                >
                <font face="Courier New" size="12"/>
                <formatVisualSettings fillPattern="transparent"
                 borderPattern="solid" borderForegroundColor="white"/>
              <cond name="first" column="CODIGO2" exception="9" lowValue="109"
               conjunction="2"/>
              </formatException>
            </conditionalFormat>
          </generalLayout>
          <advancedLayout formatTrigger="r_g_8formattrigger"/>
          <visualSettings fillPattern="transparent" linePattern="solid"
           hideTopBorder="yes" hideBottomBorder="yes"/>
          <field name="F_CODIGO2" source="CODIGO2" visible="no"
           minWidowLines="1" spacing="0" alignment="center">
            <font face="helvetica" size="10" bold="yes" textColor="TextColor"
            />
            <geometryInfo x="8.46584" y="3.21159" width="1.42503"
             height="0.56679"/>
            <generalLayout verticalElasticity="expand"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray64"
             hideTopBorder="yes" hideBottomBorder="yes"/>
          </field>
          <line name="B_48" arrow="none" stretchWithFrame="R_G_8">
            <geometryInfo x="0.00000" y="13.73312" width="0.00000"
             height="0.00000"/>
            <advancedLayout formatTrigger="b_48formattrigger"/>
            <visualSettings linePattern="solid"/>
            <points>
              <point x="0.00000" y="13.73312"/>
              <point x="0.00000" y="13.73312"/>
            </points>
          </line>
          <rectangle name="B_43">
            <geometryInfo x="6.74067" y="3.21283" width="4.91350"
             height="0.56679"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_43formattrigger"/>
            <visualSettings fillPattern="transparent"/>
            <points>
              <point x="6.74067" y="3.21283"/>
              <point x="4.91350" y="0.56679"/>
            </points>
          </rectangle>
          <rectangle name="B_46">
            <geometryInfo x="6.74067" y="3.27577" width="4.91350"
             height="0.50385"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_46formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="r100g100b75" linePattern="solid"
             hideLeftBorder="yes" hideRightBorder="yes" hideTopBorder="yes"
             hideBottomBorder="yes"/>
            <points>
              <point x="6.74067" y="3.27577"/>
              <point x="4.91350" y="0.50385"/>
            </points>
          </rectangle>
          <field name="F_NOMBRE_PROVINCIA2" source="NOMBRE_PROVINCIA2"
           minWidowLines="1" spacing="0" alignment="start">
            <font face="Arial" size="7" bold="yes"/>
            <geometryInfo x="6.86656" y="3.33747" width="4.78761"
             height="0.44214"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException
                 label="(:NOMBRE_PROVINCIA2 LIKE &apos;TOTAL&apos;)">
                  <font face="Arial" size="8" bold="yes"/>
                  <formatVisualSettings fillPattern="solid"
                   fillForegroundColor="r75g100b75" borderPattern="solid"
                   borderForegroundColor="gray80"/>
                <cond name="first" column="NOMBRE_PROVINCIA2" exception="9"
                 lowValue="TOTAL" conjunction="1"/>
                </formatException>
                <formatException
                 label="(:NOMBRE_PROVINCIA2 NOT LIKE &apos;TOTAL&apos;)">
                  <font face="Arial" size="8"/>
                  <formatVisualSettings fillPattern="transparent"
                   borderPattern="solid" borderForegroundColor="white"/>
                <cond name="first" column="NOMBRE_PROVINCIA2" exception="10"
                 lowValue="TOTAL" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_nombre_provincia2formattrigg"/>
            <visualSettings fillPattern="transparent"
             lineForegroundColor="gray64"/>
          </field>
          <line name="B_71" arrow="none">
            <geometryInfo x="6.74067" y="3.77961" width="4.91350"
             height="0.00000"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_71formattrigger"/>
            <visualSettings fillBackgroundColor="r100g100b75"
             linePattern="solid" hideLeftBorder="yes" hideRightBorder="yes"/>
            <points>
              <point x="6.74067" y="3.77961"/>
              <point x="11.65417" y="3.77961"/>
            </points>
          </line>
          <line name="B_50" arrow="none">
            <geometryInfo x="6.86656" y="3.21283" width="4.78761"
             height="0.00000"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_50formattrigger"/>
            <visualSettings linePattern="solid" hideLeftBorder="yes"
             hideRightBorder="yes" hideTopBorder="yes"/>
            <points>
              <point x="11.65417" y="3.21283"/>
              <point x="6.86656" y="3.21283"/>
            </points>
          </line>
          <line name="B_42" arrow="none">
            <geometryInfo x="6.74625" y="3.21438" width="0.00000"
             height="0.56524"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_42formattrigger"/>
            <visualSettings fillBackgroundColor="r100g100b75"
             linePattern="solid" hideLeftBorder="yes" hideRightBorder="yes"/>
            <points>
              <point x="6.74625" y="3.21438"/>
              <point x="6.74625" y="3.77961"/>
            </points>
          </line>
          <line name="B_21" arrow="none">
            <geometryInfo x="6.74067" y="3.27918" width="4.91350"
             height="0.00000"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_21formattrigger"/>
            <visualSettings fillBackgroundColor="black" linePattern="solid"
             hideLeftBorder="yes" hideRightBorder="yes"/>
            <points>
              <point x="11.65417" y="3.27918"/>
              <point x="6.74067" y="3.27918"/>
            </points>
          </line>
        </repeatingFrame>
        <field name="F_COL_SEMANA3" source="COL_SEMANA3" visible="no"
         minWidowLines="1" spacing="0" alignment="center">
          <font face="helvetica" size="10" bold="yes"/>
          <geometryInfo x="11.65231" y="4.28129" width="2.14188"
           height="0.22355"/>
          <generalLayout verticalElasticity="expand"/>
          <visualSettings linePattern="solid" lineForegroundColor="gray64"
           hideTopBorder="yes" hideBottomBorder="yes"/>
        </field>
        <rectangle name="B_69">
          <geometryInfo x="0.12495" y="4.09463" width="20.56247"
           height="1.00800"/>
          <generalLayout pageBreakBefore="yes"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject"/>
          <points>
            <point x="0.12495" y="4.09463"/>
            <point x="20.56247" y="1.00800"/>
          </points>
        </rectangle>
        <frame name="M_G_13_GRPFR1">
          <geometryInfo x="6.74067" y="4.09463" width="7.05538"
           height="1.00800"/>
          <generalLayout pageBreakAfter="yes" verticalElasticity="variable"
           horizontalElasticity="variable"/>
          <advancedLayout>
            <anchor parentObjectName="B_69" parentEdgeType="top"
             parentEdgePercent="40" childEdgePercent="50"/>
          </advancedLayout>
          <visualSettings hideLeftBorder="yes" hideRightBorder="yes"/>
          <repeatingFrame name="R_G_7" source="G_11" printDirection="down"
           minWidowRecords="1" columnMode="no">
            <geometryInfo x="6.74067" y="4.53585" width="7.05538"
             height="0.56679"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="variable"/>
            <visualSettings fillPattern="transparent"
             lineForegroundColor="gray64" hideTopBorder="yes"
             hideBottomBorder="yes"/>
            <rectangle name="B_68">
              <geometryInfo x="6.74067" y="4.53585" width="4.91164"
               height="0.56679"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="b_68formattrigger"/>
              <visualSettings fillPattern="transparent" hideRightBorder="yes"
               hideTopBorder="yes"/>
              <points>
                <point x="6.74067" y="4.53585"/>
                <point x="4.91164" y="0.56679"/>
              </points>
            </rectangle>
            <rectangle name="B_67">
              <geometryInfo x="6.74067" y="4.59879" width="4.91164"
               height="0.50385"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="b_67formattrigger"/>
              <visualSettings fillPattern="transparent"
               fillBackgroundColor="r100g100b75" linePattern="solid"
               hideLeftBorder="yes" hideRightBorder="yes"
               hideBottomBorder="yes"/>
              <points>
                <point x="6.74067" y="4.59879"/>
                <point x="4.91164" y="0.50385"/>
              </points>
            </rectangle>
            <field name="F_NOMBRE_PROVINCIA3" source="NOMBRE_PROVINCIA3"
             minWidowLines="1" spacing="0" alignment="start">
              <font face="Arial" size="7" bold="yes"/>
              <geometryInfo x="6.86656" y="4.66173" width="4.78575"
               height="0.44090"/>
              <generalLayout verticalElasticity="expand"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="f_nombre_provincia3formattrigg"/>
              <visualSettings fillPattern="transparent"
               lineForegroundColor="gray64"/>
            </field>
            <line name="B_73" arrow="none">
              <geometryInfo x="6.74067" y="5.10263" width="4.91350"
               height="0.00000"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="anchoringObject"
               formatTrigger="b_73formattrigger"/>
              <visualSettings fillBackgroundColor="r100g100b75"
               linePattern="solid" hideLeftBorder="yes" hideRightBorder="yes"
               hideTopBorder="yes" hideBottomBorder="yes"/>
              <points>
                <point x="6.74067" y="5.10263"/>
                <point x="11.65417" y="5.10263"/>
              </points>
            </line>
            <line name="B_45" arrow="none">
              <geometryInfo x="6.86656" y="4.53585" width="4.78761"
               height="0.00000"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="b_45formattrigger"/>
              <visualSettings linePattern="solid" hideLeftBorder="yes"
               hideRightBorder="yes" hideTopBorder="yes"
               hideBottomBorder="yes"/>
              <points>
                <point x="6.86656" y="4.53585"/>
                <point x="11.65417" y="4.53585"/>
              </points>
            </line>
            <line name="B_49" arrow="none">
              <geometryInfo x="6.74905" y="4.53895" width="0.00000"
               height="0.56369"/>
              <advancedLayout printObjectOnPage="allPage"
               basePrintingOn="enclosingObject"
               formatTrigger="b_49formattrigger"/>
              <visualSettings fillBackgroundColor="r100g100b75"
               linePattern="solid" hideLeftBorder="yes" hideRightBorder="yes"/>
              <points>
                <point x="6.74905" y="4.53895"/>
                <point x="6.74905" y="5.10263"/>
              </points>
            </line>
          </repeatingFrame>
          <repeatingFrame name="R_G_4" source="G_9" printDirection="across"
           minWidowRecords="1" columnMode="no">
            <geometryInfo x="11.65231" y="4.09463" width="2.14375"
             height="1.00800"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="variable"/>
            <visualSettings fillPattern="transparent"
             lineForegroundColor="gray64" hideTopBorder="yes"
             hideBottomBorder="yes"/>
            <field name="F_DIA3" source="DIA3" minWidowLines="1" spacing="0"
             alignment="center">
              <font face="Arial" size="8" bold="yes"/>
              <geometryInfo x="11.65231" y="4.09463" width="2.14375"
               height="0.44121"/>
              <generalLayout verticalElasticity="expand"/>
              <advancedLayout formatTrigger="f_dia3formattrigger"/>
              <visualSettings fillPattern="transparent" linePattern="solid"
               hideRightBorder="yes"/>
            </field>
            <repeatingFrame name="R_G_MONTO3" source="G_MONTO3"
             printDirection="down" minWidowRecords="1" columnMode="no">
              <geometryInfo x="11.65231" y="4.53585" width="2.14375"
               height="0.56679"/>
              <generalLayout verticalElasticity="expand"/>
              <advancedLayout formatTrigger="r_g_monto3formattrigger"/>
              <visualSettings fillBackgroundColor="TableCell"
               lineForegroundColor="gray64" hideTopBorder="yes"
               hideBottomBorder="yes"/>
              <field name="F_MONTO3" source="MONTO3" minWidowLines="1"
               formatMask="NNNGNNNGNNNGNN0D0" spacing="0" alignment="end">
                <font face="Arial" size="7" bold="yes"/>
                <geometryInfo x="11.65231" y="4.66173" width="2.08080"
                 height="0.44090"/>
                <generalLayout verticalElasticity="expand"/>
                <advancedLayout formatTrigger="f_monto3formattrigger"/>
                <visualSettings fillPattern="transparent" hideTopBorder="yes"
                 hideBottomBorder="yes"/>
              </field>
              <line name="B_47" arrow="none">
                <geometryInfo x="11.65417" y="4.53585" width="2.12421"
                 height="0.00000"/>
                <advancedLayout printObjectOnPage="allPage"
                 basePrintingOn="enclosingObject"
                 formatTrigger="b_47formattrigger"/>
                <visualSettings linePattern="solid" hideLeftBorder="yes"
                 hideRightBorder="yes" hideTopBorder="yes"
                 hideBottomBorder="yes"/>
                <points>
                  <point x="11.65417" y="4.53585"/>
                  <point x="13.77838" y="4.53585"/>
                </points>
              </line>
              <line name="B_55" arrow="none" stretchWithFrame="R_G_MONTO3">
                <geometryInfo x="11.65417" y="4.53585" width="0.00000"
                 height="0.56679"/>
                <advancedLayout printObjectOnPage="allPage"
                 basePrintingOn="anchoringObject"
                 formatTrigger="b_55formattrigger"/>
                <visualSettings linePattern="solid" hideLeftBorder="yes"
                 hideRightBorder="yes" hideTopBorder="yes"
                 hideBottomBorder="yes"/>
                <points>
                  <point x="11.65417" y="5.10263"/>
                  <point x="11.65417" y="4.53585"/>
                </points>
              </line>
              <line name="B_56" arrow="none" stretchWithFrame="R_G_MONTO3">
                <geometryInfo x="13.79606" y="4.53585" width="0.00000"
                 height="0.56679"/>
                <advancedLayout printObjectOnPage="allPage"
                 basePrintingOn="enclosingObject"
                 formatTrigger="b_56formattrigger"/>
                <visualSettings fillBackgroundColor="r100g100b75"
                 linePattern="solid" hideTopBorder="yes"/>
                <points>
                  <point x="13.79606" y="4.53585"/>
                  <point x="13.79606" y="5.10263"/>
                </points>
              </line>
              <line name="B_74" arrow="none" stretchWithFrame="R_G_MONTO3">
                <geometryInfo x="11.65417" y="5.10263" width="2.14188"
                 height="0.00000"/>
                <advancedLayout printObjectOnPage="allPage"
                 basePrintingOn="anchoringObject"
                 formatTrigger="b_74formattrigger"/>
                <visualSettings fillBackgroundColor="r100g100b75"
                 linePattern="solid" hideLeftBorder="yes"
                 hideRightBorder="yes" hideTopBorder="yes"
                 hideBottomBorder="yes"/>
                <points>
                  <point x="11.65417" y="5.10263"/>
                  <point x="13.79606" y="5.10263"/>
                </points>
              </line>
            </repeatingFrame>
            <line name="B_61" arrow="none">
              <geometryInfo x="13.79606" y="4.09463" width="0.00000"
               height="0.44121"/>
              <visualSettings fillBackgroundColor="r100g100b75"
               linePattern="solid" hideTopBorder="yes"/>
              <points>
                <point x="13.79606" y="4.09463"/>
                <point x="13.79606" y="4.53585"/>
              </points>
            </line>
          </repeatingFrame>
          <line name="B_62" arrow="none" stretchWithFrame="M_G_13_GRPFR1">
            <geometryInfo x="6.74067" y="4.53895" width="7.04329"
             height="0.00000"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_62formattrigger"/>
            <visualSettings linePattern="solid" hideLeftBorder="yes"
             hideRightBorder="yes"/>
            <points>
              <point x="6.74067" y="4.53895"/>
              <point x="13.78396" y="4.53895"/>
            </points>
          </line>
          <text name="B_77" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.74067" y="4.09649" width="4.91629"
             height="0.44090"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_77formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="r100g100b75" linePattern="solid"
             hideTopBorder="yes"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[P A R T I C I P E S]]>
              </string>
            </textSegment>
          </text>
          <text name="B_58" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="6.74067" y="4.09928" width="4.91350"
             height="0.44090"/>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="b_58formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             hideTopBorder="yes"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes" italic="yes"/>
              <string>
              <![CDATA[PROVINCIAS]]>
              </string>
            </textSegment>
          </text>
          <line name="B_59" arrow="none" stretchWithFrame="M_G_13_GRPFR1">
            <geometryInfo x="6.74067" y="4.09463" width="7.03771"
             height="0.00000"/>
            <advancedLayout formatTrigger="b_59formattrigger"/>
            <visualSettings linePattern="solid" hideLeftBorder="yes"
             hideRightBorder="yes"/>
            <points>
              <point x="6.74067" y="4.09463"/>
              <point x="13.77838" y="4.09463"/>
            </points>
          </line>
          <line name="B_15" arrow="none">
            <geometryInfo x="6.74067" y="4.09463" width="0.00000"
             height="0.44121"/>
            <advancedLayout formatTrigger="b_15formattrigger"/>
            <visualSettings fillBackgroundColor="r100g100b75"
             linePattern="solid" hideTopBorder="yes"/>
            <points>
              <point x="6.74067" y="4.09463"/>
              <point x="6.74067" y="4.53585"/>
            </points>
          </line>
        </frame>
        <line name="B_44" arrow="none">
          <geometryInfo x="5.85856" y="5.85856" width="0.31750"
           height="0.31750"/>
          <visualSettings fillPattern="transparent" hideRightBorder="yes"
           hideTopBorder="yes"/>
          <points>
            <point x="5.85856" y="5.85856"/>
            <point x="6.17606" y="6.17606"/>
          </points>
        </line>
        <text name="B_8" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="6.74067" y="2.77192" width="4.91350"
           height="0.44090"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject" formatTrigger="b_8formattrigger"/>
          <visualSettings fillPattern="transparent"
           fillBackgroundColor="r100g100b75" linePattern="solid"
           hideTopBorder="yes"/>
          <textSegment>
            <font face="Arial" size="8" bold="yes"/>
            <string>
            <![CDATA[P A R T I C I P E S]]>
            </string>
          </textSegment>
        </text>
        <text name="B_76" minWidowLines="1">
          <textSettings justify="center" spacing="0"/>
          <geometryInfo x="6.74067" y="2.77471" width="4.91629"
           height="0.44090"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject" formatTrigger="b_76formattrigger"
          />
          <visualSettings fillPattern="transparent" linePattern="solid"
           hideTopBorder="yes"/>
          <textSegment>
            <font face="Arial" size="8" bold="yes" italic="yes"/>
            <string>
            <![CDATA[PROVINCIAS]]>
            </string>
          </textSegment>
        </text>
        <line name="B_9" arrow="none">
          <geometryInfo x="6.74067" y="2.77192" width="0.00000"
           height="0.44090"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="enclosingObject" formatTrigger="b_9formattrigger"/>
          <visualSettings linePattern="solid" hideRightBorder="yes"/>
          <points>
            <point x="6.74067" y="3.21283"/>
            <point x="6.74067" y="2.77192"/>
          </points>
        </line>
      </frame>
      <matrix name="X_G_4" horizontalFrame="R_G_2" verticalFrame="R_G_1"
       xProductGroup="G_4">
        <geometryInfo x="11.65417" y="0.56679" width="2.14188"
         height="0.56710"/>
        <visualSettings hideLeftBorder="yes" hideRightBorder="yes"
         hideTopBorder="yes" hideBottomBorder="yes"/>
      </matrix>
      <matrix name="X_G_10" horizontalFrame="R_G_8" verticalFrame="R_G_6"
       xProductGroup="G_10">
        <geometryInfo x="11.65417" y="3.21159" width="2.12421"
         height="0.56803"/>
      </matrix>
      <matrix name="X_G_1" horizontalFrame="R_G_7" verticalFrame="R_G_4"
       xProductGroup="G_13">
        <geometryInfo x="11.65231" y="4.53585" width="2.14375"
         height="0.56679"/>
      </matrix>
      <matrix name="X_G_7" horizontalFrame="R_G_5" verticalFrame="R_G_3"
       xProductGroup="G_7">
        <geometryInfo x="11.65417" y="1.88981" width="2.12421"
         height="0.56710"/>
        <visualSettings hideLeftBorder="yes" hideTopBorder="yes"
         hideBottomBorder="yes"/>
      </matrix>
    </body>
    <margin>
      <rectangle name="B_2">
        <geometryInfo x="0.00031" y="27.56235" width="20.93733"
         height="1.43588"/>
        <visualSettings fillPattern="transparent" hideTopBorder="yes"/>
        <points>
          <point x="0.00031" y="27.56235"/>
          <point x="20.93733" y="1.43588"/>
        </points>
      </rectangle>
      <rectangle name="B_65">
        <geometryInfo x="0.06263" y="0.00000" width="20.87500"
         height="2.25010"/>
        <visualSettings fillPattern="transparent" hideTopBorder="yes"/>
        <points>
          <point x="0.06263" y="0.00000"/>
          <point x="20.87500" y="2.25010"/>
        </points>
      </rectangle>
      <image name="B_1_SEC2" templateSection="main">
        <geometryInfo x="3.77713" y="0.25208" width="14.99288"
         height="1.57479"/>
        <generalLayout>
          <conditionalFormat>
            <formatException label="(:P_SUPERIOR LIKE &apos;FALSE&apos;)">
              <font face="Courier New" size="12"/>
              <formatVisualSettings fillPattern="transparent"
               fillForegroundColor="black" borderPattern="transparent"/>
            <cond name="first" column="P_SUPERIOR" exception="9"
             lowValue="FALSE" conjunction="1"/>
            </formatException>
          </conditionalFormat>
        </generalLayout>
        <advancedLayout formatTrigger="b_1_sec2formattrigger"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="black"
         linePattern="transparent" lineBackgroundColor="black"/>
        <points>
          <point x="0.00000" y="0.00000"/>
          <point x="14.99288" y="1.57479"/>
          <point x="3.77713" y="0.25208"/>
          <point x="14.99288" y="1.57479"/>
        </points>
        <binaryData encoding="hexidecimal" dataId="image.B_1_SEC2">
          
74946483 9316D920 A5007F00 00000000 FFFFFFEF FFFFAD6D 7DEF7F9F EFCFDFFF
DFFFFFEF FFEFAFFF 3000701F 0F5F0000 40202040 2F2FEF5F 6FCF0E5E 9F3B4B8B
9FAFEF8F 9FDF0020 803F6FFF 2F5FEF07 17475F6F 9F5E6E9E 2EAEFF1F 5FFFD778
D9EE1F8F C576D77D 3EAF6F9F FF667696 C6D6F6CF DFFFBFCF EFEEFE1F BDCDED04
B406D485 D6E6A709 3DED1F4E DEDF7EFE EFDD9EDF 3ECEBFDE 3FDFE819 69ECADCE
CD6E5FED 9E8FD8D9 1B2D4EBF 0ECEBF8D 3E1FAE3F EF4F9FFF 2F7FDF1F 6FCFFD8E
2F8E1FBF 7E0FAF00 3060B9DA FB9D9E9F 1EFEDF2E EEAF0ECE 8F3EDE7F AE0F6F06
1626A7B7 C7AC2E8F FC4E7FEC 3E6FDC2E 5F8D8E7F 5E2FEFEB 9C3DDE6F EF6EFE7F
3ECE4F6B CCFD0D5E 6FFC4E5F 3C5D4ECD EEDF5D6E 5F1D2E0F DDDEAFCD CE9FEE5F
BFDE4FAF 8EEE3FF7 E96BCC8E EF8C1E5F BC2E4FDC 4E6FDC0E EE7DAE9F 3D5E3FAD
CEAF2E2F EF9D7E2F 1EFEAF1E EE8FAE6F FFFE8FFF AE3FAF9E 2F9F5FAF EF4F9FDF
FE3F6F0A DB2D7C2E 5FAC5E8F 8C3E6F1D BEDF6DDE DF2D8E7F EC2E0FFD 2FFFBCBD
6E1D0EAE 3E1FBF6D 3ECE2EFE 8FDE6FCF 9C3E4F8C 2E3FDC7E 8F1CADAE 9D0FEF1D
7E5F9DAE 5F2B0C9C CDAE3F7E 5FEF2E0F 9F6E3FBF 4E1F9F1F 9FEF3EBE 0FD6EA5D
AC5E4F2D 8E5F4E5F FFEDDE6F 9A4BAB2D CD2EAE5F BF9E4FAF ED7ECEBE 4F9FAE3F
8FDC2D5D 6FBFEF5F AFDF2F7F AF1F6F9F 4A1D9E59 4ABACE9F FF3E4FBF 7C9E5FCC
9E4F2D9E 1F8E9FFF 9E4F8FDE 5F8FBE3F 6F7E6FBF BD4E7E2F CFFFBE2F 4FAAEAFA
9FDFEF8F CFDF7FBF CF1CED4E CC4E9EEE 8FAFDE7F 9F5FAFBF 9E8FAF7D EE1F1FAF
BF8FFFFF 7FDFDFAF FFFFE90A 0ADFFFFF 5F6F6FEE 8F6F7FCF BF4FDFBF 6EAF5FAF
EFDF8FEF CFBFDFCF 7E9E8ECF FFDFAFCF AFCFFFAF 2F3F1FAE CE6EDFEF 8F7A7A4A
0909E868 6848EFEF CFDFDFBF 7C7C5CDB DBBB2E2E 1EFFEF8F 8F7F3FFF CF4F8979
49FFEFBF FDDD8DD9 C9A9E272 C1851574 FFDFAFE4 84048B3B CADFAF6F 9E6E2E72
E131C333 8226A505 39C8383A C939AA3A A96F2FDE 44E3731B AA2AF656 B5B838B7
B939B8FF CF9FC727 9648B737 27D6961F BE7EDFAF AFDFDFDF AFAFAFDE DEDE4747
47414141 D0D0D050 5050FFFF FF129F40 00000000 00C20000 0000D920 A5000080
FF003080 C18201F9 1C386090 21410C0B 12344801 322E3584 1B225446 8C0F134B
8401990C C72019D1 81942B4A 9C398235 AAC59C2B 5ABC7903 36ACC994 3B6ADCB9
8337AECD 9C3B7AFC F983D360 00910486 5C968459 10306D03 08004684 7A56B36E
BAAE13AA EB448001 8849B173 A8B193A8 D1B06D16 3DA8663D AAD4B469 C664D846
7BE05181 CC9EADBB 873FAEDD BC7BFAFD FB0830B0 E1C48B0B 1E3C8831 B2E5CC8B
170E0057 7EA35B81 5DC23568 32E2F88C 79F648A5 C74D8AD4 B07D6B4B 9E3D307D
2AE5DA0D 068D1B19 30C4C00A CA6BDEBD 8B37BEED DCBB7BFE FD0C38B0 F1E4CB8B
1F3E8C39 B2F5ECCB 9B3F7E0D 3AB2F283 0363544A E079A1B1 6CBC7DB9 731BE381
FF0404ED 0C874095 9927D96C ABDBBF7F 0F71E9D1 BB514A7C 56153FBE FDFCFBFB
FFFF3D40 820E0840 61860E18 80628A0E 28C0638E 0E380164 821E4841 65861E58
81668A1E 68C1E43B C4008C40 09F40020 40062E98 72E4320C A8200030 C880CB01
3BB8B2C6 0E0D9860 7184021C 50E0C80B 2AF2EB8B 8B222332 2A864E19 84629A4E
29C4639E 4E39A469 80568842 A8810810 85669A5E 69C5679E 5E790668 926E8946
69966E99 866A9A6E A9C66B9E 6EB9076C 927EC947 6B965A49 45229C2E A8F2E80B
B803BB47 283C0AE2 CB2E88B2 E8CC8E8C A2930C10 7872D94C 232880B2 24969E5A
8966AA9E 6A100E31 0811DF42 02AE8A4A 69A6AE9A 8A6AAAAE AACA6BAE AEBA0B6C
FFA2BECA 4B6DA6BE DA8B6EAA BEEACB6F AEBEDADF 811D9639 0C0B8F26 4011472E
B4C20ACB 2FA08207 CF9D54B2 DAC322C0 13E846BE 8672E22E 38F45AC9 68B2EE8B
4E619E96 33CFC632 ACABCE6B BEEEBB0F 6CB2FECB 4F6DB6FE DB8F6EBA FEEBCF6F
BEFEFB00 70C20F0C 4071C60F 1C00F63C F4333CA5 984A805C 6B832440 21050E04
90010430 B853C945 30BC632D 8431D853 AFC31EA4 72286E09 3CB18C02 3FDA494E
6CC23FCC 152E3542 00520D2A 3FECC37F CE3FFC04 70D24F0D 4471D64F 1D8472DA
4F2DC473 DE4F3D05 74D25F4D 4575D65F 3D520006 26E3FDA2 92204C7C AE8D0471
6D44374C 110F4C31 F0D35FCB 30E0830F 453694B2 E68D8074 3AD2BBC0 E2DC0567
FFDC7F39 B7EE9692 73200F20 C0733DC4 085402C8 73EE8F3E 0974E29F 4E4975E6
9F5E8976 EA9F6EC9 77EE9F7E 0A78E2AF 8E4A79E6 AF9E8A78 E85C403D 0730C0F2
20073942 73CD8F81 B8E0D9CE 2E906091 3430FCB3 FECC30F0 D3FE0A30 ECC31F04
30D85352 CA2CB8B2 B60B1C68 32EB8409 FC434E80 95CA9850 0B8F7B98 B7F7FB46
0EED3494 8B1E88B2 E28CAFCE 7BFEEFBF 0F7CF2FF CF4F7DF6 FFDF8F7E FAFFEFCF
7FFEFFFF 28800A00 70840C20 A10F0880 C40A2071 8C0C60A3 0F1801C8 0A407284
1C102616 203D0E60 03871200 E6400E38 02CF0293 8A19F011 4C2A31E8 8C4490AA
10B0868A 38E1FE00 70A36E13 F8812836 E1AE0574 A32A1ED0 80072E11 EA074832
FF2E0E90 10800200 3D006003 400AC801 A11F8812 C82A417A 845401E3 11A855CC
2A617B87 5CB2E613 48CD0100 F2081CD8 96C400B0 51C43AA1 7D8C6C63 AB1FD807
C83AC17E 847CA3AD 1FE8F0CB 0660738D 14A26915 00118F0C B1AB0E48 D64434A1
0F0A7822 BE15F881 A834C18E 8478B3CD 1BE0570C 3AE17408 5C00A40A 4483082E
20220900 E2C710C0 46C23E49 9F872E71 75935410 00344022 85267176 94BCA5AD
2F698B43 22E30F18 5CF06817 C856C336 816894CC 26A13F89 8CC46A23 799CCC66
A33F990D C86A437A 94DCA6A5 3FA98DCC 6A637B9C DCE6A73F B98D4D3A 60938E1C
92E33298 110C10E0 E1188857 0523D1D8 CA1EB30D 123C974C 36291F05 7CA32E10
FF34324D 32A16D81 04230410 78E4CB18 713B8858 F2220320 10880459 CAC88E70
D1AC0595 A21F2A81 DC8A6473 AC1DE8A7 4F2ABC04 60F21C82 6423A911 B026849A
A475AC2D 69AB4F5A 03D89AC4 76A43DA9 AD4F6A83 DC9AE477 AC3DE9AF 4F7A04D0
AA0578A4 4D2AAF45 C9C7C27A 419B1AC8 114C2820 F4874831 6C16D817 4C36E1D8
4470A3AE 10F057C4 2B291F08 7CC30E11 F847CB3E 19DE0328 530E0E80 73C31261
F9815AF2 E1AE5498 64418172 CE4824D7 1EB0368F 5FFA08D0 CA0670B4 850CA23E
0B88D3C2 163F19F0 464F2F79 62D33621 62B49DAC A56F2B89 DCCA6673 BC9DECA7
6F3B0AD0 DA8674B4 AD2DA96F 4B8AD4DA A675BCAD 6DAB6F5B 8A54A293 9A83D856
FFC70261 C68B1845 72949477 A52BBA3E 8178A3AC A294876D 38E1984A 70A30290
D874C316 41EA0554 726ABEB8 E4C50220 015BBEA2 D711B083 0C16FA1B 82CA877C
B2ED4C62 671BD8D7 C6943898 50528B7F DB0FD8FA C77EB4FD AFAD7FEB 8FDCFAE7
7FBCFDEF AF7FFB00 E00B0870 C40E20B1 8F0C80E4 0B2870C2 BDE3E417 91F9005C
70E90738 D10224F9 BE857055 7D19E0D0 B073D19E 04E28816 84F447CB 3AE19E8D
6043C90E 78E34016 71CB0E48 530300C0 838F22BB ADDD2657 DBBD90EE 6C2E8104
E02B0978 C44E22B1 958C8C84 2B2939C6 4E064E36 91AE506E 9479045E A2B59FAC
85EC2B69 7BCC5EE2 B79FBC06 E03B897C C46E23B9 9FCC86E4 3BA97DCC 6E63BB9F
FFDC07E4 373859A1 5C964C2E 30830714 F0C210B0 FAA523F9 2D886C75 3E1BD0E7
2277F14F 4070A5BE 1EE0B645 3C214405 40A2871D A0968A51 FA736326 E85B8F44
56C50C10 F1068640 69132825 B9AB4D11 845BAA75 DCAE65BB AF5D0B65 57E06B00
7032E10E 0091C5F6 83620560 8DAFAF7D 0CE06B0B 78D4CE26 B1BF8D8C E46366BC
031807C8 3B38DBC0 08113B16 0DB1CD02 A05D0868 B368B9E0 870957D1 6D8D67C3
2CA855A7 4889E153 4DA2C30A 10D08049 0A51C90B 48530E10 28D6C530 81DB895C
8473D95C 72E13E20 178C1C70 E308B816 4CAF0E80 F487CA37 0C507000 32007BEC
530377D5 60A285CF 2E81FC8B 6C73EC1F E8B7CF3E 02F09B8C 74E42F29 B9CF4E82
FFF49BAC 75EC2F69 BBCF5E03 F89BCC75 ECC67672 53AD6445 60B59D0B 20B40408
AA494E7E 175D13E8 D7E88B19 1F0AA61D BCA9FCD6 84320D74 096CF20A 13E0E4C5
3600C986 58726FDC F6A2AFB3 E0FA0D1C 0C171710 9089DFCE 66758BAD 7DEAA6D1
07004173 688B4C9C 841F928D DFEE87FC BBED7FEC 7FEBBFDF FE08F0CB 0E70F48F
2CB1EF0F 88F4CB2E 71FC8F6C B3EF1F09 F8CB4E71 F53F7678 1D98200C 78230414
1EC48310 61CB5C76 D0BE191E 01BC3FD1 1F0B6455 B29E5577 09B7E94F 857453A4
042021C5 3030930F 507DBBE2 5C72A132 E0D50E0C 700E08B0 C5877F8F 7C7F482F
79FCCF6E B3FF9F0D F8EF2F9B 0D58834C D17D095E 64DD72FC DFEEB7FF BF0EF0FB
FF8F7CF4 EF2FB9FF CFA7FAC7 253A8997 46C72270 F60FC340 0619166D FE3B681F
8A4688B1 94AF5D75 2DD91F00 F04F05F0 FE03F09E 0BE06D05 20540D50 C10F101B
0F108F02 00100318 41851861 87188185 18200B18 EB0170F8 0C10830F 608B08B0
07052862 87288289 28A28B28 C28D2807 0B90F80F A0EB00C0 2183D0CD 0200CB00
C0CD01E0 31056068 0F380481 48248348 44854864 87488489 48A48B48 C48D48E4
8F480581 58258358 45855865 87588589 58A58B58 45856031 01E0CD00 C0CB0200
CD0A188F 08C08C0F 90F60CB0 6900D0FB 0EE0078B E01089E0 AE01F047 8078EE0B
E09E00F0 0F0BE03E 09785781 F0AE0B78 4F03F04F 01F0BE0E E0E40B30 410D88F1
FF0D8811 89182983 98618B18 200EB0FA 0F805408 30070F90 428A28F9 01A82A83
A84A85A8 6A87A88A 82A85409 90D501B0 43820063 8838A38C 38E38C58 6B87B88B
89B8AB8B B8CB8DB8 EB8FB80C 81C8348E 58068268 4686688C 0BC0F10B 50BB0C90
ED01D0AE 0AE0BE03 D89E04F0 0F01F0EE 03E0F788 783D8CD8 6782D8BE 0188BD0F
B06D0300 A10E208E 85102202 00320198 498FE891 8698CB0D 50CA8A30 BB06B0BB
09A8AF8B F8CF89A8 4F8F80D9 00C02091 B8938B38 D3829080 9909A09B 09C09D09
E09F0901 91192193 19419519 61971981 9919A19B 19C19D19 E19F1902 91292293
29429D19 4C816836 85684182 009C89F0 F10A3099 00102D09 E0B781F0 2881F03F
FF05F09E 01783D8D 39E78EE0 1D843998 80783E06 D06D0880 C703A005 0050F40D
90F10110 0C0DE821 80F8459A 18B18CB0 F80DA0F8 0B506B02 C02C00A0 06916926
93694695 69669769 8690A0D5 0A591093 38AC0738 5094B852 93794795 79679779
879979A7 9B79C79D 79E79D09 7296C8A2 91002007 68BC09F0 C60CB0DA 01D05F06
D8588608 9E03F060 81E82884 99639278 6399E088 83889E00 D05D0E70 140A7058
0C30C60C 60E801B0 2109F010 0EE85593 188C0B18 4D0CD02B 9CD0AD0F C0CC0EB0
EB022050 0500800D 50E70240 3A0C60BB 0DC06B05 C96C97C9 8C99C9AC 9BC98C97
B0AA0080 080C603A 0B60E593 691C0440 C70F803C 0AC0CC04 D0700168 EB020006
FF8310C4 08706E97 E98E99E9 AE9BE9CE 9DE9EE9F E90F91F9 2F93F94F 95F96F97
F98F99F9 AF9BF9CF 9DF9EF9F F900A10A 20ABF9C4 0310B387 98A38B29 7981B0E4
91B08100 B02D0BD0 3E01E8A9 9AE0AD89 8831A8D8 6D0F7877 85495D0A D86D00B0
0D0BD059 0130A20A 20A90170 A681B01B 0220438D A9598200 AC09F063 84E0FC0F
C0BC03C0 CB0C2A8F 03D0700A F0690990 D30D5042 0AF0FA07 4A84A94A A4AB4AC4
AD4A94AF 900A0AA0 25AA90B9 0B9025A3 69710440 690AD9AC 03D0ED90 E92E9CD0
4E930A46 A56A66A7 6A86A96A A6AB6AC6 AD6AE6AF 6ABE950A 70A33838 9C18C0A4
10F60C50 6906D0C9 0CE06F06 F0DD0300 C905E06F 05D05D05 E05D06D0 DD0E7A88
FFA3E030 09D0DC01 8AEC0AF0 6F0EC06D 00100309 10A20B90 0A0930D9 01B09B9F
2A03AA0A 8C04D03D 0E5A4D07 F0BC08B9 1594D08D 0CD0AF05 20F80F60 F90710A0
07108BA9 BAABABBA CBADBAEB AABAB4A1 7015AAA0 1705CA6C A24014A3 B0D5A200
60006A3E 9C404601 DA2DA3DA 4DA5DA6D A7DA8DA9 DAADABDA CDADDAED AFDA0EA1
EA2EA3EA 4EA5EA6E A7EA8EA9 EAAEABEA CEADEA6E A27A1E08 0A57AB0A D90080F4
0730B30C 90C90DC0 CE0B8ACE 07D0CE04 E0DD0DD0 20BB8A5E 0EFAC90A F0AC07D0
C7A789D7 A7D0C906 30B20730 E80930F6 00AA220E 2A3AA518 6AA3D0B1 80C0BC08
C01E01E0 6002009F 09D0AD0A D0CC001B 810E0071 0C10A001 3B23B33B 43B53B63
FFB73B43 BD50FA06 CAFA0A00 1C0BA0BA 074A6CAA 00440B70 DA08B00C 03D0100D
CA0C01E9 FCAEEA05 B15B25B3 5B45B55B 65B75B85 B95BA5BB 5B6DA0FA 2FAA0AEB
0C0AEA03 A0A80D40 6306909C 0DD00107 D07F07D0 810BC0AF 0DC0EC0C 907D09D0
5D0E9930 05D07D01 C0520010 5D0DC07D 078AEC0D A0230730 730C50E9 00AA2091
18359B1B CD07AACE 88B0D90D 90CD0400 E2A309CD 0859690D A0C10C10 8E8D9B0A
B1AB2AB3 AB4AB5AB 2ABD60C5 0B500A01 70420DAB C4AA0023 0C9074BF 2AC4BE4B
26AC4004 09BBABBB BBCBBDBB EBBFBB0C B1CB2CB3 CB4CB5CB 6CB7CB8C B9CBACBB
CBCCBDCB ECBFCB0D B1DB2DB3 DB4DB5DB ECBE5B47 A06BC0AE 80EA0D40 A80D20F8
FF019A01 0300C7B7 D0200EA8 DC0C90DD 09D06D03 E8ED06D0 7D03D09F 0C905203
D01C07F0 70B69013 0B20F400 80F9AFA8 B18A4BB1 B1002B93 D00C00AA CB090C3A
0390A707 70770580 78038048 0550C70A 60340140 650440A1 CB1CC1CD 1CE1CF1C
02CC1C98 04904400 50D5044A 42072CA2 C72C4201 30E40690 D901E9B4 BECA7BB6
DB63C73C 83C93CA3 CB3CC3CD 3CE3CF3C 04C14CEB B8DB90A3 1867A5FA C60C3034
0C903002 EB90B520 520AF07D 007BAEB9 D0C903E0 68A78A9D 03000D06 D09D01E0
DD06D05D 0DA0A20C FBDB0210 3200C064 C7AA30C4 0CF8BD4B 90CE6048 02702700
9067C67C 47C27025 0B70480D 7C550F7C 08C18C28 C38C48C5 8C18CB70 B70C70E7
FF0B3005 0540C10B 2CB2CE2C 03C23CFD 9D4B16A4 E924C99C A9CB9CC9 CD9CE9CF
9C0AC1AC ABB44C3F A16BE49E 80E80DA0 FB00B09D 06F038A5 E0AEB300 3E05E0B5
C300E7A5 7BCE05D0 6F0CE06D 09E03E09 D0CE00D0 2D00D069 0730B20A 20080210
0593187A A20CB1B8 D01E04D0 8C0EB0CB 0050C907 7C8DC87C A7CD7CCD CDDCEDCF
DC0EC1EC 2EC08C98 CB301506 2C09C72C 630F2C13 C0C07005 9C6BB89C 2AC3FC4F
C5FC6FC7 FC8FC9FC 2DB4ACAD BE49C50F 90C90120 74048AF7 A5D0EE0D D05D01D0
C906F03E 0ED0C907 F05005E0 31A300C0 D0F03E0D FA3E02D0 2D001013 07FAC607
101108F0 100DCC38 93AA700D B0CB059B EB01A077 CBDC4B0F 7C370250 27055056
FF0A8CC7 0980E709 3DA3DE70 C70C7086 0E3DD3DC 70850780 85056085 03607508
50850C70 63086086 0B4D630C 70B70860 15D63085 0630920B 704B0D7C 430A80A2
CF8006DA 2C560F2C 070100FE C7005896 38E1B310 F80660E6 DF6D07D1 7D27D37D
47D57D67 D77D87D9 7DA7DB7D C7DD7DE7 DF7D08D1 8D28D38D 48D58D68 D78D88D9
8DA8D38D F803100B 8F8BCA97 4CD90C80 3A0C503E 08E02E06 400990F0 488C783F
08E03F0A E0EE0678 2D01D0BD 0678A996 39A1DFEB DA0B50F4 00700AA6 98D6C318
7004DCCD 07F0F10C 2D0901A0 8404705A 02809704 5047023D 48066086 0980F3DE
70860E70 630C3D98 053DB4D7 802DDD3D B4DE4D85 0F3D7CD1 5DD3DACD 04DC4D75
FFD630E1 05605B04 80250480 23006D8E DF80A2C9 7046D66D 60086DD3 AF8B200C
6DB8D5FD 6FD7FD8F D9FDAFDB FDCFDDFD EFDFFD00 E37DD8DF 8D3D019D 4FAA30B0
CDA06D00 F00E0FD0 2E06885F 04088E03 1E0E02E0 0E0D894F 04F07407 4091EC78
E1EC78BF 01D05D0B 50E800BD 1E9B183B DB4B90CC D0500410 57C27037 0430060C
DC28013D A7C53D63 D630980C 4D25DF3D 24D25DB7 0B4D14D2 4E780560 93D98083
DCDDC704 9024D780 03092092 0030C705 B05B0550 4804909E D9ED1503 60880C90
F90B4B50 04891FDB 6DF80A50 66E76E86 E96EA6EB 6EC6ED6E E6EF6E07 E17E27E3
7E47E57E 67E77E87 E97EA7EB 7EC7ED7E E7EF7E08 E18E28EB 7E30EA6D 60E6AC93
FF0EA0B7 0ED07D89 E06408E0 91E8E00E 039E29E5 1E2E0FE0 F89BF068 891EF892
992990F0 010F80A3 062E2BD3 BD600EB0 DB0FC0D2 E57C1A0F 50E10970 19016084
05703CD7 3EA8CE70 A50D4D34 D45D15D7 80860140 14053078 0D4D6309 608CD7CD
E3D86088 C73DD704 5DEBE15E 92075075 073D5B04 B0250550 4909C08E D9909EDC
5EE5E2BD 96D2FDC6 D38E4EE5 EE6EE7EE 8EE9EEAE EBEECEED EEEEEFEE B6E58E09
DD8B74CB 68630F20 8E089E3F 0FE0C9D4 F0FE069E 2E0DE07E 07E009EB FE9FE299
FE090FA0 F6D82D0F B0C903AE 1BD82E3B D5BDCB01 E0500A10 CAE06003 00301902
800604BE 47C25075 0560B3E8 80590880 82F88055 0E40550B 7082F590 72FB2F72
FFF72FA2 FB70F30E 40B4EC70 82F55082 FC407500 30C20C3F E40E705D EF7C860D
A099094F A4F06DED EBB0359B 1836E3FD F8095045 F55F65F7 5F85F95F A5FB5FC5
FD5FE5FF 5F06F16F 26F36F46 F56F66F7 6F86F96F A6FB6FC6 FD6FE6FF 6F07F96F
2FE50E4F E4FAFA0C 303A0C90 0F041E0E 03F06390 F05F029E 2E02E07E 0E0E9393
1E59E0E0 31E90F3F 0C9D1D00 10DA0930 4AE21FD6 C7F06BD7 1FCAE840 9208506A
0360B406 7057012F 56098C88 07206206 AF7AFB10 D10820B1 07208AF7 20820820
7AF3BF82 0880D107 20F30140 F300BFF3 0D10D108 80B1F920 DAF33055 045ED7C9
8084FA4F ACF36059 0E40BB00 0C1EE46E A603DF4D F5DF6DF7 DF8DF9DF ADFBDFCD
FFFDDFED FFDF0EF1 EF2EF3EF 4EF5EF6E F7EF8EF9 EFAEFBEF CEFDEFEE FFEF8EF3
7F78EC0A 070790EA 0520C0E3 8F71EC78 58821E59 E001FEAE 1ABA70F6 E1A34720
7E1DB471 DCB143B6 81ED4508 31BC7900 C81043E6 4E8D1D3A 6420DB87 17B20412
414A05F5 C34E9C33 62F892B3 254E8492 3B7CFCF8 31D166CE C9159A30 A041D163
0F444147 8EC8F925 07678F1D 1A38C9A2 72C4C68A 2C24A478 9A55A61D 29255464
620B163C 21AA4E46 71030620 2D2EB96C D6A90890 F82DCC5A B57DEED5 CB975FEE
5EBD7DFE F50C1850 F062C58D 0F164C98 51F266CD 8D1F364C F8628086 B3D0F908
D881D75C AE417C15 22868EAD 18328B0B EDB3488E 0C983170 E6EDB307 0FCAD838
FF60BC63 40B688C9 072B415E 90B16351 F266CF85 CF3E10F5 CB2C1103 982FB0D8
136A2F49 9C3674EC F092366F 05AF1624 8E681A88 482A8310 41CB822F 820C7E49
2E109A98 3133C388 7FE8825C C08F453F 4519248A 64BAC423 965A5900 30424E70
72671F54 9110C711 00F9968B 99640890 E1943E24 C0334D07 34E0B34F 0F340134
41174421 B4431F44 41354517 5461B547 1F548136 49176461 F1990408 807A1C74
0800A741 0A1C85A3 170871E4 248370D1 872D1A76 E977ED14 70C1821C 967EB937
ED9A70C1 A7CA1E42 3944AC84 1C6870CA 833EC862 8D872C58 E40E885C 1CF1B747
3FD4833E 47372446 8B1E6649 0502192C E0A22F00 2EA8C3EA 8F24A8F1 019A56F0
FF81C904 1E4064F4 031E58E0 63041C48 64F4094D 48E082D8 45A0B106 8D0C48D0
4A841C98 E0C1DD00 192514DA 26F8D34A 02489844 CF095B04 95F0472C 51068A99
66A17077 D9608950 AB053685 26B8536F 85463955 679566B9 576F9586 3A5967A5
A6BA5B6F A5C63B5D 67B5E6BB 5F6FB5C6 BB850081 F5B14F1F 74F52618 3E3163A2
1310C947 2E187AE9 621D1B71 C1172FD9 2F8C972E 1446F091 82944AF0 2582173A
D8B46B0D 127873ED 046099D1 9749372E 989E4B31 F4D3DE89 20B002AC 0C2EA0B3
4E8F14A8 3436841C 38A20608 1E70B4B3 041058E0 A219266E A2066446 6E99358A
289891E4 89106815 B301A58E 3161DD08 5D65901C 280C1070 C00770B5 1012777D
FFE57750 6BB8542B 6DA7B6EA BB6FAFB6 0B3C61B7 C62BBC63 BFC64B3D 65B7D66B
BD67BFD6 8B3E69B7 E6ABBE67 B5CD9A72 4F5EC502 1E8E40A0 44E88970 E9970D9A
73A417AD 117ED1A7 ED107C80 96028A2C F0534805 38115484 9B400158 D1973A39
E402ED19 262D3ECF 1BE4C603 624CE0C3 0B062AC8 238C809F 70938614 4D98F127
793630B4 B8E545E0 032C0B28 011AD988 1C684145 6B445891 C48F9350 E4C2D912
354185ED 0831B4A5 DA28F86A BB7203AE 9A9A9AAF 7D06DE63 FFC74F3D 75F7D76F
BD77FFD7 8F3E7FA1 FE277FE0 0E7CEBB3 1750D085 EA407C94 07883408 2E867C93
EC15F077 853418E4 0B48D02A 0C30E103 26D03A81 5C61470E 8083CB12 61B14C70
FFE34002 08004805 48324216 907480C0 060238B1 8D063482 4E0488B3 091EA0C4
0B1C51CC 0F5093CF 04E02803 40C0A216 2002A90E 40D18914 70050828 31CF04A0
B7002451 A30D18A4 CE18F0C7 0B4C41D6 0F2831CC 0AA0B707 2C906308 8042EC0E
70628710 72C21B78 D2AF1A51 B6CC4462 6D8DA8C4 841E70E4 0740036A 13D0A68F
240077C9 6003C70D 58644025 09384246 12D09784 44622519 B8464632 D19F8484
64252939 4A4652D2 9794C466 2539B94E 4672D29D 50F18D1F E8200F54 80F384AC
850C1AB0 F4815831 2D13F897 0D3ED1FE 0474D21D 10E0C5EB 36B1C988 24F1460C
48E10F0E 903C4638 32ED07CC E4C60D71 82C35280 D48FC486 2A0F818D 0C68324A
FF0F2CB3 891890C4 891A91EE 093CD16E 16C0888F 18824413 3015CC1B 21BE4150
30D21690 E4093D90 25C332F1 6F0E7097 E61BA0BE CA202206 1E407288 2A21C90E
4CE14A05 50E34B2A A8E70682 34331488 F1022001 0C0A6CD1 5F8C7410 8F0A80C8
0E8674D3 AF150968 454A3252 9694D4A7 25496A45 5AB25696 B4D5AF25 896C456A
335A96D4 D6A735C9 6C4B80E3 8D3E82B4 910835AF 2259D987 2C010111 F0578A30
E14F06A2 C21695F8 956A3AA1 980B2851 4F0798B4 002C8907 8F0C6059 98243524
35CA0D4F 58051B1A D0260122 41034338 C0460868 34891A01 278918C1 AE028813
4D2CE9E7 0E38F16F 025468EB 3931A05B 40010B08 58D22618 F0858FBE 816C0038
FFD2EE10 D07F4F3C B3D21E70 81CF5B61 55024491 A51C0D92 AF1C6086 88184144
1888D488 27A171D1 5A64131F A58D6C65 6B3B5AD6 D6D6B7B5 CD6E657B BB5ED6F6
D7BFB50E 60758B3C 52E617D8 B7C54E62 759BBC52 EEE4B7A3 D025A92F 38245830
E0E60C78 F5CB3AE1 4F08AEC2 B698B407 C930C11D 0E44D008 06504500 2E616B0D
06406405 08562333 0077C1B6 D7B4856D 85C95761 A6524412 CA053812 4C082178
8F6A71E7 048040F9 28A09701 7A837C06 88C30616 C0978A2C 816F05B8 90738D01
86460F81 86094024 478D2C21 6B0F81EA 0858A580 201C560E 3C51AC08 5823CB8F
1B475720 02C71C7C B8654500 318D4037 D7CF3602 70958C34 622719D8 C7464272
FF996BB9 890CE157 CF3D0A6A 2570CA47 20D3A694 BCB56009 08DE867C C30A1690
514D0811 3A8D50C1 29932030 810A00F1 C012F19B 16F58378 01FB76D1 68A5501E
FDA14D04 60340434 12AA0F30 30BC14E0 E409241A D0D78692 01201DB8 66473AD1
D48E2475 1AA07DCF 1CC04B8C B0F54547 5BE468EE 40431855 0578A54D 3A62579A
D4D7A645 7AA55DBA 6657BAD5 DFA6857C A56D3B6A 57DAD6D7 B6C57EA5 7DBBEA5B
62A9C874 8E2497AB 9A4C10F0 C51998D6 083AD18E 0102799B C7E8F6C1 0DB1E488
18B0C117 B07506A3 618F8304 A9D993FD 964832C1 17683F43 8B1CD807 003641A8
6E309282 1B884405 22119889 4C514E8E 50C77EB5 FDBF6E77 FBDFDFFE D7B5A50E
FF307136 51EC0EA8 8589B1B1 04D00003 849E3883 4A242E31 7A875CD2 E717C876
C53EB17E 877CD3EF 170978C5 4E327297 9CD4E727 497AC55E B27697BC D5E72F83
8F04F80C 068F8050 0D1446C7 0C50730A 4852E50D E810210D 086E037C 93ED1ED8
108620A0 5C446023 C384E68A F339A11E 047BAB50 12586735 2AF04986 4C226113
90D3C514 1D7D4147 9DDCE767 4B7AD5DE B6707AC1 011F678B 322A0DE7 0540F203
D6EE7338 0D1EEB08 8F62CFEF 770C70E5 0F3872C7 1ED0F787 4C72E51F B876C73E
D1FF878C 74E52F39 7AC75ED2 F797CC76 E53F39F8 9FCCB6E2 2CB93E30 91F98720
B1411E78 F9F93A08 0DE2A383 4BB0F8F2 F31AD0E8 88543DF9 E157CDB8 01914D0E
FF68C340 03A80306 D941A606 4C22411C 80E9F22A 903906EB E1A01A70 8E74F5AF
3D7AE75F DAF2DF33 C42A016A 02402105 1EA00F38 FD119D6C 4B3CB9E7 7CCB73CF
1E178DC7 BFDDFFE7 8F7CF5EF 3F7AF7DF DEF7F7CF F0EB3F20 0A9F7BD4 98377087
28538E30 E30F6007 01700786 78378378 67877847 8F508608 00728C48 538728E4
8850460C 70108000 E0CE04F0 CF0401C0 14114014 560A60E6 0C601007 58C30240
43815025 0548F306 48E18E10 73073082 0228F38E 38628948 B18E14F1 CE145480
2412C024 65822432 C32442C4 2432C458 C58260D5 0248C307 50660F04 100460B2
4D609702 70278768 96010056 8008D040 60100F50 F18830D4 833443C4 3453C534
FF63C634 73C73483 C83493C9 34A3CA34 B3CB34C3 CC34D3CD 34E3CE34 F3CF3404
C04414C1 44E3C830 F10F5010 006003CF 04100C70 C7046083 07487205 48E18A68
D60570A7 87704787 78978470 770B60B4 0B48448E 30540748 858560D0 CD0C11C5
54654654 06896831 C960750C 20248448 15064081 CB18E108 28228E5C 638F5CB4
8B40E081 6426C16C A1C36C36 C75056C5 6466C664 76466416 072CA20E 30268760
27097807 0E68078D 6C070D60 D60C60E6 0E68E241 18544134 23C830E2 847457C5
7467C674 77C77487 C87497C9 74A7CA74 B7CB74C7 CC74D7CD 74E7CE74 F7CF7408
C08418C1 8428C284 F7434444 454455CE 0C64C74C 800748B1 0548820B 68868870
FF878978 778C84A7 8170C086 28C28C28 33853074 09001082 9C65C394 494F0444
C854750F 38A5C158 64064082 8B48630B 14828E28 D48D48E2 8D9C63CC 94F94F94
5580A41A C0AC5582 A43AC3A4 4AC55875 8864A48D 30B18850 074D6CD6 C074E609
70AAC960 03CD0C03 C13C23CD 20FACFA4 0BC0B41B C1B42BC2 B43BC3B4 4BC4B45B
C5B46BC6 B47BC7B4 8BC8B49B C9B4ABCA B4BBCBB4 CBCCB4DB C9B448C4 4C544A24
744468F0 0740E105 48D10850 A70A70C8 44700700 70470878 170E4844 802C1503
5446858C 49CCCC55 C59407CE 40438D30 B5C648B4 07306387 20040104 04063074
0FA48302 44734E08 558C5854 8138810F 58760684 39C00056 0134F245 44E0CDAC
FF374D10 1EC1E42E C2E43EC3 E44EC4E4 5EC5E46E C6E47EC7 E48EC8E4 9EC9E4AE
CAE4BECB E4CECCE4 DECDE4EE CEE4FECB ECEB4584 64C0CC00 4E18620B 48F50A70
8705CCC8 44701786 70170F60 B4872872 05D4F509 08014CC4 DCCCCC85 0060D64E
68858448 13882815 0738B40C 482D4048 150548B1 0AFCC9C8 38C58805 90D80504
8A05B0DA 05AFCC05 D0DD05E0 5D05710D 48C58338 520610BD 4F50F500 60415060
F58850E5 0315EDC9 60CA40EC 23CFE4A1 DA15B1DB 15C1DC15 D1DD15E1 DE15F1DF
1D3EC0FC FB46842F C7306305 40E48718 D784785F 4C84D444 04968A60 C0863075
074831DC FCDFCC25 314E6056 0F587308 20B18228 D20D10FA 41EC6B4A 1D668D50
FF638510 B18D1875 CCC481D9 60C70E04 608B00A0 8B35C3DC 35D3DD35 E3DE35F3
DF3504D0 4514D145 24D24534 D34544D4 4554D545 64D64574 D74584D8 4594D945
64DB0060 0E04C788 350CC74C E40B5082 0740E488 6096062D 4C4725A7 8478718A
40B48838 F0090880 8308C2D8 5501CD2D E2DF25B1 8D48D285 DC135748 8ECC10F5
DF5506D0 6516D165 06D43588 4B18820F F483581D 93D008A3 5A4586D8 6596D965
A6DA65B6 DB65C6DC 65D6DD65 E35B45C4 5D4522D7 44740040 740D40B6 09608785
FC25D970 A7887857 8A4890CF 48F08800 06085595 DB7D0082 00815560 368E40E1
8D18838F 40838F40 058C1083 026548D4 8558558D 66884CB1 8D188201 00CAC49C
FF83D66D A35C10C8 DC85D8DD 85E8DE85 F8DF8509 D09519D1 9529D295 39D39549
D49559D5 9569D695 79D79589 D89599D9 95A9D695 F6D008C4 581DD454 60758E95
E40968A7 847D2555 FC478D60 85865874 0B58E40F 40708800 274C7595 5300985E
7DE48630 08DC1873 0F558387 30838EA5 FADFA50B D0B51BD1 B52BDFAD 068E4094
C828220D FC65CA85 A3DB08A9 D8B59BD9 B5ABDAB5 BBDBB5CB DCB5DBDD B5EBDE8D
B9DC9D98 DFDC0C4E 50740748 A68328A7 84C45C46 7D2A5850 E48820C5 DEA5A758
ADB75400 E04AADD2 0820050F 485A5838 B04F400D D0D51DD1 D52DD2D5 3DD3D51D
DB088507 50638228 838300B7 54947B57 6DB082B5 BDDBD5CD DCD5DDDD D5EDDED5
FFFDDFD5 0ED0E51E D1E52ED2 E53ED3E5 4ED4E55E D5E50BDF B50751C5 E4DB4075
8C40B60F 68C4C970 CED47057 090C020A 1CD28C10 F481106B 5ACD4944 00855E7D
850B5822 8F48B0C5 AD858858 B0C7F59F D9F5AF58 FDE48BF5 CFDCF5DF DDF5EF5C
F5900F2D D5055883 03088DD3 9C9DDA35 6ED40650 E50660E6 0670E706 80E80690
E90E2E57 E5D9D075 468850D1 0C10E5D2 18D60328 A7801687 0F60E488 10D38605
748B0446 85685602 FDC253FD 00006036 8858D50D 40838858 51DB0C51 DAF5E1EE
16F1EF1E E1E800F5 89502602 85300308 56593D7B 54D562E6 2672E726 82E82692
E926A2EA 26B2EB26 C2EC26D2 ED26E2EE 26F2EF26 03E03E1D 5B0E0C50 3C0C4118
FF8502C4 630630E4 8F5015DA 78978860 E4862802 0E1860D7 38315854 71EDF481
6916A165 58B007AD 8007A511 811034E3 4644E446 34602664 6F16A752 26C58F40
110426A8 566D7BDE F5C4EC46 D4ED46E4 EE46F4EF 4605E056 15E15625 E25635E3
5645E456 55E55665 E65675E1 5623ED9D 118F0873 85386286 20128D18 218A68F5
8D68D60E 48E38330 718AF4C1 8E406162 78D3E85D 64C51EC7 836076E7 66766360
96E966A6 EA66B6EB 66C66A66 86686E64 C568C78C 7045C1FD 11CD04B2 C0085606
08C78E50 57E57667 E67677E7 7687E876 97E87E95 8A76B7EB 76C7EC76 B76C50E7
EE76E763 DDEF5F76 F76876D7 E28E9502 8638EC76 18E58618 E286686C 5848E88E
FF88E786 98698687 E786A8EA 8EA76C86 E8EE86E7 6786686D 8EA7EB86 68E75629
6F8649E4 9659E78E C70F78FD C64C11C3 60958E40 830A0071 8B18510D 30338340
E38A28D3 87208207 10718416 E582A6E5 8BC41CD4 6E39C684 B2CC667A E7A68AE8
A6368566 61EC0417 E17EE04C 70F78C78 59EEA6FA EFA6E864 8EC7EF46 19E2BE38
E9764BE4 B65BE4B6 3B6D7EE1 E6B6D8E5 B69BE9B6 9BE7B6D7 69BEC8EC 763DD1BD
82E786AB EFB60CE7 7E696F0C 61611C91 E858730A 00D08B96 D3894833 8548C40E
48220F50 C18C18D2 0050C1E8 50C50744 D045AE49 C29C2949 A61DE1DE 7A6336B2
CEC6DC44 60E0CF6E DA69507D E7D68DE8 D69DE9D6 ADEAD6BD EADE6469 FDCB6C76
FF2B68B6 FDEBDE8D EE16ADEC DE7F50E6 3EE3E64E 6BDE2862 E66EE858 1EE6EECD
E4E6AD63 15AE6AEE 9EEAE6CE ECE6DEED E6EE68E6 FEEFE6E1 6DA637EB A6E0441D
C1EB3510 4638E18B 40E48D60 80076856 8E2CDD40 601F5014 896FCE39 C415DFED
F6EFEEF6 FFEFF600 7DF68E52 F6114554 554F7856 00B650F5 0FEAE4EE F4E7E60F
E8079FDD EEE16EE6 DEEA07B0 FC07315C 07D0FE07 F0FF07A0 7E160170 179077EE
9DE21F21 F11751F5 17B0F376 03CC70E0 C2C6BFE4 4CC1E730 C18B10A0 0E00058A
60010010 960B60E4 81081002 1034E300 4D6C9574 4CFE5A60 D662F007 72F727DF
66276272 FD276100 008C7061 FC27D2F1 1F2BEEBE 096D7EDD EB7660F1 3723F596
FF09E237 43F43753 F59EB086 3773F63F 78E5ED73 F73F53FA 3FE7E060 0085D620
FCACD0FE 48608110 700708B6 08688605 CD320F68 10800090 02102180 60307527
84F84771 E66D068B 4592FB47 C4FC47D4 FD47E4FC 4782741D E4F05715 F15725F2
5735F35F 62FF4755 F55FEF64 5775F757 D47FF685 F85F657C 47657827 54EC57D5
FD57E5FE 57F5F118 008DAECC C29451D9 A604F046 210D70E4 0F60F568 58B60568
B08460D7 0747C459 47B6FB6F CC481FA6 7E78100C 00F6FF67 07F07717 F17727F2
7737F377 47F47F47 F46067F6 7777F777 87F87777 7D70A7FA 77B7FB77 C7FA7764
FD7FD7FC 77D70E77 08F08718 F18728F2 87187F77 38F48758 F58768F3 87F7F787
FF88F887 98FB7797 797757FB 87C8FC87 D8FD8F07 F218E780 00D67F6E 20755CD7
5660108B 088464C6 F25C0874 8E287580 68E7EC70 5D68E5C6 7CDCD3FA 97A24BFE
85D06800 00000103 200AF0A7 1AF1A72A F2A73AF3 A74AF4A7 5A70AFE1 F6A77AF7
A78A77AF 0189A7AA FAA7BAFB A7AA7B00 DAFDA7EA FEA7FAFD AFD780B7 1BF1B72B
F2B71BF3 204BF4B7 5BF5B76B F6B77BF7 B78BF8B7 9BF9B7AB FAB7BB73 B7CBFCB7
DBFDBFDB FFA7FBFF B70CF0CF DA7CA72C F2C73CF3 C74CF4CF 9AFD78C3 7D6F5549
ADD04815 66066056 0C50F50F C574853E BFD2A626 0260766C 9DC0468C B6FC7806
866D9358 D54D74DF B5F5D76D F72FEFC3 1D838018 908500AD FAD7BDFB D7CDFCD7
FFDDFDD7 EDFED7FD FFD70EF0 E71EF1E7 2EF2E73E F3E74EF4 E75EF5E7 6EF6E77E
F7E78EF4 EF908018 83051506 8EF43F67 1571DEF6 9F5CFD73 0B17C18F E7CF5C16
DE6657AE E41D0089 68070970 CA451564 C0D7F0C2 009FF9F7 9F7EC6BF FBF7CFFC
F7DFFDF7 EFFEFFDF 7080468C 200EBC71 02FD2B30 A07123C6 8E0F124C 88217225
CA861F22 6CC8A173 27CE8E1F 328C0922 7429C296 2F3E2338 9F0F5001 810E52CC
798F662D C990C448 88111167 2FC11324 400B0AAC 6821D1A2 0E822D4A A4500D41
0139AD43 E6CD6A50 0101BE86 C4898C69 9049AE5F B28D0B26 7C29D2B6 6FCE7597
259C19BC 6CD2C1CD 8B277E2D DAB67FE2 EDCBA77F 2FDEBE7F F20E0C28 7031E2C6
FF8F032E 4CA87133 E2CCD2B1 B59AA69C 9A59A079 C63430A9 FE17E20E 9D33A53B
1E0CAC39 73D0AE4B C73D6536 589E43B6 8E8D2B76 3D6E62F8 C5DECDAB 773FEEDE
BF730F0E 2C7831F2 E6CF832F 4EE59237 36E69527 9E8E5A9A 157A6C99 37574DBA
D0BCB1DF 53CDAEAA 22208DEC A40F5F1C B69C6D3B F6FEEFD3 CF8F2F7E 3DFAFCE5
F1EF4681 CE3FFEFE FFF72310 A0830218 50A18702 2890A28B 0238D0A3 8F024811
A4831258 51A58712 6891A68B 1A288142 3AF0889C 4039F0E3 8FC239FC 238F400B
22B8B2A0 0F2A000C 8C80C840 118D8736 4003AE82 04B8D3AF 8C2A00BC 403DC8E3
10260F8C 32994717 F073042F 8C360020 0237D853 59859752 6995A69B 5279D5A7
FF9F5289 B52C2162 9956A997 62A996AA 9B62B9D6 AB9F62C9 17AC9372 D957AD97
7679362E 987AE965 22252093 522C8156 B89C8539 702A9822 A8503AD8 A3AF824A
19A4A392 5A5964A3 64913606 1B7C8197 C81F928A 1AA8A3A2 9A5AA9A7 A2AA9AAA
ABA2BADA ABAFA2CA 1BACA3B2 DA5BADA7 B2EA9BAE ABB2DAE9 EE18506A A96BAA8A
2ACBA9AC 7061B408 14845152 46332223 F221A208 A868EC17 D26B7D28 1BD27BDD
A7BFD28B 1EA8B3E2 9BFD6D12 80D1484D 184C9B57 8BBFE2CB 1FACB3F2 DB5FADB7
F2EB9FAE BBF2FBDF AFBFF20C 10B0C303 1C50B1C7 032C90B2 C30B02BE 6D1480D1
D03BB5EE 6B2885C7 136C9173 C303BB57 87BC7C81 AEE71550 729C4333 2EB83D8A
FFCF26C2 8104084C 6B168219 40CC28C0 22801263 742184D1 8D6D1198 02B40EC6
A8929374 24846B94 B2DB433D D4B3DF43 4D15B4D3 535D55B5 D7536D95 B6DB537D
D5B7DF53 8D16B8D3 639D56B9 DF5B7A36 0F169831 6D0727D0 909FCA84 D053BC0B
C9C45347 0CCBDABB BCE02380 0D61B812 80518780 2B701225 84188452 88831880
4E19B4E3 935E59B5 E7936E99 B6EB937E D9B7EF93 8E1AB8E3 A39E5AB9 E7A3AE9A
BAEBA3BE DABBEFA3 CEBA7BD0 B0405270 3B2AAC3D CB88B060 6D0D1D3F 5B570D11
1F5C1874 2F9EE1E4 82F09343 1D443ED8 73BD04F3 D35F5DB5 F7D36F9D B6FBD37F
DDB7FFD3 8F1EB8F3 E39F5EB9 F7E3AF9E BAFBE3BF DEBBFFE3 CF1FBCF8 EB825FB7
FF3FB873 1DC635DC 53DCCB84 DC438A12 00108F22 916D8848 02218904 240120F0
45813C81 2F001CC3 072A2159 085040A2 1F2096CE 3C80648A 74D30400 2C11290B
4862C312 A0358A2C 512B0B58 E2C712C0 36823C91 2D0B6863 CB12E037 8A3CD12F
0B78E3CF 12013882 44C12802 40618014 806F1748 D6453EA1 1C810253 6A13D006
800081AF 08004072 87A8354E 16F0360E 30618F05 5072451A A12D032E 116F10E0
07870140 BF873EE3 C2007C93 2D1BE867 CB32E13F 8A7CD32F 1BF8E7CF 32023092
8C14212B 0968C342 22319A8C 54232B19 E8C74242 32998C43 6215A10D 86260320
010092E4 3AA8654B 68310116 1C15292B 49FB007C 93EC1DE0 078830C1 020B0843
FFE502BC 952D2B69 6BCB52E2 379ABCD5 2F2B79EB CF520338 92CC1621 3B896CC3
6223399A CC56233B 99ECC762 433A92D4 56643AA9 6DCF5040 8319C8C7 8623A8D9
40600366 1528A604 06B17483 2680A886 4065A11A 88120324 B3AD12E8 F06D3E80
1D8D6043 06181480 0F3BF9EF CF720430 A20D1821 4B0A60D3 822431AA 0D58234B
1AE0D782 4432A21D 98254B2A 61DB8264 33AA1DD8 27432A6D 0F7A53AA 1C982109
08B9B949 2A000912 B8858E3A A1EE8320 A34C11FC 87AC45E9 2E0996B2 D80BF096
443CB10D 077C8344 A3081A21 5B8A64D3 A22539AA 4D5A235B 9AE4D7A2 453AA25D
9A255BAA 65DBA265 3BAA5DDA 275BBAE5 DFA2853C A26D1BA7 574A520C 08E32F19
3BF810A6 25398F01 0C23A914 E437280C 3867D67A D5398740 96873061 1251AE53
291AF81C 216B0B68 D3C22631 BA8D5C23 6B1BE8D7 C24632B2 9D9C256B 2B69DBC2
6633BA9D DC276B3B E9DFC286 34B2AD1D E76940DC 8664E369 1200D4A0 00F1CAD0
08002817 D0E4040C B16DCBD6 537B1AB5 F6CF2CFA 5D810C53 20BAF04D AA5B8B6C
D3E22739 BACD5E23 7B9BECD7 E2473AB2 DD9E257B AB6DDBE2 673BBADD DE277BBB
EDDFE287 3CB2ED1F 297DBBBC 03EAA675 BA9C080C 00B3BBA0 8CC7BBA0 85E7BBA0
8EF9DBA0 871ADBA0 803ADBA0 894ADBA0 826ADBA0 8B7ADBA0 849ADBA0 8DAADBA0
86CADBA0 8FDADBA0 88FADBA0 811BDBA0 8A2BDBA0 834BDBA0 8C5BDBA0 857BDBA0
8E8BDBA0 87ABDBA0 80CBDBA0 89DBDBA0 82FBDBA0 8B0CDBA0 842CDBA0 8D3CDBA0
865CDBA0 8F6CDBA0 888CDBA0 81ACDBA0 8ABCDBA0 83DCDBA0 8CECDBA0 850DDBA0
8E1DDBA0 873DDBA0 805DDBA0 896DDBA0 828DDBA0 8B9DDBA0 84BDDBA0 8DCDDBA0
86EDDBA0 8FFDDBA0 881EDBA0 813EDBA0 8A4EDBA0 836EDBA0 8C7EDBA0 859EDBA0
8EAEDBA0 87CEDBA0 80EEDBA0 89FEDBA0 821FDBA0 8B2FDBA0 844FDBA0 8D5FDBA0
867FDBA0 8F8FDBA0 88AFDBA0 81CFDBA0 8ADFDBA0 83FFDBA0 8C00EBA0 8520EBA0
8E30EBA0 8750EBA0 8070EBA0 8980EBA0 82A0EBA0 8BB0EBA0 84D0EBA0 8DE0EBA0
8601EBA0 8F11EBA0 8831EBA0 8151EBA0 8A61EBA0 8381EBA0 8C91EBA0 85B1EBA0
8EC1EBA0 87E1EBA0 8002EBA0 8912EBA0 8232EBA0 8B42EBA0 8462EBA0 8D72EBA0
8692EBA0 8FA2EBA0 88C2EBA0 81E2EBA0 8AF2EBA0 8313EBA0 8C23EBA0 8543EBA0
8E53EBA0 8773EBA0 8093EBA0 89A3EBA0 82C3EBA0 8BD3EBA0 84F3EBA0 8D04EBA0
8624EBA0 8F34EBA0 8854EBA0 8174EBA0 8A84EBA0 83A4EBA0 8CB4EBA0 85D4EBA0
8EE4EBA0 8705EBA0 8025EBA0 8935EBA0 8255EBA0 8B65EBA0 8485EBA0 8D95EBA0
86B5EBA0 8FC5EBA0 88E5EBA0 8106EBA0 8A16EBA0 8336EBA0 8C46EBA0 8566EBA0
8E76EBA0 8796EBA0 80B6EBA0 89C6EBA0 82E6EBA0 8BF6EBA0 8417EBA0 8D27EBA0
8647EBA0 8F57EBA0 8877EBA0 8197EBA0 8AA7EBA0 83C7EBA0 8CD7EBA0 85F7EBA0
8E08EBA0 8728EBA0 8048EBA0 8958EBA0 8278EBA0 8B88EBA0 84A8EBA0 8DB8EBA0
86D8EBA0 8FE8EBA0 8809EBA0 8129EBA0 8A39EBA0 8359EBA0 8C69EBA0 8589EBA0
8E99EBA0 87B9EBA0 80D9EBA0 89E9EBA0 820AEBA0 8B1AEBA0 843AEBA0 8D4AEBA0
866AEBA0 8F7AEBA0 889AEBA0 81BAEBA0 8ACAEBA0 83EAEBA0 8CFAEBA0 851BEBA0
8E2BEBA0 874BEBA0 806BEBA0 897BEBA0 829BEBA0 8BABEBA0 84CBEBA0 8DDBEBA0
86FBEBA0 8F0CEBA0 882CEBA0 814CEBA0 8A5CEBA0 837CEBA0 8C8CEBA0 85ACEBA0
8EBCEBA0 87DCEBA0 80FCEBA0 890DEBA0 822DEBA0 8B3DEBA0 845DEBA0 8D6DEBA0
868DEBA0 8F9DEBA0 88BDEBA0 81DDEBA0 8AEDEBA0 830EEBA0 8C1EEBA0 853EEBA0
8E4EEBA0 876EEBA0 808EEBA0 899EEBA0 82BEEBA0 8BCEEBA0 84EEEBA0 8DFEEBA0
861FEBA0 8F2FEBA0 884FEBA0 816FEBA0 8A7FEBA0 839FEBA0 8CAFEBA0 85CFEBA0
8EDFEBA0 87FFEBA0 8010FBA0 8920FBA0 8240FBA0 8B50FBA0 8470FBA0 8D80FBA0
86A0FBA0 8FB0FBA0 88D0FBA0 81F0FBA0 8A01FBA0 8321FBA0 8C31FBA0 8551FBA0
8E61FBA0 8781FBA0 80A1FBA0 89B1FBA0 82D1FBA0 8BE1FBA0 8402FBA0 8D12FBA0
8632FBA0 8F42FBA0 8862FBA0 8182FBA0 8A92FBA0 83B2FBA0 8CC2FBA0 85E2FBA0
8EF2FBA0 8713FBA0 8033FBA0 8943FBA0 8263FBA0 8B73FBA0 8493FBA0 8DA3FBA0
86C3FBA0 8FD3FBA0 88F3FBA0 8114FBA0 8A24FBA0 8344FBA0 8C54FBA0 8574FBA0
8E84FBA0 87A4FBA0 80C4FBA0 89D4FBA0 82F4FBA0 8B05FBA0 8425FBA0 8D35FBA0
8655FBA0 8F65FBA0 8885FBA0 81A5FBA0 8AB5FBA0 83D5FBA0 8CE5FBA0 8506FBA0
8E16FBA0 8736FBA0 8056FBA0 8966FBA0 8286FBA0 8B96FBA0 84B6FBA0 8DC6FBA0
86E6FBA0 8FF6FBA0 8817FBA0 8137FBA0 8A47FBA0 8367FBA0 8C77FBA0 8597FBA0
8EA7FBA0 87C7FBA0 80E7FBA0 89F7FBA0 8218FBA0 8B28FBA0 8448FBA0 8D58FBA0
8678FBA0 8F88FBA0 88A8FBA0 81C8FBA0 8AD8FBA0 8FFBFBA0 881CFBA0 813CFBA0
8A4CFBA0 836CFBA0 8C7CFBA0 859CFBA0 8EACFBA0 87CCFBA0 80ECFBA0 89FCFBA0
821DFBA0 8B2DFBA0 844DFBA0 8D5DFBA0 867DFBA0 8F8DFBA0 88ADFBA0 81CDFBA0
8ADDFBA0 83FDFBA0 8C0EFBA0 852EFBA0 8E3EFBA0 875EFBA0 807EFBA0 898EFBA0
82AEFBA0 8BBEFBA0 84DEFBA0 8DEEFBA0 860FFBA0 8F1FFBA0 883FFBA0 815FFBA0
8A6FFBA0 838FFBA0 8C9FFBA0 85BFFBA0 8ECFFBA0 87EFFBA0 80000CA0 89100CA0
82300CA0 8B400CA0 84600CA0 8D700CA0 86900CA0 8FA00CA0 88C00CA0 81E00CA0
8AF00CA0 83110CA0 8C210CA0 85410CA0 8E510CA0 87710CA0 80910CA0 89A10CA0
82C10CA0 8BD10CA0 84F10CA0 8D020CA0 86220CA0 8F320CA0 88520CA0 81720CA0
8A820CA0 83A20CA0 8CB20CA0 85D20CA0 8FFB1CA0 881C1CA0 813C1CA0 8A4C1CA0
836C1CA0 8C7C1CA0 859C1CA0 8EAC1CA0 87CC1CA0 80EC1CA0 89FC1CA0 821D1CA0
8B2D1CA0 844D1CA0 8D5D1CA0 867D1CA0 8F8D1CA0 88AD1CA0 81CD1CA0 8ADD1CA0
83FD1CA0 8C0E1CA0 852E1CA0 8E3E1CA0 875E1CA0 807E1CA0 898E1CA0 82AE1CA0
8BBE1CA0 84DE1CA0 8DEE1CA0 860F1CA0 8F1F1CA0 883F1CA0 815F1CA0 8A6F1CA0
838F1CA0 8C9F1CA0 85BF1CA0 8ECF1CA0 87EF1CA0 80002CA0 89102CA0 82302CA0
8B402CA0 84602CA0 8D702CA0 86902CA0 8FA02CA0 88C02CA0 81E02CA0 8AF02CA0
83112CA0 8C212CA0 85412CA0 8E512CA0 87712CA0 80912CA0 89A12CA0 82C12CA0
8BD12CA0 84F12CA0 8D022CA0 86222CA0 8F322CA0 88522CA0 81722CA0 8A822CA0
83A22CA0 8CB22CA0 85D22CA0 8EE22CA0 87032CA0 80232CA0 89332CA0 82532CA0
8B632CA0 84832CA0 8D932CA0 86B32CA0 8FC32CA0 88E32CA0 81042CA0 8A142CA0
83342CA0 8C442CA0 85642CA0 8E742CA0 87942CA0 80B42CA0 89C42CA0 82E42CA0
8BF42CA0 84152CA0 8D252CA0 86452CA0 8F552CA0 88752CA0 81952CA0 8AA52CA0
83C52CA0 8CD52CA0 85F52CA0 8E062CA0 87262CA0 80462CA0 89562CA0 82762CA0
8B862CA0 84A62CA0 8DB62CA0 86D62CA0 8FE62CA0 88072CA0 81272CA0 8A372CA0
83572CA0 8C672CA0 85872CA0 8E972CA0 87B72CA0 80D72CA0 89E72CA0 82082CA0
8B182CA0 84382CA0 8D482CA0 86682CA0 8F782CA0 88982CA0 81B82CA0 8AC82CA0
83E82CA0 8CF82CA0 85192CA0 8E292CA0 87492CA0 80692CA0 89792CA0 82992CA0
8BA92CA0 84C92CA0 8DD92CA0 86F92CA0 8F0A2CA0 882A2CA0 814A2CA0 8A5A2CA0
837A2CA0 8C8A2CA0 85AA2CA0 8EBA2CA0 87DA2CA0 80FA2CA0 890B2CA0 822B2CA0
8B3B2CA0 845B2CA0 8D6B2CA0 868B2CA0 8F9B2CA0 88BB2CA0 81DB2CA0 8AEB2CA0
830C2CA0 8C1C2CA0 853C2CA0 8E4C2CA0 876C2CA0 808C2CA0 899C2CA0 82BC2CA0
8BCC2CA0 84EC2CA0 8DFC2CA0 861D2CA0 8F2D2CA0 884D2CA0 816D2CA0 8A7D2CA0
839D2CA0 8CAD2CA0 85CD2CA0 8EDD2CA0 87FD2CA0 801E2CA0 892E2CA0 824E2CA0
8B5E2CA0 847E2CA0 8D8E2CA0 86AE2CA0 8FBE2CA0 88DE2CA0 81FE2CA0 8A0F2CA0
832F2CA0 8C3F2CA0 855F2CA0 8E6F2CA0 878F2CA0 80AF2CA0 89BF2CA0 82DF2CA0
8BEF2CA0 84003CA0 8D103CA0 86303CA0 8F403CA0 88603CA0 81803CA0 8A903CA0
83B03CA0 8CC03CA0 85E03CA0 8EF03CA0 87113CA0 80313CA0 89413CA0 82613CA0
8B713CA0 84913CA0 8DA13CA0 86C13CA0 8FD13CA0 88F13CA0 81123CA0 8A223CA0
83423CA0 8C523CA0 85723CA0 8E823CA0 87A23CA0 80C23CA0 89D23CA0 82F23CA0
8B033CA0 84233CA0 8D333CA0 86533CA0 8F633CA0 88833CA0 81A33CA0 8AB33CA0
83D33CA0 8CE33CA0 85043CA0 8E143CA0 87343CA0 80543CA0 89643CA0 82843CA0
8B943CA0 84B43CA0 8DC43CA0 86E43CA0 8FF43CA0 88153CA0 81353CA0 8A453CA0
83653CA0 8C753CA0 85953CA0 8EA53CA0 87C53CA0 80E53CA0 89F53CA0 82163CA0
8B263CA0 84463CA0 8D563CA0 86763CA0 8F863CA0 88A63CA0 81C63CA0 8AD63CA0
83F63CA0 8C073CA0 85273CA0 8E373CA0 87573CA0 80773CA0 89873CA0 82A73CA0
8BB73CA0 84D73CA0 8DE73CA0 86083CA0 8F183CA0 88383CA0 81583CA0 8A683CA0
83883CA0 8C983CA0 85B83CA0 8EC83CA0 87E83CA0 80093CA0 89193CA0 82393CA0
8B493CA0 84693CA0 8D793CA0 86993CA0 8FA93CA0 88C93CA0 81E93CA0 8AF93CA0
831A3CA0 8C2A3CA0 854A3CA0 8E5A3CA0 877A3CA0 809A3CA0 89AA3CA0 82CA3CA0
8BDA3CA0 84FA3CA0 8D0B3CA0 862B3CA0 8F3B3CA0 885B3CA0 817B3CA0 8A8B3CA0
83AB3CA0 8CBB3CA0 85DB3CA0 8EEB3CA0 870C3CA0 802C3CA0 893C3CA0 825C3CA0
8B6C3CA0 848C3CA0 8D9C3CA0 86BC3CA0 8FCC3CA0 88EC3CA0 810D3CA0 8A1D3CA0
833D3CA0 8C4D3CA0 856D3CA0 8E7D3CA0 879D3CA0 80BD3CA0 89CD3CA0 82ED3CA0
8BFD3CA0 841E3CA0 8D2E3CA0 864E3CA0 8F5E3CA0 887E3CA0 819E3CA0 8AAE3CA0
83CE3CA0 8CDE3CA0 85FE3CA0 8E0F3CA0 872F3CA0 804F3CA0 895F3CA0 827F3CA0
8B8F3CA0 84AF3CA0 8DBF3CA0 86DF3CA0 8FEF3CA0 88004CA0 81204CA0 8A304CA0
83504CA0 8C604CA0 85804CA0 8E904CA0 87B04CA0 80D04CA0 89E04CA0 82014CA0
8B114CA0 84314CA0 8D414CA0 86614CA0 8F714CA0 88914CA0 81B14CA0 8AC14CA0
83E14CA0 8CF14CA0 85124CA0 8E224CA0 87424CA0 80624CA0 89724CA0 82924CA0
8BA24CA0 84C24CA0 8DD24CA0 86F24CA0 8F034CA0 88234CA0 81434CA0 8A534CA0
83734CA0 8C834CA0 85A34CA0 8EB34CA0 87D34CA0 80F34CA0 89044CA0 82244CA0
8B344CA0 84544CA0 8D644CA0 86844CA0 8F944CA0 88B44CA0 81D44CA0 8AE44CA0
83054CA0 8C154CA0 85354CA0 8E454CA0 87654CA0 80854CA0 89954CA0 82B54CA0
8BC54CA0 84E54CA0 8DF54CA0 86164CA0 8F264CA0 88464CA0 81664CA0 8A764CA0
83964CA0 8CA64CA0 85C64CA0 0D779CA0 0DB59CA0 85739CA0 07159CA0 09F09CA0
0B219CA0 03448CA0 0C548CA0 88D38CA0 8CC28CA0 8EF28CA0 81208CA0 00E4DCA0
0163DCA0 086BECA0 00A3DCA0 0034ECA0 0CEFBCA0 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
1DD09280 00000060 87109300 0707E090 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000
        </binaryData>
      </image>
      <image name="B_2_SEC2" templateSection="main">
        <geometryInfo x="1.10102" y="27.53847" width="17.70063"
         height="1.12520"/>
        <generalLayout>
          <conditionalFormat>
            <formatException label="(:P_INFERIOR LIKE &apos;FALSE&apos;)">
              <font face="Courier New" size="12"/>
              <formatVisualSettings fillPattern="transparent"
               fillForegroundColor="black" borderPattern="transparent"/>
            <cond name="first" column="P_INFERIOR" exception="9"
             lowValue="FALSE" conjunction="1"/>
            </formatException>
          </conditionalFormat>
        </generalLayout>
        <advancedLayout formatTrigger="b_2_sec2formattrigger"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="black"
         linePattern="transparent" lineBackgroundColor="black"/>
        <points>
          <point x="0.00000" y="0.00000"/>
          <point x="17.70063" y="1.12520"/>
          <point x="1.10102" y="27.53847"/>
          <point x="17.70063" y="1.12520"/>
        </points>
        <binaryData encoding="hexidecimal" dataId="image.B_2_SEC2">
          
74946483 9316D920 F2007F00 00000000 FFFFFF3F 7FFF2F6F EF2F6FDF 1F5FCF4F
9FFF3F8F EFFE5FBF EE4FAFEC 3E6FDC2E 5F7D8E8F 8D9E9FEC 4E7FDC3E 6FCC2E4F
CC1E3FFC 4E6FEC3E 5F7D9E8F 8DAE9F8D 9E8F9DAE 9FADCEAF 9DBE9FBD CE9FADBE
8FDDDE9F CDCE8F0E FEAFFDEE 9FCE4FAF BE3F9F4F 9FDF3F8F CF8C2E4F 0D6E6FFC
5E5F5DAE 8F4D9E7F 1EFE9F0E EE8F3E0F 9F2EFE8F 6E2FAF5E 1F9F2D8E 6F1D7E5F
0D6E4F2D 8E5F1D7E 4FBE4F9F AE3F8F9E 2F7F5FAF DF4F9FCF CC8E7F8E 4FAF7E3F
9F9E4F9F 8E3F8F6A AB1CAADB 4CBADB4C BAEB4CAA DB3CDE0F 1F8ADB3C 9ADB3C7A
BB1C6FAF BF5F9FAF 3F7F8F2F 6F7F0F4F 5FEE2F3F BEFE0FAE EEFE6FCF DF5FBFCF
6FCFCF5F BFBFCE0F 0FEFEFEF CFCFCFBF BFBFAFAF AF9F9F9F 8F8F8F6F 6F6F5F5F
5F2F2F2F FEFEFEEE EEEEDEDE DECECECE BEBEBE9E 9E9E4E4E 4E1E1E1E DDDDDD8D
8D8D7D7D 7D4D4D4D 2D2D2D1D 1D1D6C6C 6C5C5C5C DBDBDBCB CBCB6B6B 6B3B3B3B
AAAAAA9A 9A9AC9C9 C9B9B9B9 39393929 2929F8F8 F8D8D8D8 C8C8C808 08085757
57474747 070707F6 F6F6E6E6 E6C6C6C6 F5F5F585 85857575 75050505 848484FF
FFFF0000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00000000 00000000 00000000 00000000 00000000
00000000 00000000 00000000 00129F40 00000000 00C20000 0000D920 F2000080
FF003080 C1840B0A 1C388031 A2C58C0B 1A3C7801 32A4C984 1B2A5CB8 8133A6CD
8C1B3A7C F80234A8 C1942B4A 9C398235 AAC59C2B 5ABC7903 36ACC994 3B6ADCB9
8337AECD 9C3B7AF4 D914C8CF 01244B8A 1D3A8439 A2D5AC4B 9A3D7A05 3AA4D9A4
5BAA5DBA 853BA6DD AC5BBA7D FA063CA8 D1B46BCE 65F1042B C51B2558 AC04A254
888CD9B4 7BEADDBB 873FAEDD BC7BFAFD FB0830B0 E1C48B0B 1E3C8831 B2E5CC8B
1B3E7C09 32B4E9CC 8B8089E2 C54BC597 B93A3B7E FC0A34B8 E1D4AB4B 9E3D8A35
BAE5DCAB 5BBE7D0B 36BCE9D4 BB6BDEBD 8B37BEED DCBB7BFE CD66ACC8 9F2B5606
51218C39 B2F5ECCB 9B3F7E0D 3AB4F9E4 DBAB5FBE 8D3BB6FD ECDBBB7F FE0E3CB8
FFF1F4EB CB9F3F8E 3D39F63B 62D099F2 30DA0489 F4FBEBDF BF8F3FBE FDFCFBFB
FFFF0140 820E0840 61860E18 80628A0E 28C0638E 0E380164 821E4841 65861E58
81668A1E 68C1678E 1E789164 0374C1E6 4A136400 82261E0C A8C26B8E 2EB8036C
823EC843 6D863ED8 836E8A3E E8C36F8E 3EF80460 924E0944 61964E19 84629A4E
29C4A19F 08E1678C 1C649182 60095820 85669A5E 69C5679E 5E790668 926E8946
69966E99 866A9A6E A9C66B9E 6EB9076C 927EC947 6D967ED9 876E937E 20088E14
78B17645 975AE948 61A68E1A 8862AA8E 2AC863AE 8E3A0964 A36E2018 0F167CB1
8680A21C 6AC967AE 9E7A0A68 A2AE8A4A 69A6AE9A 8A6AAAAE AACA6BAE AEBA0B6C
FFA2BECA 4B6DA6BE DA8B6EAA BEEACBAD A31C02F7 0E1078A1 286906CE 1B8C62BA
CE2BCC63 BECE3B0D 64B2DE4B 4D65B6DE 5B8D66BA DE6BCD67 BEDE7B0E 68B2EE8B
4E69B6EE 9B1EA900 C6E13CA0 A03CBB0F 6CB2FECB 4F6DB6FE DB8F6EBA FEEBCF6F
BEFEFB00 70C20F0C 4071C60F 1C8072CA 0F2CC073 CE0F3C01 B2C13CAB DE2A8958
C08176CA 1F6CC177 CE1F7C02 78C22F8C 4279C62F 9C827ACA 2FACC27B CE2FBC03
7CC23FCC 437DC63F DC837EC3 3FC04131 B61FB004 70D24F0D 4471D64F 1D8472DA
4F2DC473 DE4F3D05 74D25F4D 4575D65F 5D8576DA 5F6DC577 DE5F7D06 78DB53C0
D3B0A72C 9D867ADA 6FADC67B DE6FBD07 7CD27FCD 477DD67F DD877EDA 7FEDC77F
FFDE7FFD 0870E28F 0E4871E6 8F1E88B0 E8249D61 750E8F3E 0974E29F 4E4975E6
9F5E8976 EA9F6EC9 77EE9F7E 0A78E2AF 8E4A79E6 AF9E8A7A EAAFAECA 7BEEAFBE
9A350C8B 59D04DE6 BFDE8B7E EABFEECB 7FEEBFFE 0C70F2CF 0F4C71F6 CF1F8C72
FACF2FCC 73FECF3F 0D74F2DF 4F4D75F6 D34FC0CC E95C50CD 77FEDF7F 0E78F2EF
8F4E79F6 EF9F8E7A FAEFAFCE 7BFEEFBF 0F7CF2FF CF4F7DF6 FFDF8F7E FAFFEFCF
7FF7FB50 388F34E1 0E0A6800 8103B081 840A2071 8C0C60A3 0F1801C8 0A407284
1CA0A50F 2881CC0A 60738C1C E0A70F38 02C01A80 74842C21 A90F4882 C41AA094
891800E0 0B08704D 08C07684 3CA1AD0F 6883CC1A E0778C3C E1AF0F78 04C02A01
FF78844C 22A11F88 84C42A21 798C4C62 A31F9805 C82A417A 8D4CD08B 090860C0
0461830C 5CE2A71F B806C03A 817C846C 23A91FC8 86C43AA1 7D8C6C63 AB1FD807
C83AC17E 847CA3AD 1FE887CC 3AE17F8C 7CE3ED1B 3075481A 61D3048C 24A12F09
88C44A22 719C8C64 A32F1909 C84A4272 949CA4A5 2F2989CC 4A62739C 9CE4A72F
390AC05A 827494AC 25E72F30 18CC2661 250CAC65 AB2F590B C85AC276 94BCA5AD
2F698BCC 5AE2779C BCE5AF2F 790CC06A 037894CC 26A13F89 8CC46A23 799CCC66
E135509A C30A337A 94DCA6A5 3FA98DCC 6A637B9C DCE6A73F B90E4C52 4350885C
30EA0EC9 8EC47AA3 7D9CEC67 AB3FD90F C87AC37E 94FCA7AD 3FE98FCC 7AE37F9C
FFFCE7AF 3FF900D0 8A0470A4 0D28A14F 0A805182 B02A9A5C 61834F1A 01D88A44
72A41DA8 A54F2A81 DC8A6473 AC1DE8A7 4F3A02D0 9A8474A4 2D29A94F 4A82D49A
A475AC2D 69AB4F5A 92571034 3B0A38A9 AD4F6A83 DC9AE477 AC3DE9AF 4F7A04D0
AA0578A4 4D2AA15F 8A84D4AA 2579AC4D 6AA35F9A 05D8AA45 7AA45DAA A551AAB3
8992F06B AC5DEAA7 5FBA06D0 BA857CA4 6D2BA95F CA86D4BA A57DAC6D 6BAB5FDA
07D8BAC5 7EA47DAB AD5FEA87 DCBAE57F AC75BB6F 066A5380 CA0670B4 8D2CA16F
0B88D4CA 2671BC8D 6CA36F1B 09D8CA46 72B49DAC A56F2B89 DCCA6673 BC9DECA7
6F3B0AD0 DA8693B6 38992D0E 4B8AD4DA A675BCAD 6DAB6F5B 0BD8DAC6 76B4BDAD
FFAD6F6B 8BDCDAE6 77BCBDED AF6F7B0C D0EA0778 B4CD2EA1 7F8B8C51 E6D066A0
286EA37F 9B0DD8EA 477AB4DD AEA57FAB 8DDCEA67 7BBCDDEE A77FBB0E D0FA877C
B4ED2FA9 7FCB8ED4 FAA77DBC ED6FAB71 DB128992 206EB4FD AFAD7FEB 8FDCFAE7
7FBCFDEF AF7FFB00 E00B0870 C40E20B1 8F0C80E4 0B2871CC 0E60B38F 1C01E80B
4872C416 7072066A 408C0B68 73CC1EE0 B78F3C02 E01B8874 C42E21B9 8F4C82E4
1BA875CC 2E61BB8F 5C03E81B C876C43E A1BD8F6C 83EC1BE8 96C50899 A00E7C04
E02B0978 C44E22B1 9F8C84E4 2B2979CC 4E62B39F 9C05E82B 497AC45E A2B59FAC
85EC2B69 7BCC5EE2 B79FBC06 6D2F0066 A60823B9 9FCC86E4 3BA97DCC 6E63BB9F
FFDC07E8 3BC97EC4 7EA3BD9F EC87EC3B E97FCC7E E3BF9FFC 08E04B0A 70D48E24
B1A10D70 899A8061 DC8E64B3 AF1D09E8 4B4A72D4 9EA4B5AF 2D89EC4B 6A73DC9E
E4B7AF3D 0AE05B8A 74D4AE25 B9AF4D8A E45BAA75 DCA635F8 066A7388 5BCA76D4
BEA5BDAF 6D8BEC5B EA77DCBE E5BFAF7D 0CE06B0B 78D4CE26 B1BF8D8C E46B2B79
DCCE66B3 BF9D0DE8 6B4B99D8 3899E31E AD8DEC6B 6B7BDCDE E6B7BFBD 0EE07B8B
7CD4EE27 B9BFCD8E E47BAB7D DCEE67BB BFDD0FE8 7BCB7ED4 FEA7BDBF ED8F6973
4166A158 E7BFBFFD 00F08B0C 70E40F28 B1CF0E80 F48B2C71 EC0F68B3 CF1E01F8
8B4C72E4 1FA8B5CF 2E81FC8B 6C73EC1F E8B7C13E 25899E11 64E42F29 B9CF4E82
FFF49BAC 75EC2F69 BBCF5E03 F89BCC76 E43FA9BD CF6E83FC 9BEC77EC 3FE9BFCF
7E04F0AB 0D78E44F F9FC4190 84052C21 89034892 431E9E05 F8AB4D7A E45FAAB5
DFAE85FC AB6D7BEC 5FEAB7DF BE06F0BB 8D7CE46F 2BB9DFCE 86F4BBAD 7DEC6F6B
BBDFDE07 71B721C9 0104C349 35B82604 3CB1CE0C 7804012A 0108F0CB 0E70F48F
2CB1EF0F 88F4CB2E 71FC8F6C B3EF1F09 F8CB4E72 F49FACB5 EF2F89FC CB6E73FC
9FECB7EF 3F0AF0D3 5E901180 E38D1ED0 86055681 EC0E60A3 8E100118 0148CE76
F4BFADBD EF6F8BFC DBEE77FC BFEDBFEF 7F0CF0EB 0F78F4CF 2EB1FF8F 8CF4EB2F
79FCCF6E B3FF9F0D F8EB4F7A F6CF0400 24F04707 3C912B88 50F24918 D0270B38
4AE16F0D 782FB9FF CF8EF4FB AF7DFCEF 6FBBFFDF 0FF8FBCF 7EF4FFAF BDFFEF8F
FCFBEF7F FCFFEFBF FFFFD701 08208308 40850860 87088089 08A08B08 C08D08E0
8F080181 18218318 418D08E7 0B70A706 70270C60 560100E1 8650C503 60960E60
17037057 07708289 28A28B28 C28D28E2 8F280381 38238338 43853863 87388389
38A38B38 C38D38E3 8F380481 48248348 44854864 87488489 48C38570 370170E6
09603601 0100B360 8A109300 8A109300 DCDCDCDC DCDCDCDC DCDCDCDC DCDCDCDC
DCDCDCDC DCDCDCDC DCDCDCDC DCDC0000
        </binaryData>
      </image>
      <field name="F_DATE1_SEC2" source="CurrentDate" minWidowLines="1"
       formatMask="fmDay Month DD RRRR HH:MI AM" spacing="0" alignment="end"
       templateSection="main">
        <font face="helvetica" size="8"/>
        <geometryInfo x="13.09284" y="27.71397" width="5.55625"
         height="0.42323"/>
        <generalLayout horizontalElasticity="variable">
          <conditionalFormat>
            <formatException label="(:P_INFERIOR LIKE &apos;FALSE&apos;)">
              <font face="helvetica" size="8"/>
            <cond name="first" column="P_INFERIOR" exception="9"
             lowValue="FALSE" conjunction="1"/>
            </formatException>
          </conditionalFormat>
        </generalLayout>
        <advancedLayout formatTrigger="f_date1_sec2formattrigger"/>
      </field>
      <text name="B_PAGENUM1_SEC2" minWidowLines="1" templateSection="main">
        <textSettings spacing="0"/>
        <geometryInfo x="1.37077" y="27.71397" width="6.90563"
         height="0.42323"/>
        <generalLayout>
          <conditionalFormat>
            <formatException label="(:P_INFERIOR LIKE &apos;FALSE&apos;)">
              <font face="Courier New" size="12"/>
            <cond name="first" column="P_INFERIOR" exception="9"
             lowValue="FALSE" conjunction="1"/>
            </formatException>
          </conditionalFormat>
        </generalLayout>
        <advancedLayout formatTrigger="b_pagenum1_sec2formattrigger"/>
        <textSegment>
          <font face="Arial" size="8"/>
          <string>
          <![CDATA[Página &<PageNumber> de &<TotalPages>]]>
          </string>
        </textSegment>
      </text>
      <text name="B_3_SEC2" minWidowLines="1" templateSection="main">
        <textSettings spacing="0"/>
        <geometryInfo x="1.37759" y="28.08418" width="8.31236"
         height="0.37052"/>
        <generalLayout>
          <conditionalFormat>
            <formatException label="(:P_INFERIOR LIKE &apos;FALSE&apos;)">
              <font face="Courier New" size="12"/>
            <cond name="first" column="P_INFERIOR" exception="9"
             lowValue="FALSE" conjunction="1"/>
            </formatException>
          </conditionalFormat>
        </generalLayout>
        <advancedLayout formatTrigger="b_3_sec2formattrigger"/>
        <textSegment>
          <font face="helvetica" size="8"/>
          <string>
          <![CDATA[Sistema de Información Fiscal/Financiera Provincial y Municipal]]>
          </string>
        </textSegment>
      </text>
      <text name="B_4_SEC2" minWidowLines="1" templateSection="main">
        <textSettings spacing="0"/>
        <geometryInfo x="0.50136" y="0.61485" width="3.21283" height="0.39315"
        />
        <generalLayout>
          <conditionalFormat>
            <formatException label="(:P_AUTOR LIKE &apos;FALSE&apos;)">
              <font face="Courier New" size="12"/>
            <cond name="first" column="P_AUTOR" exception="9" lowValue="FALSE"
             conjunction="1"/>
            </formatException>
          </conditionalFormat>
        </generalLayout>
        <advancedLayout formatTrigger="b_4_sec2formattrigger"/>
        <textSegment>
          <font face="Arial" size="4" bold="yes" italic="yes"/>
          <string>
          <![CDATA[DIRECCION NACIONAL DE COORDINACION
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="Arial" size="4" bold="yes" italic="yes"/>
          <string>
          <![CDATA[FISCAL CON LAS PROVINCIAS]]>
          </string>
        </textSegment>
      </text>
      <text name="B_26" minWidowLines="1">
        <textSettings justify="center" spacing="single"/>
        <geometryInfo x="5.57547" y="0.43811" width="11.43527"
         height="1.34503"/>
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="anchoringObject"/>
        <textSegment>
          <font face="Arial" size="8" bold="yes"/>
          <string>
          <![CDATA[&P_TITULO]]>
          </string>
        </textSegment>
      </text>
      <text name="B_27" minWidowLines="1">
        <textSettings justify="center" spacing="single"/>
        <geometryInfo x="5.81112" y="0.74817" width="11.13606"
         height="0.90692"/>
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="anchoringObject"/>
        <textSegment>
          <font face="Arial" size="8" bold="yes"/>
          <string>
          <![CDATA[&P_PERIODO
]]>
          </string>
        </textSegment>
        <textSegment>
          <font face="Arial" size="7" bold="yes"/>
          <string>
          <![CDATA[&DEVOLVER_UNIDAD_MONTO]]>
          </string>
        </textSegment>
      </text>
      <field name="F_1" source="P_CONDICION_INFORME" minWidowLines="1"
       spacing="single" alignment="center">
        <font face="Arial" size="7"/>
        <geometryInfo x="0.31192" y="1.76392" width="20.50014"
         height="0.31750"/>
        <generalLayout>
          <conditionalFormat>
            <formatException label="(:P_SUBTITULO LIKE &apos;FALSE&apos;)">
              <font face="Arial" size="7"/>
            <cond name="first" column="P_SUBTITULO" exception="9"
             lowValue="FALSE" conjunction="1"/>
            </formatException>
          </conditionalFormat>
        </generalLayout>
        <advancedLayout formatTrigger="f_1formattrigger"/>
        <visualSettings hideTopBorder="yes"/>
      </field>
      <text name="B_64" minWidowLines="1">
        <textSettings justify="end" spacing="0"/>
        <geometryInfo x="15.26170" y="28.16355" width="3.33375"
         height="0.37052"/>
        <generalLayout>
          <conditionalFormat>
            <formatException label="(:P_INFERIOR LIKE &apos;FALSE&apos;)">
              <font face="Courier New" size="12"/>
            <cond name="first" column="P_INFERIOR" exception="9"
             lowValue="FALSE" conjunction="1"/>
            </formatException>
          </conditionalFormat>
        </generalLayout>
        <advancedLayout formatTrigger="b_64formattrigger"/>
        <visualSettings hideTopBorder="yes"/>
        <textSegment>
          <font face="Arial" size="8"/>
          <string>
          <![CDATA[reporte_cfi_paginado.html]]>
          </string>
        </textSegment>
      </text>
    </margin>
  </section>
  </layout>
  <parameterForm width="10.16000" height="10.16000"/>
  <programUnits>
    <function name="f_nombre_provinciaformattrigge">
      <textSource>
      <![CDATA[function F_NOMBRE_PROVINCIAFormatTrigge return boolean is
begin
IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  -- Automatically Generated from Reports Builder.
  if (:NOMBRE_PROVINCIA LIKE 'TOTAL')
  then
    srw.set_foreground_fill_color('r75g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_style(srw.plain_style);
    return (TRUE);
  end if;
  if (:NOMBRE_PROVINCIA LIKE 'ACUMULADO I' OR :NOMBRE_PROVINCIA LIKE 'IMPUESTOS'
  	OR :CODIGO LIKE 119)
  then
    srw.set_foreground_fill_color('r100g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_style(srw.plain_style);
      IF (:CODIGO LIKE '119') THEN        
    	srw.set_font_style(srw.italic_style);
    	srw.set_font_size(5);
    END IF;
    return (TRUE);
  end if;
    IF (:CODIGO LIKE '102' ) THEN        
    	srw.set_font_style(srw.italic_style);
    END IF;
    IF (:CODIGO LIKE '117' ) THEN        
    	SRW.SET_JUSTIFICATION(SRW.CENTER_HJUST);
    END IF;
  END IF;
 return (TRUE);
  
end;]]>
      </textSource>
    </function>
    <function name="f_montoformattrigger">
      <textSource>
      <![CDATA[function F_MONTOFormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
		IF (:CODIGO LIKE '109' OR :CODIGO LIKE '118') THEN
			RETURN(FALSE);
		END IF;
	  -- Automatically Generated from Reports Builder.
	  if (:NOMBRE_PROVINCIA LIKE 'TOTAL' AND :COL_SEMANA LIKE '2')
	  then
	    srw.set_foreground_fill_color('r75g100b75');
	    srw.set_fill_pattern('solid');
	    srw.set_text_color('black');
	    srw.set_font_face('Arial');
	    srw.set_font_size(7);
	    srw.set_font_style(srw.plain_style);
	  end if;
	  if (:COL_SEMANA LIKE '2' AND (:NOMBRE_PROVINCIA LIKE 'ACUMULADO I' OR :CODIGO LIKE 119))
	  then
	    srw.set_foreground_fill_color('r100g100b75');
	    srw.set_fill_pattern('solid');
	    srw.set_text_color('black');
	    srw.set_font_face('Arial');
	    srw.set_font_size(7);
	    srw.set_font_style(srw.plain_style);
	   end if;
		   IF :CODIGO LIKE '119' THEN
	    	srw.set_font_size(5);
	    	srw.set_foreground_border_color('black');
		   END IF; 
	END IF;
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_nombre_provincia1formattrigg">
      <textSource>
      <![CDATA[function F_NOMBRE_PROVINCIA1FormatTrigg return boolean is
begin
IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  -- Automatically Generated from Reports Builder.
  if (:NOMBRE_PROVINCIA1 LIKE 'TOTAL')
  then
    srw.set_foreground_fill_color('r75g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_style(srw.plain_style);
    return (TRUE);
  end if;
  if (:NOMBRE_PROVINCIA1 LIKE 'ACUMULADO I' OR :NOMBRE_PROVINCIA1 LIKE 'IMPUESTOS'
  	OR :CODIGO1 LIKE 119)
  then
    srw.set_foreground_fill_color('r100g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_style(srw.plain_style);
      IF (:CODIGO1 LIKE '119') THEN        
    	srw.set_font_style(srw.italic_style);
    	srw.set_font_size(5);
    END IF;
    return (TRUE);
  end if;
    IF (:CODIGO1 LIKE '102' ) THEN        
    	srw.set_font_style(srw.italic_style);
    END IF;
 END IF;
 return (TRUE);
  
end;]]>
      </textSource>
    </function>
    <function name="f_monto1formattrigger">
      <textSource>
      <![CDATA[function F_MONTO1FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
		IF (:CODIGO1 LIKE '109' OR :CODIGO1 LIKE '118') THEN
			RETURN(FALSE);
		END IF;
	  -- Automatically Generated from Reports Builder.
	  if (:NOMBRE_PROVINCIA1 LIKE 'TOTAL' AND :COL_SEMANA1 NOT LIKE '3')
	  then
	    srw.set_foreground_fill_color('r75g100b75');
	    srw.set_fill_pattern('solid');
	    srw.set_text_color('black');
	    srw.set_font_face('Arial');
	    srw.set_font_size(7);
	    srw.set_font_style(srw.plain_style);
	  end if;
	  if (:COL_SEMANA1 NOT LIKE '3' AND (:NOMBRE_PROVINCIA1 LIKE 'ACUMULADO I' OR :CODIGO1 LIKE 119))
	  then
	    srw.set_foreground_fill_color('r100g100b75');
	    srw.set_fill_pattern('solid');
	    srw.set_text_color('black');
	    srw.set_font_face('Arial');
	    srw.set_font_size(7);
	    srw.set_font_style(srw.plain_style);
	   end if;
		   IF :CODIGO1 LIKE '119' THEN
	    	srw.set_font_size(5);
		   END IF; 
	END IF;
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_dia1formattrigger">
      <textSource>
      <![CDATA[function F_DIA1FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	  -- Automatically Generated from Reports Builder.
	  if (:COL_SEMANA1 LIKE '4')
	  then
	    srw.set_foreground_fill_color('r100g100b75');
	    srw.set_fill_pattern('solid');
	  end if;
	
	  -- Automatically Generated from Reports Builder.
	  if (:COL_SEMANA1 LIKE '5')
	  then
	    srw.set_foreground_fill_color('r75g100b75');
	    srw.set_fill_pattern('solid');
	  end if;
	END IF;
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_nombre_provincia2formattrigg">
      <textSource>
      <![CDATA[function F_NOMBRE_PROVINCIA2FormatTrigg return boolean is
begin
IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  -- Automatically Generated from Reports Builder.
  if (:NOMBRE_PROVINCIA2 LIKE 'TOTAL')
  then
    srw.set_foreground_fill_color('r75g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_style(srw.plain_style);
    return (TRUE);
  end if;
  if (:NOMBRE_PROVINCIA2 LIKE 'ACUMULADO I' OR :NOMBRE_PROVINCIA2 LIKE 'IMPUESTOS'
  	OR :CODIGO2 LIKE 119)
  then
    srw.set_foreground_fill_color('r100g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_style(srw.plain_style);
      IF (:CODIGO2 LIKE '119') THEN        
    	srw.set_font_style(srw.italic_style);
    	srw.set_font_size(5);
    END IF;
    return (TRUE);
  end if;
    IF (:CODIGO2 LIKE '102' ) THEN        
    	srw.set_font_style(srw.italic_style);
    END IF;
 END IF;
 return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_monto2formattrigger">
      <textSource>
      <![CDATA[function F_MONTO2FormatTrigger return boolean is
begin
IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  -- Automatically Generated from Reports Builder.
  if ((:COL_SEMANA2 LIKE '7') AND (:CODIGO2 LIKE '100' OR :CODIGO2 LIKE '108' OR :CODIGO2 LIKE '117' OR :CODIGO2 LIKE '119'))
  then
    srw.set_foreground_fill_color('r100g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_weight(srw.bold_weight);
    srw.set_font_style(srw.plain_style);
  end if;
	if ((:COL_SEMANA2 LIKE '8') AND (:CODIGO2 LIKE '100' OR :CODIGO2 LIKE '108' OR :CODIGO2 LIKE '117' OR :CODIGO2 LIKE '119'))
  then
    srw.set_foreground_fill_color('r75g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_weight(srw.bold_weight);
    srw.set_font_style(srw.plain_style);
  end if;
  -- Automatically Generated from Reports Builder.
  if ((:CODIGO2 NOT LIKE '100') and
      (:CODIGO2 NOT LIKE '101') and 
      (:CODIGO2 NOT LIKE '108') and 
      (:CODIGO2 NOT LIKE '109') and 
      (:CODIGO2 NOT LIKE '117') and 
      (:CODIGO2 NOT LIKE '118') and
      (:CODIGO2 NOT LIKE '119')) 
  then
    srw.set_foreground_border_color('white');
    srw.set_border_pattern('solid');
  end if;
	if (:CODIGO2 LIKE '109' OR :CODIGO2 LIKE '118') THEN
		RETURN(FALSE);
	END IF;	
END IF;
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_dia2formattrigger">
      <textSource>
      <![CDATA[function F_DIA2FormatTrigger return boolean is
begin
IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  -- Automatically Generated from Reports Builder.
  if (:COL_SEMANA2 LIKE '7')
  then
    srw.set_foreground_fill_color('r100g100b75');
    srw.set_fill_pattern('solid');
  end if;

  -- Automatically Generated from Reports Builder.
  if (:COL_SEMANA2 LIKE '8')
  then
    srw.set_foreground_fill_color('r75g100b75');
    srw.set_fill_pattern('solid');
  end if;
END IF;
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="devolver_unidad_montoformula" returnType="character">
      <textSource>
      <![CDATA[function DEVOLVER_UNIDAD_MONTOFormula return Char is
begin
  CASE (:P_UNIDAD_MONTO) 
  	WHEN 1 THEN
	  RETURN(' - en Pesos - ');
	  WHEN  1000 THEN
	  RETURN(' - en Miles de Pesos - ');
	  WHEN  1000000 THEN
	  RETURN(' - en Millones de Pesos - ');
  END CASE;
end;]]>
      </textSource>
    </function>
    <function name="b_1formattrigger">
      <textSource>
      <![CDATA[function B_1FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	if ((:CODIGO NOT LIKE '6') and
	  (:CODIGO NOT LIKE '100') and
		(:CODIGO NOT LIKE '101') and
		(:CODIGO NOT LIKE '108') and
    (:CODIGO NOT LIKE '110') and
    (:CODIGO NOT LIKE '117') and
    (:CODIGO NOT LIKE '118') and
    (:CODIGO NOT LIKE '119'))
  then
    return(FALSE);
end if;
  -- Automatically Generated from Reports Builder.
  if (:NOMBRE_PROVINCIA LIKE 'TOTAL')
  then
    srw.set_foreground_fill_color('r75g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_style(srw.plain_style);
    SRW.SET_BORDER_WIDTH(200);
    return (TRUE);
  end if;
  if ((:NOMBRE_PROVINCIA LIKE 'ACUMULADO I' OR :CODIGO LIKE 119))
  then
    srw.set_foreground_fill_color('r100g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_style(srw.plain_style);
 		srw.set_foreground_border_color('black');
 		SRW.SET_BORDER_WIDTH(200);
    return (TRUE);
  end if;
 END IF;
  return (FALSE);
end;]]>
      </textSource>
    </function>
    <function name="r_g_montoformattrigger">
      <textSource>
      <![CDATA[function R_G_MONTOFormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
		IF :CODIGO LIKE '109' AND :CODIGO LIKE '118' THEN
			RETURN(FALSE);
		END IF;
	  -- Automatically Generated from Reports Builder.
	  if (:NOMBRE_PROVINCIA LIKE 'TOTAL' AND :COL_SEMANA LIKE '2')
	  then
	    srw.set_foreground_fill_color('r75g100b75');
	    srw.set_fill_pattern('solid');
	    srw.set_text_color('black');
	    srw.set_font_face('Arial');
	    srw.set_font_size(7);
	    srw.set_font_style(srw.plain_style);
	  end if;
	  if (:COL_SEMANA LIKE '2' AND (:NOMBRE_PROVINCIA LIKE 'ACUMULADO I' OR :CODIGO LIKE 119))
	  then
	    srw.set_foreground_fill_color('r100g100b75');
	    srw.set_fill_pattern('solid');
	    srw.set_text_color('black');
	    srw.set_font_face('Arial');
	    srw.set_font_size(7);
	    srw.set_font_style(srw.plain_style);
	  end if;
	END IF;
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_23formattrigger">
      <textSource>
      <![CDATA[function B_23FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="r_g_monto1formattrigger">
      <textSource>
      <![CDATA[function R_G_MONTO1FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
		IF :CODIGO1 LIKE '109' AND :CODIGO1 LIKE '118' THEN
			RETURN(FALSE);
		END IF;
	  -- Automatically Generated from Reports Builder.
	  if (:NOMBRE_PROVINCIA1 LIKE 'TOTAL' AND :COL_SEMANA1 NOT LIKE '3')
	  then
	    srw.set_foreground_fill_color('r75g100b75');
	    srw.set_fill_pattern('solid');
	    srw.set_text_color('black');
	    srw.set_font_face('Arial');
	    srw.set_font_size(7);
	    srw.set_font_style(srw.plain_style);
	  end if;
	  if (:COL_SEMANA1 NOT LIKE '3' AND (:NOMBRE_PROVINCIA1 LIKE 'ACUMULADO I' OR :CODIGO1 LIKE 119))
	  then
	    srw.set_foreground_fill_color('r100g100b75');
	    srw.set_fill_pattern('solid');
	    srw.set_text_color('black');
	    srw.set_font_face('Arial');
	    srw.set_font_size(7);
	    srw.set_font_style(srw.plain_style);
	  end if;
	END IF;
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_29formattrigger">
      <textSource>
      <![CDATA[function B_29FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_10formattrigger">
      <textSource>
      <![CDATA[function B_10FormatTrigger return boolean is
begin
	
	if :col_semana like '1' then
		SRW.SET_BORDER_WIDTH(10);
	end if;
	if :col_semana like'2' then
  	SRW.SET_BORDER_WIDTH(200);
	end if;
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	IF :CODIGO LIKE '109' OR :CODIGO LIKE '118' THEN
		return(FALSE);
	END IF;
	END IF;
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_12formattrigger">
      <textSource>
      <![CDATA[function B_12FormatTrigger return boolean is
  begin
  IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
		  if ((:CODIGO NOT LIKE '94') and 
		  		(:CODIGO NOT LIKE '100') and 
		  		(:CODIGO NOT LIKE '107') and
		  		(:CODIGO NOT LIKE '108') and  
		  		(:CODIGO NOT LIKE '109') and
		  		(:CODIGO NOT LIKE '116') and 
		  		(:CODIGO NOT LIKE '117') and 
					(:CODIGO NOT LIKE '118') and  
		      (:CODIGO NOT LIKE '119') and
		      :NOMBRE_PROVINCIA NOT LIKE 'TOTAL') 
		  then
		    return(FALSE);
		   END IF;
	Else
		  	IF :NOMBRE_PROVINCIA NOT IN ('SUB-TOTAL I','SUB-TOTAL II','RETENCION EXCEDENTE','TOTAL','ACUMULADO  Catamarca - T. del Fuego','0.64 % GANANCIAS','TIERRA DEL FUEGO','SISTEMA SEG.SOC.')
			  then
			    return(FALSE);
			  end if;
	end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_5formattrigger">
      <textSource>
      <![CDATA[function B_5FormatTrigger return boolean is
  begin
  	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
		  if ((:CODIGO NOT LIKE '94') and 
		  		(:CODIGO NOT LIKE '100') and 
		  		(:CODIGO NOT LIKE '107') and
		  		(:CODIGO NOT LIKE '108') and  
		  		(:CODIGO NOT LIKE '109') and
		  		(:CODIGO NOT LIKE '116') and 
		  		(:CODIGO NOT LIKE '117') and 
					(:CODIGO NOT LIKE '118') and  
		      (:CODIGO NOT LIKE '119') and
		      :NOMBRE_PROVINCIA NOT LIKE 'TOTAL') 
		  then
		    return(FALSE);
		  end if;
	
else
		  	IF :NOMBRE_PROVINCIA NOT IN ('SUB-TOTAL I','SUB-TOTAL II','RETENCION EXCEDENTE','TOTAL','ACUMULADO  Catamarca - T. del Fuego','0.64 % GANANCIAS','TIERRA DEL FUEGO','SISTEMA SEG.SOC.')
			  then
			    return(FALSE);
			  end if;
		end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_17formattrigger">
      <textSource>
      <![CDATA[function B_17FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_diaformattrigger">
      <textSource>
      <![CDATA[function F_DIAFormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	   -- Automatically Generated from Reports Builder.
	  if (:DIA LIKE 'I_SEMANA')
	  then
	    srw.set_foreground_fill_color('r100g100b75');
	    srw.set_fill_pattern('solid');
	    srw.set_font_face('Arial');
	    srw.set_font_size(8);
	    srw.set_font_weight(srw.bold_weight);
	    srw.set_font_style(srw.plain_style);
	  end if;
	 END IF;
	 return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_18formattrigger">
      <textSource>
      <![CDATA[function B_18FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	  if :codigo like '109' then 
	  return (TRUE);
	  end if;
	END IF;
  return(FALSE);
  
end;]]>
      </textSource>
    </function>
    <function name="b_19formattrigger">
      <textSource>
      <![CDATA[function B_19FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_3formattrigger">
      <textSource>
      <![CDATA[function B_3FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  if :codigo like '109' then
  	return (TRUE);
  end if;
  END IF;
  return (FALSE);
  
end;]]>
      </textSource>
    </function>
    <function name="b_6formattrigger">
      <textSource>
      <![CDATA[function B_6FormatTrigger return boolean is
begin
	if :codigo like '118' or :codigo like '109 ' then
	return(FALSE);
	end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_37formattrigger">
      <textSource>
      <![CDATA[function B_37FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_39formattrigger">
      <textSource>
      <![CDATA[function B_39FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_33formattrigger">
      <textSource>
      <![CDATA[function B_33FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	  if :codigo1 like '109' then 
	  return (TRUE);
	  end if;
	END IF;
  return(FALSE);
  
end;]]>
      </textSource>
    </function>
    <function name="b_35formattrigger">
      <textSource>
      <![CDATA[function B_35FormatTrigger return boolean is
begin
	if :codigo1 like '118' or :codigo1 like '109 ' then
	return(FALSE);
	end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_36formattrigger">
      <textSource>
      <![CDATA[function B_36FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="r_g_5formattrigger">
      <textSource>
      <![CDATA[function R_G_5FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  if :codigo1 in ('94','100','107','108','109','116','117','118') then
  	SRW.SET_BORDER_WIDTH(10);
  else 
  	SRW.SET_BORDER_WIDTH(0);
  end if;
  END IF;
 	return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_40formattrigger">
      <textSource>
      <![CDATA[function B_40FormatTrigger return boolean is
begin
	if :codigo1 >'118' then
		return (FALSE);
	end if;
   SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_48formattrigger">
      <textSource>
      <![CDATA[function B_48FormatTrigger return boolean is
begin
	if :codigo2 >'118' then
		return (FALSE);
	end if;
   SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="r_g_monto2formattrigger">
      <textSource>
      <![CDATA[function R_G_MONTO2FormatTrigger return boolean is
begin
IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  -- Automatically Generated from Reports Builder.
  if ((:COL_SEMANA2 LIKE '7') AND (:CODIGO2 LIKE '100' OR :CODIGO2 LIKE '108' OR :CODIGO2 LIKE '117' OR :CODIGO2 LIKE '119'))
  then
    srw.set_foreground_fill_color('r100g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_weight(srw.bold_weight);
    srw.set_font_style(srw.plain_style);
  end if;
	if ((:COL_SEMANA2 LIKE '8') AND (:CODIGO2 LIKE '100' OR :CODIGO2 LIKE '108' OR :CODIGO2 LIKE '117' OR :CODIGO2 LIKE '119'))
  then
    srw.set_foreground_fill_color('r75g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_weight(srw.bold_weight);
    srw.set_font_style(srw.plain_style);
  end if;
  -- Automatically Generated from Reports Builder.
  if ((:CODIGO2 NOT LIKE '100') and
      (:CODIGO2 NOT LIKE '101') and 
      (:CODIGO2 NOT LIKE '108') and 
      (:CODIGO2 NOT LIKE '109') and 
      (:CODIGO2 NOT LIKE '117') and 
      (:CODIGO2 NOT LIKE '118') and
      (:CODIGO2 NOT LIKE '119')) 
  then
    srw.set_foreground_border_color('white');
    srw.set_border_pattern('solid');
  end if;
	if (:CODIGO2 LIKE '109' OR :CODIGO2 LIKE '118') THEN
		RETURN(FALSE);
	END IF;		
END IF;
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="r_g_8formattrigger">
      <textSource>
      <![CDATA[function R_G_8FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if ((:CODIGO2 LIKE '109') or
      (:CODIGO2 LIKE '118')) 
  then
    srw.set_foreground_border_color('white');
    srw.set_border_pattern('solid');
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_43formattrigger">
      <textSource>
      <![CDATA[function B_43FormatTrigger return boolean is
begin
IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  -- Automatically Generated from Reports Builder.
  if (:NOMBRE_PROVINCIA2 LIKE 'TOTAL')
  then
    srw.set_foreground_fill_color('r75g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_style(srw.plain_style);
  end if;
  if ((:NOMBRE_PROVINCIA2 LIKE 'ACUMULADO I' OR :CODIGO2 LIKE 119))
  then
    srw.set_foreground_fill_color('r100g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_style(srw.plain_style);
   end if;
END IF;
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_monto3formattrigger">
      <textSource>
      <![CDATA[function F_MONTO3FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  -- Automatically Generated from Reports Builder.
  if ((:COL_SEMANA3 LIKE '10') AND (:CODIGO3 LIKE '100' OR :CODIGO3 LIKE '108' OR :CODIGO3 LIKE '117' OR :CODIGO3 LIKE '119'))
  then
    srw.set_foreground_fill_color('r100g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_weight(srw.bold_weight);
    srw.set_font_style(srw.plain_style);
  end if;
	if ((:COL_SEMANA3 LIKE '11') AND (:CODIGO3 LIKE '100' OR :CODIGO3 LIKE '108' OR :CODIGO3 LIKE '117' OR :CODIGO3 LIKE '119'))
  then
    srw.set_foreground_fill_color('r75g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_weight(srw.bold_weight);
    srw.set_font_style(srw.plain_style);
  end if;
  -- Automatically Generated from Reports Builder.
  if ((:CODIGO3 NOT LIKE '100') and
      (:CODIGO3 NOT LIKE '101') and 
      (:CODIGO3 NOT LIKE '108') and 
      (:CODIGO3 NOT LIKE '109') and 
      (:CODIGO3 NOT LIKE '117') and 
      (:CODIGO3 NOT LIKE '118') and
      (:CODIGO3 NOT LIKE '119')) 
  then
    srw.set_foreground_border_color('white');
    srw.set_border_pattern('solid');
  end if;
	if (:CODIGO3 LIKE '109' OR :CODIGO3 LIKE '118') THEN
		RETURN(FALSE);
	END IF;		
	END IF;
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_dia3formattrigger">
      <textSource>
      <![CDATA[function F_DIA3FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	  -- Automatically Generated from Reports Builder.
	  if (:COL_SEMANA3 LIKE '10')
	  then
	    srw.set_foreground_fill_color('r100g100b75');
	    srw.set_fill_pattern('solid');
	  end if;
	
	  -- Automatically Generated from Reports Builder.
	  if (:COL_SEMANA3 LIKE '11')
	  then
	    srw.set_foreground_fill_color('r75g100b75');
	    srw.set_fill_pattern('solid');
	  end if;
	end if;
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_nombre_provincia3formattrigg">
      <textSource>
      <![CDATA[function F_NOMBRE_PROVINCIA3FormatTrigg return boolean is
begin
IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  -- Automatically Generated from Reports Builder.
  if (:NOMBRE_PROVINCIA3 LIKE 'TOTAL')
  then
    srw.set_foreground_fill_color('r75g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_style(srw.plain_style);
    return (TRUE);
  end if;
  if (:NOMBRE_PROVINCIA3 LIKE 'ACUMULADO I' OR :NOMBRE_PROVINCIA3 LIKE 'IMPUESTOS'
  	OR :CODIGO3 LIKE 119)
  then
    srw.set_foreground_fill_color('r100g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_style(srw.plain_style);
      IF (:CODIGO3 LIKE '119') THEN        
    	srw.set_font_style(srw.italic_style);
    	srw.set_font_size(5);
    END IF;
    return (TRUE);
  end if;
    IF (:CODIGO3 LIKE '102' ) THEN        
    	srw.set_font_style(srw.italic_style);
    END IF;
END IF;
 return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_67formattrigger">
      <textSource>
      <![CDATA[function B_67FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  if :nombre_provincia3 like 'IMPUESTOS' then
  	return (TRUE);
  end if;
  END IF;
  return (FALSE);
  
end;]]>
      </textSource>
    </function>
    <function name="b_68formattrigger">
      <textSource>
      <![CDATA[function B_68FormatTrigger return boolean is
begin
IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  -- Automatically Generated from Reports Builder.
  if (:NOMBRE_PROVINCIA3 LIKE 'TOTAL')
  then
    srw.set_foreground_fill_color('r75g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_style(srw.plain_style);
  end if;
  if ((:NOMBRE_PROVINCIA3 LIKE 'ACUMULADO I' OR :CODIGO3 LIKE 119))
  then
    srw.set_foreground_fill_color('r100g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_style(srw.plain_style);
   end if;
END IF;
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_31formattrigger">
      <textSource>
      <![CDATA[function B_31FormatTrigger return boolean is
begin
  if :codigo1 <118 then
  return (TRUE);
  end if;
  return(FALSE);
end;]]>
      </textSource>
    </function>
    <function name="b_34formattrigger">
      <textSource>
      <![CDATA[function B_34FormatTrigger return boolean is
begin
	if :codigo1 like '118' or :codigo1 like '109 ' then
	return(FALSE);
	end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="r_g_3formattrigger">
      <textSource>
      <![CDATA[function R_G_3FormatTrigger return boolean is
begin
  if :col_semana1 like '5' then
  	return (TRUE);
  end if;
  return(true);
end;]]>
      </textSource>
    </function>
    <function name="b_13formattrigger">
      <textSource>
      <![CDATA[function B_13FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_14formattrigger">
      <textSource>
      <![CDATA[function B_14FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_4formattrigger">
      <textSource>
      <![CDATA[function B_4FormatTrigger return boolean is
 begin
 	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
		if :codigo like '109' or :codigo like '118' then
			SRW.SET_FOREGROUND_BORDER_COLOR('white');
			return(FALSE);
		end if;
	END IF;
  if :col_semana like '2' then
  	SRW.SET_BORDER_WIDTH(200);
  	return (TRUE);
  end if;
  
  return (FALSE);
  end;]]>
      </textSource>
    </function>
    <function name="b_16formattrigger">
      <textSource>
      <![CDATA[function B_16FormatTrigger return boolean is
  begin
  	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  		if ((:CODIGO1 NOT LIKE '94') and 
  		(:CODIGO1 NOT LIKE '100') and 
  		(:CODIGO1 NOT LIKE '107') and
  		(:CODIGO1 NOT LIKE '108') and  
  		(:CODIGO1 NOT LIKE '109') and
  		(:CODIGO1 NOT LIKE '116') and 
  		(:CODIGO1 NOT LIKE '117') and 
			(:CODIGO1 NOT LIKE '118') and  
      (:CODIGO1 NOT LIKE '119') and
      :NOMBRE_PROVINCIA1 NOT LIKE 'TOTAL') 
  		then
    			return(FALSE);
  		end if;
  
else
		  	IF :NOMBRE_PROVINCIA1 NOT IN ('SUB-TOTAL I','SUB-TOTAL II','RETENCION EXCEDENTE','TOTAL','ACUMULADO  Catamarca - T. del Fuego','0.64 % GANANCIAS','TIERRA DEL FUEGO','SISTEMA SEG.SOC.')
			  then
			    return(FALSE);
			  end if;
		end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_41formattrigger">
      <textSource>
      <![CDATA[function B_41FormatTrigger return boolean is
  begin
  IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	  if ((:CODIGO1 NOT LIKE '94') and 
	  		(:CODIGO1 NOT LIKE '100') and 
	  		(:CODIGO1 NOT LIKE '107') and
	  		(:CODIGO1 NOT LIKE '108') and  
	  		(:CODIGO1 NOT LIKE '109') and
	  		(:CODIGO1 NOT LIKE '116') and 
	  		(:CODIGO1 NOT LIKE '117') and 
				(:CODIGO1 NOT LIKE '118') and  
	      (:CODIGO1 NOT LIKE '119') and
	      :NOMBRE_PROVINCIA1 NOT LIKE 'TOTAL') 
	  then
	    return(FALSE);
	  end if;
else
		  	IF :NOMBRE_PROVINCIA1 NOT IN ('SUB-TOTAL I','SUB-TOTAL II','RETENCION EXCEDENTE','TOTAL','ACUMULADO  Catamarca - T. del Fuego','0.64 % GANANCIAS','TIERRA DEL FUEGO','SISTEMA SEG.SOC.')
			  then
			    return(FALSE);
			  end if;
		end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;
]]>
      </textSource>
    </function>
    <function name="b_46formattrigger">
      <textSource>
      <![CDATA[function B_46FormatTrigger return boolean is
begin
IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  if :nombre_provincia2 like 'IMPUESTOS' then
  	return (TRUE);
  end if;
 END IF;
  return (FALSE);
  
end;]]>
      </textSource>
    </function>
    <function name="b_28formattrigger">
      <textSource>
      <![CDATA[function B_28FormatTrigger return boolean is
  begin
  IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	  if ((:CODIGO2 NOT LIKE '101') and 
	  		(:CODIGO2 NOT LIKE '100') and 
	  		(:CODIGO2 NOT LIKE '110') and
	  		(:CODIGO2 NOT LIKE '108') and  
	  		(:CODIGO2 NOT LIKE '109') and
	  		(:CODIGO2 NOT LIKE '117') and 
				(:CODIGO2 NOT LIKE '118') and  
	      (:CODIGO2 NOT LIKE '119') and
	      :NOMBRE_PROVINCIA2 NOT LIKE 'TOTAL') 
	  then
	    return(FALSE);
	  end if;
  else
  IF :NOMBRE_PROVINCIA2 NOT IN ('SUB-TOTAL I','SUB-TOTAL II','RETENCION EXCEDENTE','TOTAL','ACUMULADO  Catamarca - T. del Fuego','FONDO A.T.N.','N.B.I. (4% L.EY)')
  	 then
			    return(FALSE);
			  end if;
		end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;
]]>
      </textSource>
    </function>
    <function name="b_50formattrigger">
      <textSource>
      <![CDATA[function B_50FormatTrigger return boolean is
  begin
  IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	  if ((:CODIGO2 NOT LIKE '101') and 
	  		(:CODIGO2 NOT LIKE '100') and 
	  		(:CODIGO2 NOT LIKE '110') and 
	  		(:CODIGO2 NOT LIKE '109') and
	  		(:CODIGO2 NOT LIKE '117') and  
	      (:CODIGO2 NOT LIKE '119') and
	      :NOMBRE_PROVINCIA2 NOT LIKE 'TOTAL') 
	  then
	    return(FALSE);
	  end if;
	
else
		  	IF :NOMBRE_PROVINCIA2 NOT IN ('SUB-TOTAL I','SUB-TOTAL II','RETENCION EXCEDENTE','TOTAL','ACUMULADO  Catamarca - T. del Fuego','FONDO A.T.N.','N.B.I. (4% L.EY)')
			  then
			    return(FALSE);
			  end if;
		end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;
]]>
      </textSource>
    </function>
    <function name="b_45formattrigger">
      <textSource>
      <![CDATA[function B_45FormatTrigger return boolean is
  begin
  IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	  if ((:CODIGO3 NOT LIKE '101') and 
	  		(:CODIGO3 NOT LIKE '100') and 
	  		(:CODIGO3 NOT LIKE '110') and
	  		(:CODIGO3 NOT LIKE '108') and  
	  		(:CODIGO3 NOT LIKE '109') and
	  		(:CODIGO3 NOT LIKE '117') and 
				(:CODIGO3 NOT LIKE '118') and  
	      (:CODIGO3 NOT LIKE '119') and
	      :NOMBRE_PROVINCIA3 NOT LIKE 'TOTAL') 
	  then
	    return(FALSE);
	  end if;
	 ELSE
  	IF :NOMBRE_PROVINCIA3 NOT IN ('SUB-TOTAL I','SUB-TOTAL II','RETENCION EXCEDENTE','TOTAL','ACUMULADO  Catamarca - T. del Fuego','N.B.I. (4% L.EY)','FONDO A.T.N.')
  then
		return(FALSE);
	 end if;
end if;
  
  
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;
]]>
      </textSource>
    </function>
    <function name="b_47formattrigger">
      <textSource>
      <![CDATA[function B_47FormatTrigger return boolean is
  begin
  	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
		  if ((:CODIGO3 NOT LIKE '101') and 
		  		(:CODIGO3 NOT LIKE '100') and 
		  		(:CODIGO3 NOT LIKE '110') and
		  		(:CODIGO3 NOT LIKE '108') and  
		  		(:CODIGO3 NOT LIKE '109') and
		  		(:CODIGO3 NOT LIKE '117') and 
					(:CODIGO3 NOT LIKE '118') and  
		      (:CODIGO3 NOT LIKE '119') and
		      :NOMBRE_PROVINCIA3 NOT LIKE 'TOTAL') 
		  then
		    return(FALSE);
		  end if;
else
 	IF :NOMBRE_PROVINCIA3 NOT IN ('SUB-TOTAL I','SUB-TOTAL II','RETENCION EXCEDENTE','TOTAL','ACUMULADO  Catamarca - T. del Fuego','N.B.I. (4% L.EY)','FONDO A.T.N.')
	  then
		return(FALSE);
	 end if;
end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;
]]>
      </textSource>
    </function>
    <function name="r_g_monto3formattrigger">
      <textSource>
      <![CDATA[function R_G_MONTO3FormatTrigger return boolean is
begin
IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  -- Automatically Generated from Reports Builder.
  if ((:COL_SEMANA3 LIKE '10') AND (:CODIGO3 LIKE '100' OR :CODIGO3 LIKE '108' OR :CODIGO3 LIKE '117' OR :CODIGO3 LIKE '119'))
  then
    srw.set_foreground_fill_color('r100g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_weight(srw.bold_weight);
    srw.set_font_style(srw.plain_style);
  end if;
	if ((:COL_SEMANA3 LIKE '11') AND (:CODIGO3 LIKE '100' OR :CODIGO3 LIKE '108' OR :CODIGO3 LIKE '117' OR :CODIGO3 LIKE '119'))
  then
    srw.set_foreground_fill_color('r75g100b75');
    srw.set_fill_pattern('solid');
    srw.set_text_color('black');
    srw.set_font_face('Arial');
    srw.set_font_size(7);
    srw.set_font_weight(srw.bold_weight);
    srw.set_font_style(srw.plain_style);
  end if;
  -- Automatically Generated from Reports Builder.
  if ((:CODIGO3 NOT LIKE '100') and
      (:CODIGO3 NOT LIKE '101') and 
      (:CODIGO3 NOT LIKE '108') and 
      (:CODIGO3 NOT LIKE '109') and 
      (:CODIGO3 NOT LIKE '117') and 
      (:CODIGO3 NOT LIKE '118') and
      (:CODIGO3 NOT LIKE '119')) 
  then
    srw.set_foreground_border_color('white');
    srw.set_border_pattern('solid');
  end if;
END IF;	
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_53formattrigger">
      <textSource>
      <![CDATA[function B_53FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  	if :codigo1 not in ('109','118') then
  		return (TRUE);
  	end if;
  END IF;
  return(TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_54formattrigger">
      <textSource>
      <![CDATA[function B_54FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  	if :codigo2 not in ('109','118') then
  	return (TRUE);
  	end if;
  END IF;
  return(TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_55formattrigger">
      <textSource>
      <![CDATA[function B_55FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	  if :codigo3 not in ('109','118') then
	  return (TRUE);
	  end if;
  end if;
  return(true);
end;]]>
      </textSource>
    </function>
    <function name="b_42formattrigger">
      <textSource>
      <![CDATA[function B_42FormatTrigger return boolean is
begin
	if :codigo2 like '118' or :codigo2 like '109 ' then
	return(FALSE);
	end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_49formattrigger">
      <textSource>
      <![CDATA[function B_49FormatTrigger return boolean is
begin
	if :codigo3 like '118' or :codigo3 like '109 ' then
	return(FALSE);
	end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_51formattrigger">
      <textSource>
      <![CDATA[function B_51FormatTrigger return boolean is
 begin
 	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
		if :codigo1 like '109' or :codigo1 like '118' then
			SRW.SET_FOREGROUND_BORDER_COLOR('white');
			return(FALSE);
		end if;
	END IF;
  if :col_semana1 IN ('4','5') then
  	SRW.SET_BORDER_WIDTH(200);
  	return (TRUE);
  end if;
  
  return (FALSE);
  end;]]>
      </textSource>
    </function>
    <function name="b_52formattrigger">
      <textSource>
      <![CDATA[function B_52FormatTrigger return boolean is
 begin
 	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	if :codigo2 like '109' or :codigo2 like '118' then
		SRW.SET_FOREGROUND_BORDER_COLOR('white');
		return(FALSE);
	end if;
  if :col_semana2 IN ('7','8') then
  	SRW.SET_BORDER_WIDTH(200);
  	return (TRUE);
  end if;
  end if;
  return (true);
  end;]]>
      </textSource>
    </function>
    <function name="b_57formattrigger">
      <textSource>
      <![CDATA[function B_57FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);  	
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_59formattrigger">
      <textSource>
      <![CDATA[function B_59FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_60formattrigger">
      <textSource>
      <![CDATA[function B_60FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_62formattrigger">
      <textSource>
      <![CDATA[function B_62FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_9formattrigger">
      <textSource>
      <![CDATA[function B_9FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_15formattrigger">
      <textSource>
      <![CDATA[function B_15FormatTrigger return boolean is
begin
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_56formattrigger">
      <textSource>
      <![CDATA[function B_56FormatTrigger return boolean is
 begin
 	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	if :codigo3 like '109' or :codigo3 like '118' then
		return(FALSE);
	end if;
 end if;
  if :col_semana3 IN ('10','11') then
  	SRW.SET_BORDER_WIDTH(200);
  	return (TRUE);
  end if;
   return (true);
  end;]]>
      </textSource>
    </function>
    <function name="b_63formattrigger">
      <textSource>
      <![CDATA[function B_63FormatTrigger return boolean is
  begin
  IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	  if ((:CODIGO1 NOT LIKE '94') and 
	  		(:CODIGO1 NOT LIKE '100') and 
	  		(:CODIGO1 NOT LIKE '107') and
	  		(:CODIGO1 NOT LIKE '108') and  
	  		(:CODIGO1 NOT LIKE '109') and
	  		(:CODIGO1 NOT LIKE '116') and 
	  		(:CODIGO1 NOT LIKE '117') and 
				(:CODIGO1 NOT LIKE '118') and  
	      (:CODIGO1 NOT LIKE '119') and
	      :NOMBRE_PROVINCIA1 NOT LIKE 'TOTAL') 
	  then
	    return(FALSE);
	  end if;
	
else
		  	IF :NOMBRE_PROVINCIA1 NOT IN ('SUB-TOTAL I','SUB-TOTAL II','RETENCION EXCEDENTE','TOTAL','ACUMULADO  Catamarca - T. del Fuego','0.64 % GANANCIAS','TIERRA DEL FUEGO','SISTEMA SEG.SOC.')
			  then
			    return(FALSE);
			  end if;
		end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_66formattrigger">
      <textSource>
      <![CDATA[function B_66FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  if :nombre_provincia1 like 'IMPUESTOS' then
  	return (TRUE);
  end if;
  END IF;
  return (FALSE);
  
end;]]>
      </textSource>
    </function>
    <function name="b_70formattrigger">
      <textSource>
      <![CDATA[function B_70FormatTrigger return boolean is
  begin
  	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  if ((:CODIGO2 NOT LIKE '94') and 
  		(:CODIGO2 NOT LIKE '100') and 
  		(:CODIGO2 NOT LIKE '107') and
  		(:CODIGO2 NOT LIKE '108') and  
  		(:CODIGO2 NOT LIKE '109') and
  		(:CODIGO2 NOT LIKE '116') and 
  		(:CODIGO2 NOT LIKE '117') and 
			(:CODIGO2 NOT LIKE '118') and  
      (:CODIGO2 NOT LIKE '119') and
      :NOMBRE_PROVINCIA2 NOT LIKE 'TOTAL') 
  then
    return(FALSE);
  end if;
else
		  	IF :NOMBRE_PROVINCIA2 NOT IN ('SUB-TOTAL I','RETENCION EXCEDENTE','TOTAL','ACUMULADO  Catamarca - T. del Fuego','0.64 % GANANCIAS','TIERRA DEL FUEGO','SISTEMA SEG.SOC.')
			  then
			    return(FALSE);
			  end if;
		end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_21formattrigger">
      <textSource>
      <![CDATA[function B_21FormatTrigger return boolean is
begin
	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  if :codigo2 like '109' then 
  return (TRUE);
  end if;
  end if;
  return(FALSE);
  
end;]]>
      </textSource>
    </function>
    <function name="b_71formattrigger">
      <textSource>
      <![CDATA[function B_71FormatTrigger return boolean is
  begin
  if (:codigo2 NOT IN ('119','117')) 
  then
    return(FALSE);
  end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;
]]>
      </textSource>
    </function>
    <function name="b_72formattrigger">
      <textSource>
      <![CDATA[function B_72FormatTrigger return boolean is
  begin
  	IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
	  	if ((:CODIGO2 NOT LIKE '94') and 
	  		(:CODIGO2 NOT LIKE '100') and 
	  		(:CODIGO2 NOT LIKE '107') and
	  		(:CODIGO2 NOT LIKE '108') and  
	  		(:CODIGO2 NOT LIKE '109') and
	  		(:CODIGO2 NOT LIKE '116') and 
	  		(:CODIGO2 NOT LIKE '117') and 
				(:CODIGO2 NOT LIKE '118') and  
	      (:CODIGO2 NOT LIKE '119') and
	      :NOMBRE_PROVINCIA2 NOT LIKE 'TOTAL') 
	  then
	    return(FALSE);
	  	end if;
	 
else
		  	IF :NOMBRE_PROVINCIA2 NOT IN ('SUB-TOTAL I','TOTAL','ACUMULADO  Catamarca - T. del Fuego','0.64 % GANANCIAS','TIERRA DEL FUEGO','SISTEMA SEG.SOC.')
			  then
			    return(FALSE);
			  end if;
		end if;
  SRW.SET_BORDER_WIDTH(200);
  return (TRUE);
end;
]]>
      </textSource>
    </function>
    <function name="b_73formattrigger">
      <textSource>
      <![CDATA[function B_73FormatTrigger return boolean is
begin
  IF :CODIGO3 LIKE '119' THEN
  	SRW.SET_BORDER_WIDTH(200);
  	return (TRUE);
  END IF;
  return(FALSE);
end;]]>
      </textSource>
    </function>
    <function name="b_74formattrigger">
      <textSource>
      <![CDATA[function B_74FormatTrigger return boolean is
begin
  IF :CODIGO3 LIKE '119' THEN
  	SRW.SET_BORDER_WIDTH(200);
  	return (TRUE);
  END IF;
  return (FALSE);
end;]]>
      </textSource>
    </function>
    <function name="b_1_sec2formattrigger">
      <textSource>
      <![CDATA[function B_1_SEC2FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:P_SUPERIOR LIKE 'FALSE')
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_4_sec2formattrigger">
      <textSource>
      <![CDATA[function B_4_SEC2FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:P_AUTOR LIKE 'FALSE')
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_2_sec2formattrigger">
      <textSource>
      <![CDATA[function B_2_SEC2FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:P_INFERIOR LIKE 'FALSE')
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_pagenum1_sec2formattrigger">
      <textSource>
      <![CDATA[function B_PAGENUM1_SEC2FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:P_INFERIOR LIKE 'FALSE')
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_3_sec2formattrigger">
      <textSource>
      <![CDATA[function B_3_SEC2FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:P_INFERIOR LIKE 'FALSE')
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_date1_sec2formattrigger">
      <textSource>
      <![CDATA[function F_DATE1_SEC2FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:P_INFERIOR LIKE 'FALSE')
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_64formattrigger">
      <textSource>
      <![CDATA[function B_64FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:P_INFERIOR LIKE 'FALSE')
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_1formattrigger">
      <textSource>
      <![CDATA[function F_1FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:P_SUBTITULO LIKE 'FALSE')
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_7formattrigger">
      <textSource>
      <![CDATA[function B_7FormatTrigger return boolean is
begin
  IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  	return (TRUE);
  END IF;
  return(FALSE);
end;]]>
      </textSource>
    </function>
    <function name="b_24formattrigger">
      <textSource>
      <![CDATA[function B_24FormatTrigger return boolean is
begin
  IF :P_TITULO LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  	return (TRUE);
  END IF;
  return(FALSE);
end;]]>
      </textSource>
    </function>
    <function name="b_22formattrigger">
      <textSource>
      <![CDATA[function B_22FormatTrigger return boolean is
begin
  IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  	return (TRUE);
  END IF;
  return(FALSE);
end;]]>
      </textSource>
    </function>
    <function name="b_75formattrigger">
      <textSource>
      <![CDATA[function B_75FormatTrigger return boolean is
begin
  IF :P_TITULO LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  	return (TRUE);
  END IF;
  return(FALSE);
end;]]>
      </textSource>
    </function>
    <function name="b_8formattrigger">
      <textSource>
      <![CDATA[function B_8FormatTrigger return boolean is
begin
  IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  	return (TRUE);
  END IF;
  return(FALSE);
end;]]>
      </textSource>
    </function>
    <function name="b_76formattrigger">
      <textSource>
      <![CDATA[function B_76FormatTrigger return boolean is
begin
  IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  	return (TRUE);
  END IF;
  return(FALSE);
end;]]>
      </textSource>
    </function>
    <function name="b_58formattrigger">
      <textSource>
      <![CDATA[function B_58FormatTrigger return boolean is
begin
  IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  	return (TRUE);
  END IF;
  return(FALSE);
end;]]>
      </textSource>
    </function>
    <function name="b_77formattrigger">
      <textSource>
      <![CDATA[function B_77FormatTrigger return boolean is
begin
  IF :P_TITULO NOT LIKE 'GANANCIAS-DISTRIBUCION NORMAL DEL 36% NO COPARTIDO' THEN
  	return (TRUE);
  END IF;
  return(FALSE);
end;]]>
      </textSource>
    </function>
  </programUnits>
  <colorPalette>
    <color index="190" displayName="TextColor" value="#336699"/>
    <color index="191" displayName="TableHeading" value="#cccc99"/>
    <color index="192" displayName="TableCell" value="#f7f7e7"/>
    <color index="193" displayName="Totals" value="#ffffcc"/>
  </colorPalette>
  <reportPrivate defaultReportType="matrix" versionFlags2="0"
   templateName="DNCFP-HORIZONTAL"/>
  <reportWebSettings>
  <![CDATA[#NULL#]]>
  </reportWebSettings>
</report>
</rw:objects>
-->

<html>

<head>
<meta name="GENERATOR" content="Oracle 10gR2 Reports Developer"/>
<title> Your Title </title>

<rw:style id="DNCFPHtal27">
<link rel="StyleSheet" type="text/css" href="css/HÉ
ÜÚ">
</rw:style>


</head>


<body>

<!-- Data Area Generated by Reports Developer -->
<rw:dataArea id="MG4GRPFR188">
<table class="OraTable">
<caption>  </caption>
 <!-- Header -->
 <tr>
  <td class="OraColumnHeader"> &nbsp; </td>
  <th <rw:id id="HBCOLSEMANA188" asArray="no"/> class="OraColumnHeader"> Col Semana </th>
  <rw:foreach id="RG11881" src="G_1">
   <th <rw:headers id="HFCOLSEMANA188" src="HBCOLSEMANA188"/> class="OraColumnHeader"><rw:field id="FCOLSEMANA188" src="COL_SEMANA" breakLevel="RG11881" breakValue="&nbsp;"> F_COL_SEMANA </rw:field></th>
  </rw:foreach>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
 </tr>
 <tr>
  <td class="OraColumnHeader"> &nbsp; </td>
  <th <rw:id id="HBDIA188" asArray="no"/> class="OraColumnHeader"> Dia </th>
  <rw:foreach id="RG11882" src="G_1">
   <th <rw:headers id="HFDIA188" src="HBDIA188"/> class="OraColumnHeader"><rw:field id="FDIA188" src="DIA" breakLevel="RG11882" breakValue="&nbsp;"> F_DIA </rw:field></th>
  </rw:foreach>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
 </tr>
 <tr>
  <th <rw:id id="HBCODIGO188" asArray="no"/> class="OraRowHeader"> Codigo </th>
  <th <rw:id id="HBNOMBREPROVINCIA188" asArray="no"/> class="OraRowHeader"> Nombre Provincia </th>
  <rw:foreach id="RG11883" src="G_1">
   <th <rw:id id="HBMONTO188" asArray="no"/> class="OraColumnHeader"> Monto </th>
  </rw:foreach>
  <th <rw:id id="HBFSumMONTOPerCODIGO188" asArray="no"/> class="OraColumnHeader"> Total: </th>
 </tr>
 <!-- Body -->
 <rw:foreach id="RG21884" src="G_2">
  <tr>
   <th <rw:id id="HFCODIGO188" breakLevel="RG21884" asArray="yes"/> class="OraRowHeader"><rw:field id="FCODIGO188" src="CODIGO" breakLevel="RG21884" breakValue="&nbsp;"> F_CODIGO </rw:field></th>
   <th <rw:id id="HFNOMBREPROVINCIA188" breakLevel="RG21884" asArray="yes"/> class="OraRowHeader"><rw:field id="FNOMBREPROVINCIA188" src="NOMBRE_PROVINCIA" breakLevel="RG21884" breakValue="&nbsp;"> F_NOMBRE_PROVINCIA </rw:field></th>
   <rw:foreach id="RG11885" src="G_1">
    <td valign="top">
     <table class="OraTable">
      <rw:foreach id="RGMONTO1885" src="G_MONTO">
       <tr>
        <td <rw:headers id="HFMONTO188" src="HBMONTO188"/> class="OraCellNumber"><rw:field id="FMONTO188" src="MONTO" nullValue="&nbsp;"> F_MONTO </rw:field></td>
       </tr>
      </rw:foreach>
     </table>
    </td>
   </rw:foreach>
   <td <rw:headers id="HFSumMONTOPerCODIGO188" src="HFCODIGO188 FNOMBREPROVINCIA188 FNOMBREPROVINCIA188"/> class="OraCellNumber"><rw:field id="FSumMONTOPerCODIGO188" src="SumMONTOPerCODIGO" nullValue="&nbsp;"> F_SumMONTOPerCODIGO </rw:field></td>
  </tr>
 </rw:foreach>
 <tr>
  <td class="OraCellText"> &nbsp; </td>
  <td class="OraCellText"> &nbsp; </td>
  <rw:foreach id="RG11886" src="G_1">
   <td class="OraCellText"> &nbsp; </td>
   <td class="OraCellNumber"><rw:field id="FSumMONTOPerCOLSEMANA188" src="SumMONTOPerCOL_SEMANA" nullValue="&nbsp;"> F_SumMONTOPerCOL_SEMANA </rw:field></td>
  </rw:foreach>
  <td class="OraTotalNumber"><rw:field id="FSumMONTOPerReport188" src="SumMONTOPerReport" nullValue="&nbsp;"> F_SumMONTOPerReport </rw:field></td>
  <td class="OraTotalNumber"><rw:field id="FSumMONTO1PerReport188" src="SumMONTO1PerReport" nullValue="&nbsp;"> F_SumMONTO1PerReport </rw:field></td>
  <td class="OraTotalNumber"><rw:field id="FSumMONTO2PerReport188" src="SumMONTO2PerReport" nullValue="&nbsp;"> F_SumMONTO2PerReport </rw:field></td>
  <td class="OraTotalNumber"><rw:field id="FSumMONTO3PerReport188" src="SumMONTO3PerReport" nullValue="&nbsp;"> F_SumMONTO3PerReport </rw:field></td>
 </tr>
</table>
</rw:dataArea> <!-- id="MG4GRPFR188" -->
<!-- End of Data Area Generated by Reports Developer -->
<!-- Data Area Generated by Reports Developer -->
<rw:dataArea id="MG7GRPFR188">
<table class="OraTable">
<caption>  </caption>
 <!-- Header -->
 <tr>
  <td class="OraColumnHeader"> &nbsp; </td>
  <th <rw:id id="HBCOLSEMANA1188" asArray="no"/> class="OraColumnHeader"> Col Semana1 </th>
  <rw:foreach id="RG31881" src="G_3">
   <th <rw:headers id="HFCOLSEMANA1188" src="HBCOLSEMANA1188"/> class="OraColumnHeader"><rw:field id="FCOLSEMANA1188" src="COL_SEMANA1" breakLevel="RG31881" breakValue="&nbsp;"> F_COL_SEMANA1 </rw:field></th>
  </rw:foreach>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
 </tr>
 <tr>
  <td class="OraColumnHeader"> &nbsp; </td>
  <th <rw:id id="HBDIA1188" asArray="no"/> class="OraColumnHeader"> Dia1 </th>
  <rw:foreach id="RG31882" src="G_3">
   <th <rw:headers id="HFDIA1188" src="HBDIA1188"/> class="OraColumnHeader"><rw:field id="FDIA1188" src="DIA1" breakLevel="RG31882" breakValue="&nbsp;"> F_DIA1 </rw:field></th>
  </rw:foreach>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
 </tr>
 <tr>
  <th <rw:id id="HBCODIGO1188" asArray="no"/> class="OraRowHeader"> Codigo1 </th>
  <th <rw:id id="HBNOMBREPROVINCIA1188" asArray="no"/> class="OraRowHeader"> Nombre Provincia1 </th>
  <rw:foreach id="RG31883" src="G_3">
   <th <rw:id id="HBMONTO1188" asArray="no"/> class="OraColumnHeader"> Monto1 </th>
  </rw:foreach>
  <th <rw:id id="HBFSumMONTO1PerCODIGO1188" asArray="no"/> class="OraColumnHeader"> Total: </th>
 </tr>
 <!-- Body -->
 <rw:foreach id="RG51884" src="G_5">
  <tr>
   <th <rw:id id="HFCODIGO1188" breakLevel="RG51884" asArray="yes"/> class="OraRowHeader"><rw:field id="FCODIGO1188" src="CODIGO1" breakLevel="RG51884" breakValue="&nbsp;"> F_CODIGO1 </rw:field></th>
   <th <rw:id id="HFNOMBREPROVINCIA1188" breakLevel="RG51884" asArray="yes"/> class="OraRowHeader"><rw:field id="FNOMBREPROVINCIA1188" src="NOMBRE_PROVINCIA1" breakLevel="RG51884" breakValue="&nbsp;"> F_NOMBRE_PROVINCIA1 </rw:field></th>
   <rw:foreach id="RG31885" src="G_3">
    <td valign="top">
     <table class="OraTable">
      <rw:foreach id="RGMONTO11885" src="G_MONTO1">
       <tr>
        <td <rw:headers id="HFMONTO1188" src="HBMONTO1188"/> class="OraCellNumber"><rw:field id="FMONTO1188" src="MONTO1" nullValue="&nbsp;"> F_MONTO1 </rw:field></td>
       </tr>
      </rw:foreach>
     </table>
    </td>
   </rw:foreach>
   <td <rw:headers id="HFSumMONTO1PerCODIGO1188" src="HFCODIGO1188 FNOMBREPROVINCIA1188 FNOMBREPROVINCIA1188"/> class="OraCellNumber"><rw:field id="FSumMONTO1PerCODIGO1188" src="SumMONTO1PerCODIGO1" nullValue="&nbsp;"> F_SumMONTO1PerCODIGO1 </rw:field></td>
  </tr>
 </rw:foreach>
 <tr>
  <td class="OraCellText"> &nbsp; </td>
  <td class="OraCellText"> &nbsp; </td>
  <rw:foreach id="RG31886" src="G_3">
   <td class="OraCellText"> &nbsp; </td>
   <td class="OraCellNumber"><rw:field id="FSumMONTO1PerCOLSEMANA1188" src="SumMONTO1PerCOL_SEMANA1" nullValue="&nbsp;"> F_SumMONTO1PerCOL_SEMANA1 </rw:field></td>
  </rw:foreach>
  <td class="OraTotalNumber"><rw:field id="FSumMONTOPerReport188" src="SumMONTOPerReport" nullValue="&nbsp;"> F_SumMONTOPerReport </rw:field></td>
  <td class="OraTotalNumber"><rw:field id="FSumMONTO1PerReport188" src="SumMONTO1PerReport" nullValue="&nbsp;"> F_SumMONTO1PerReport </rw:field></td>
  <td class="OraTotalNumber"><rw:field id="FSumMONTO2PerReport188" src="SumMONTO2PerReport" nullValue="&nbsp;"> F_SumMONTO2PerReport </rw:field></td>
  <td class="OraTotalNumber"><rw:field id="FSumMONTO3PerReport188" src="SumMONTO3PerReport" nullValue="&nbsp;"> F_SumMONTO3PerReport </rw:field></td>
 </tr>
</table>
</rw:dataArea> <!-- id="MG7GRPFR188" -->
<!-- End of Data Area Generated by Reports Developer -->
<!-- Data Area Generated by Reports Developer -->
<rw:dataArea id="MG10GRPFR188">
<table class="OraTable">
<caption>  </caption>
 <!-- Header -->
 <tr>
  <td class="OraColumnHeader"> &nbsp; </td>
  <th <rw:id id="HBCOLSEMANA2188" asArray="no"/> class="OraColumnHeader"> Col Semana2 </th>
  <rw:foreach id="RG61881" src="G_6">
   <th <rw:headers id="HFCOLSEMANA2188" src="HBCOLSEMANA2188"/> class="OraColumnHeader"><rw:field id="FCOLSEMANA2188" src="COL_SEMANA2" breakLevel="RG61881" breakValue="&nbsp;"> F_COL_SEMANA2 </rw:field></th>
  </rw:foreach>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
 </tr>
 <tr>
  <td class="OraColumnHeader"> &nbsp; </td>
  <th <rw:id id="HBDIA2188" asArray="no"/> class="OraColumnHeader"> Dia2 </th>
  <rw:foreach id="RG61882" src="G_6">
   <th <rw:headers id="HFDIA2188" src="HBDIA2188"/> class="OraColumnHeader"><rw:field id="FDIA2188" src="DIA2" breakLevel="RG61882" breakValue="&nbsp;"> F_DIA2 </rw:field></th>
  </rw:foreach>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
 </tr>
 <tr>
  <th <rw:id id="HBCODIGO2188" asArray="no"/> class="OraRowHeader"> Codigo2 </th>
  <th <rw:id id="HBNOMBREPROVINCIA2188" asArray="no"/> class="OraRowHeader"> Nombre Provincia2 </th>
  <rw:foreach id="RG61883" src="G_6">
   <th <rw:id id="HBMONTO2188" asArray="no"/> class="OraColumnHeader"> Monto2 </th>
  </rw:foreach>
  <th <rw:id id="HBFSumMONTO2PerCODIGO2188" asArray="no"/> class="OraColumnHeader"> Total: </th>
 </tr>
 <!-- Body -->
 <rw:foreach id="RG81884" src="G_8">
  <tr>
   <th <rw:id id="HFCODIGO2188" breakLevel="RG81884" asArray="yes"/> class="OraRowHeader"><rw:field id="FCODIGO2188" src="CODIGO2" breakLevel="RG81884" breakValue="&nbsp;"> F_CODIGO2 </rw:field></th>
   <th <rw:id id="HFNOMBREPROVINCIA2188" breakLevel="RG81884" asArray="yes"/> class="OraRowHeader"><rw:field id="FNOMBREPROVINCIA2188" src="NOMBRE_PROVINCIA2" breakLevel="RG81884" breakValue="&nbsp;"> F_NOMBRE_PROVINCIA2 </rw:field></th>
   <rw:foreach id="RG61885" src="G_6">
    <td valign="top">
     <table class="OraTable">
      <rw:foreach id="RGMONTO21885" src="G_MONTO2">
       <tr>
        <td <rw:headers id="HFMONTO2188" src="HBMONTO2188"/> class="OraCellNumber"><rw:field id="FMONTO2188" src="MONTO2" nullValue="&nbsp;"> F_MONTO2 </rw:field></td>
       </tr>
      </rw:foreach>
     </table>
    </td>
   </rw:foreach>
   <td <rw:headers id="HFSumMONTO2PerCODIGO2188" src="HFCODIGO2188 FNOMBREPROVINCIA2188 FNOMBREPROVINCIA2188"/> class="OraCellNumber"><rw:field id="FSumMONTO2PerCODIGO2188" src="SumMONTO2PerCODIGO2" nullValue="&nbsp;"> F_SumMONTO2PerCODIGO2 </rw:field></td>
  </tr>
 </rw:foreach>
 <tr>
  <td class="OraCellText"> &nbsp; </td>
  <td class="OraCellText"> &nbsp; </td>
  <rw:foreach id="RG61886" src="G_6">
   <td class="OraCellText"> &nbsp; </td>
   <td class="OraCellNumber"><rw:field id="FSumMONTO2PerCOLSEMANA2188" src="SumMONTO2PerCOL_SEMANA2" nullValue="&nbsp;"> F_SumMONTO2PerCOL_SEMANA2 </rw:field></td>
  </rw:foreach>
  <td class="OraTotalNumber"><rw:field id="FSumMONTOPerReport188" src="SumMONTOPerReport" nullValue="&nbsp;"> F_SumMONTOPerReport </rw:field></td>
  <td class="OraTotalNumber"><rw:field id="FSumMONTO1PerReport188" src="SumMONTO1PerReport" nullValue="&nbsp;"> F_SumMONTO1PerReport </rw:field></td>
  <td class="OraTotalNumber"><rw:field id="FSumMONTO2PerReport188" src="SumMONTO2PerReport" nullValue="&nbsp;"> F_SumMONTO2PerReport </rw:field></td>
  <td class="OraTotalNumber"><rw:field id="FSumMONTO3PerReport188" src="SumMONTO3PerReport" nullValue="&nbsp;"> F_SumMONTO3PerReport </rw:field></td>
 </tr>
</table>
</rw:dataArea> <!-- id="MG10GRPFR188" -->
<!-- End of Data Area Generated by Reports Developer -->
<!-- Data Area Generated by Reports Developer -->
<rw:dataArea id="MG13GRPFR188">
<table class="OraTable">
<caption>  </caption>
 <!-- Header -->
 <tr>
  <td class="OraColumnHeader"> &nbsp; </td>
  <th <rw:id id="HBCOLSEMANA3188" asArray="no"/> class="OraColumnHeader"> Col Semana3 </th>
  <rw:foreach id="RG91881" src="G_9">
   <th <rw:headers id="HFCOLSEMANA3188" src="HBCOLSEMANA3188"/> class="OraColumnHeader"><rw:field id="FCOLSEMANA3188" src="COL_SEMANA3" breakLevel="RG91881" breakValue="&nbsp;"> F_COL_SEMANA3 </rw:field></th>
  </rw:foreach>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
 </tr>
 <tr>
  <td class="OraColumnHeader"> &nbsp; </td>
  <th <rw:id id="HBDIA3188" asArray="no"/> class="OraColumnHeader"> Dia3 </th>
  <rw:foreach id="RG91882" src="G_9">
   <th <rw:headers id="HFDIA3188" src="HBDIA3188"/> class="OraColumnHeader"><rw:field id="FDIA3188" src="DIA3" breakLevel="RG91882" breakValue="&nbsp;"> F_DIA3 </rw:field></th>
  </rw:foreach>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
  <td class="OraColumnHeader"> &nbsp; </td>
 </tr>
 <tr>
  <th <rw:id id="HBCODIGO3188" asArray="no"/> class="OraRowHeader"> Codigo3 </th>
  <th <rw:id id="HBNOMBREPROVINCIA3188" asArray="no"/> class="OraRowHeader"> Nombre Provincia3 </th>
  <rw:foreach id="RG91883" src="G_9">
   <th <rw:id id="HBMONTO3188" asArray="no"/> class="OraColumnHeader"> Monto3 </th>
  </rw:foreach>
  <th <rw:id id="HBFSumMONTO3PerCODIGO3188" asArray="no"/> class="OraColumnHeader"> Total: </th>
 </tr>
 <!-- Body -->
 <rw:foreach id="RG111884" src="G_11">
  <tr>
   <th <rw:id id="HFCODIGO3188" breakLevel="RG111884" asArray="yes"/> class="OraRowHeader"><rw:field id="FCODIGO3188" src="CODIGO3" breakLevel="RG111884" breakValue="&nbsp;"> F_CODIGO3 </rw:field></th>
   <th <rw:id id="HFNOMBREPROVINCIA3188" breakLevel="RG111884" asArray="yes"/> class="OraRowHeader"><rw:field id="FNOMBREPROVINCIA3188" src="NOMBRE_PROVINCIA3" breakLevel="RG111884" breakValue="&nbsp;"> F_NOMBRE_PROVINCIA3 </rw:field></th>
   <rw:foreach id="RG91885" src="G_9">
    <td valign="top">
     <table class="OraTable">
      <rw:foreach id="RGMONTO31885" src="G_MONTO3">
       <tr>
        <td <rw:headers id="HFMONTO3188" src="HBMONTO3188"/> class="OraCellNumber"><rw:field id="FMONTO3188" src="MONTO3" nullValue="&nbsp;"> F_MONTO3 </rw:field></td>
       </tr>
      </rw:foreach>
     </table>
    </td>
   </rw:foreach>
   <td <rw:headers id="HFSumMONTO3PerCODIGO3188" src="HFCODIGO3188 FNOMBREPROVINCIA3188 FNOMBREPROVINCIA3188"/> class="OraCellNumber"><rw:field id="FSumMONTO3PerCODIGO3188" src="SumMONTO3PerCODIGO3" nullValue="&nbsp;"> F_SumMONTO3PerCODIGO3 </rw:field></td>
  </tr>
 </rw:foreach>
 <tr>
  <td class="OraCellText"> &nbsp; </td>
  <td class="OraCellText"> &nbsp; </td>
  <rw:foreach id="RG91886" src="G_9">
   <td class="OraCellText"> &nbsp; </td>
   <td class="OraCellNumber"><rw:field id="FSumMONTO3PerCOLSEMANA3188" src="SumMONTO3PerCOL_SEMANA3" nullValue="&nbsp;"> F_SumMONTO3PerCOL_SEMANA3 </rw:field></td>
  </rw:foreach>
  <td class="OraTotalNumber"><rw:field id="FSumMONTOPerReport188" src="SumMONTOPerReport" nullValue="&nbsp;"> F_SumMONTOPerReport </rw:field></td>
  <td class="OraTotalNumber"><rw:field id="FSumMONTO1PerReport188" src="SumMONTO1PerReport" nullValue="&nbsp;"> F_SumMONTO1PerReport </rw:field></td>
  <td class="OraTotalNumber"><rw:field id="FSumMONTO2PerReport188" src="SumMONTO2PerReport" nullValue="&nbsp;"> F_SumMONTO2PerReport </rw:field></td>
  <td class="OraTotalNumber"><rw:field id="FSumMONTO3PerReport188" src="SumMONTO3PerReport" nullValue="&nbsp;"> F_SumMONTO3PerReport </rw:field></td>
 </tr>
</table>
</rw:dataArea> <!-- id="MG13GRPFR188" -->
<!-- End of Data Area Generated by Reports Developer -->




</body>
</html>

<!--
</rw:report> 
-->
