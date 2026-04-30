<%@ taglib uri="/WEB-INF/lib/reports_tld.jar" prefix="rw" %>
<%@ page language="java" import="java.io.*" errorPage="/rwerror.jsp" session="false" %>
<!--
<rw:report id="report">
<rw:objects id="objects">
<?xml version="1.0" encoding="WINDOWS-1252" ?>
<report name="REP_ESUQEMA_RESULT" DTDVersion="9.0.2.0.10">
  <xmlSettings xmlTag="REP_ESUQEMA_RESULT" xmlPrologType="text">
  <![CDATA[<?xml version="1.0" encoding="&Encoding"?>]]>
  </xmlSettings>
  <reportHtmlEscapes>
    <beforeReportHtmlEscape>
    <![CDATA[<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html dir=&Direction>
<head>
<meta http-equiv="Content-Type"  content="text/html; charset=&Encoding">
</head>
<body bgcolor="#ffffff">

]]>
    </beforeReportHtmlEscape>
    <afterPageHtmlEscape>
    <![CDATA[<hr size=5 noshade>
]]>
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
    <pageNavigationHtmlEscape>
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
    </pageNavigationHtmlEscape>
  </reportHtmlEscapes>
  <data>
    <userParameter name="P_CODIGO_ESQUEMA" datatype="number" precision="10"
     defaultWidth="0" defaultHeight="0"/>
    <dataSource name="Q_1">
      <select>
      <![CDATA[SELECT * 
FROM DIRECCION.V_datos_esquema
WHERE ESQUEMA = :P_CODIGO_ESQUEMA
ORDER BY TO_NUMBER(FILA)]]>
      </select>
      <displayInfo x="0.44800" y="0.25000" width="0.69995" height="0.19995"/>
      <group name="V_DATOS_ESQUEMA">
        <displayInfo x="0.27478" y="1.17896" width="1.45435" height="1.62695"
        />
        <dataItem name="COL1" datatype="vchar2" columnOrder="14" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col1">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL1"
           descriptiveExpression="COL1" order="3" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL2" datatype="vchar2" columnOrder="15" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col2">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL2"
           descriptiveExpression="COL2" order="4" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL3" datatype="vchar2" columnOrder="16" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col3">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL3"
           descriptiveExpression="COL3" order="5" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL4" datatype="vchar2" columnOrder="17" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col4">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL4"
           descriptiveExpression="COL4" order="6" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL5" datatype="vchar2" columnOrder="18" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col5">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL5"
           descriptiveExpression="COL5" order="7" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL6" datatype="vchar2" columnOrder="19" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col6">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL6"
           descriptiveExpression="COL6" order="8" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL7" datatype="vchar2" columnOrder="20" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col7">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL7"
           descriptiveExpression="COL7" order="9" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL8" datatype="vchar2" columnOrder="21" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col8">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL8"
           descriptiveExpression="COL8" order="10" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL9" datatype="vchar2" columnOrder="22" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col9">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL9"
           descriptiveExpression="COL9" order="11" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL10" datatype="vchar2" columnOrder="23" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col10">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL10"
           descriptiveExpression="COL10" order="12" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL11" datatype="vchar2" columnOrder="24" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col11">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL11"
           descriptiveExpression="COL11" order="13" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL12" datatype="vchar2" columnOrder="25" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col12">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL12"
           descriptiveExpression="COL12" order="14" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL13" datatype="vchar2" columnOrder="26" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col13">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL13"
           descriptiveExpression="COL13" order="15" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL14" datatype="vchar2" columnOrder="27" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col14">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL14"
           descriptiveExpression="COL14" order="16" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL15" datatype="vchar2" columnOrder="28" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col15">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL15"
           descriptiveExpression="COL15" order="17" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL16" datatype="vchar2" columnOrder="29" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col16">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL16"
           descriptiveExpression="COL16" order="18" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL17" datatype="vchar2" columnOrder="30" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col17">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL17"
           descriptiveExpression="COL17" order="19" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL18" datatype="vchar2" columnOrder="31" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col18">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL18"
           descriptiveExpression="COL18" order="20" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL19" datatype="vchar2" columnOrder="32" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col19">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL19"
           descriptiveExpression="COL19" order="21" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL20" datatype="vchar2" columnOrder="33" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col20">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL20"
           descriptiveExpression="COL20" order="22" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL21" datatype="vchar2" columnOrder="34" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col21">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL21"
           descriptiveExpression="COL21" order="23" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL22" datatype="vchar2" columnOrder="35" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col22">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL22"
           descriptiveExpression="COL22" order="24" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL23" datatype="vchar2" columnOrder="36" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col23">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL23"
           descriptiveExpression="COL23" order="25" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL24" datatype="vchar2" columnOrder="37" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col24">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL24"
           descriptiveExpression="COL24" order="26" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL25" datatype="vchar2" columnOrder="38" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col25">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL25"
           descriptiveExpression="COL25" order="27" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL26" datatype="vchar2" columnOrder="39" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col26">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL26"
           descriptiveExpression="COL26" order="28" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL27" datatype="vchar2" columnOrder="40" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col27">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL27"
           descriptiveExpression="COL27" order="29" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL28" datatype="vchar2" columnOrder="41" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col28">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL28"
           descriptiveExpression="COL28" order="30" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL29" datatype="vchar2" columnOrder="42" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col29">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL29"
           descriptiveExpression="COL29" order="31" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL30" datatype="vchar2" columnOrder="43" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col30">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL30"
           descriptiveExpression="COL30" order="32" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL31" datatype="vchar2" columnOrder="44" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col31">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL31"
           descriptiveExpression="COL31" order="33" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL32" datatype="vchar2" columnOrder="45" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col32">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL32"
           descriptiveExpression="COL32" order="34" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL33" datatype="vchar2" columnOrder="46" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col33">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL33"
           descriptiveExpression="COL33" order="35" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL34" datatype="vchar2" columnOrder="47" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col34">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL34"
           descriptiveExpression="COL34" order="36" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL35" datatype="vchar2" columnOrder="48" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col35">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL35"
           descriptiveExpression="COL35" order="37" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL36" datatype="vchar2" columnOrder="49" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col36">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL36"
           descriptiveExpression="COL36" order="38" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL37" datatype="vchar2" columnOrder="50" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col37">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL37"
           descriptiveExpression="COL37" order="39" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL38" datatype="vchar2" columnOrder="51" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col38">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL38"
           descriptiveExpression="COL38" order="40" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL39" datatype="vchar2" columnOrder="52" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col39">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL39"
           descriptiveExpression="COL39" order="41" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL40" datatype="vchar2" columnOrder="53" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col40">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL40"
           descriptiveExpression="COL40" order="42" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL41" datatype="vchar2" columnOrder="54" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col41">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL41"
           descriptiveExpression="COL41" order="43" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL42" datatype="vchar2" columnOrder="55" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col42">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL42"
           descriptiveExpression="COL42" order="44" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL43" datatype="vchar2" columnOrder="56" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col43">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL43"
           descriptiveExpression="COL43" order="45" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL44" datatype="vchar2" columnOrder="57" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col44">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL44"
           descriptiveExpression="COL44" order="46" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL45" datatype="vchar2" columnOrder="58" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col45">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL45"
           descriptiveExpression="COL45" order="47" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL46" datatype="vchar2" columnOrder="59" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col46">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL46"
           descriptiveExpression="COL46" order="48" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL47" datatype="vchar2" columnOrder="60" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col47">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL47"
           descriptiveExpression="COL47" order="49" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL48" datatype="vchar2" columnOrder="61" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col48">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL48"
           descriptiveExpression="COL48" order="50" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL49" datatype="vchar2" columnOrder="62" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col49">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL49"
           descriptiveExpression="COL49" order="51" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL50" datatype="vchar2" columnOrder="63" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col50">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL50"
           descriptiveExpression="COL50" order="52" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL51" datatype="vchar2" columnOrder="64" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col51">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL51"
           descriptiveExpression="COL51" order="53" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL52" datatype="vchar2" columnOrder="65" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col52">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL52"
           descriptiveExpression="COL52" order="54" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL53" datatype="vchar2" columnOrder="66" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col53">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.COL53"
           descriptiveExpression="COL53" order="55" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="FILA" datatype="vchar2" columnOrder="12" width="20"
         defaultWidth="100000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Fila">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.FILA"
           descriptiveExpression="FILA" order="1" width="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <summary name="CS_COL55" source="CF_COL55" function="sum" width="102"
         precision="100" reset="V_DATOS_ESQUEMA" compute="report"
         defaultWidth="0" defaultHeight="0" columnFlags="8">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <summary name="CS_COL56" source="CF_COL56" function="sum" width="20"
         precision="10" reset="V_DATOS_ESQUEMA" compute="report"
         defaultWidth="0" defaultHeight="0" columnFlags="8">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <summary name="CS_COL57" source="CF_COL57" function="sum" width="20"
         precision="10" reset="V_DATOS_ESQUEMA" compute="report"
         defaultWidth="0" defaultHeight="0" columnFlags="8">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <summary name="CS_COL58" source="CF_COL58" function="sum" width="20"
         precision="10" reset="V_DATOS_ESQUEMA" compute="report"
         defaultWidth="0" defaultHeight="0" columnFlags="8">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <summary name="CS_COL59" source="CF_COL59" function="sum" width="20"
         precision="10" reset="V_DATOS_ESQUEMA" compute="report"
         defaultWidth="0" defaultHeight="0" columnFlags="8">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <summary name="CS_COL60" source="CF_COL60" function="sum" width="20"
         precision="10" reset="V_DATOS_ESQUEMA" compute="report"
         defaultWidth="0" defaultHeight="0" columnFlags="8">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <summary name="CS_COL61" source="CF_COL61" function="sum" width="20"
         precision="10" reset="V_DATOS_ESQUEMA" compute="report"
         defaultWidth="0" defaultHeight="0" columnFlags="8">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <summary name="CS_COL62" source="CF_COL62" function="sum" width="20"
         precision="10" reset="V_DATOS_ESQUEMA" compute="report"
         defaultWidth="0" defaultHeight="0" columnFlags="8">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <summary name="CS_COL63" source="CF_COL63" function="sum" width="20"
         precision="10" reset="V_DATOS_ESQUEMA" compute="report"
         defaultWidth="0" defaultHeight="0" columnFlags="8">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </summary>
        <dataItem name="ESQUEMA" oracleDatatype="number" columnOrder="13"
         width="22" defaultWidth="20000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Esquema">
          <dataDescriptor expression="DIRECCION.V_datos_esquema.ESQUEMA"
           descriptiveExpression="ESQUEMA" order="2" oracleDatatype="number"
           width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <dataSource name="Q_2">
      <select>
      <![CDATA[SELECT *
FROM DIRECCION.V_DATOS_DESAGREGACION]]>
      </select>
      <displayInfo x="3.91638" y="3.12500" width="0.69995" height="0.47974"/>
      <group name="V_DATOS_DESAGREGACION">
        <displayInfo x="4.95691" y="3.21033" width="1.57751" height="1.62695"
        />
        <dataItem name="COL54" datatype="vchar2" columnOrder="69" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col54">
          <dataDescriptor expression="DIRECCION.V_DATOS_DESAGREGACION.COL1"
           descriptiveExpression="COL1" order="3" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <formula name="CF_COL55" source="cf_col55formula" datatype="number"
         width="20" precision="10" defaultWidth="0" defaultHeight="0"
         columnFlags="16" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <dataItem name="COL55" datatype="vchar2" columnOrder="70" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col55">
          <dataDescriptor expression="DIRECCION.V_DATOS_DESAGREGACION.COL2"
           descriptiveExpression="COL2" order="4" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <formula name="CF_COL56" source="cf_col56formula" datatype="number"
         width="20" precision="10" defaultWidth="0" defaultHeight="0"
         columnFlags="16" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <dataItem name="COL56" datatype="vchar2" columnOrder="71" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col56">
          <dataDescriptor expression="DIRECCION.V_DATOS_DESAGREGACION.COL3"
           descriptiveExpression="COL3" order="5" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <formula name="CF_COL57" source="cf_col57formula" datatype="number"
         width="20" precision="10" defaultWidth="0" defaultHeight="0"
         columnFlags="16" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <dataItem name="COL57" datatype="vchar2" columnOrder="72" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col57">
          <dataDescriptor expression="DIRECCION.V_DATOS_DESAGREGACION.COL4"
           descriptiveExpression="COL4" order="6" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <formula name="CF_COL58" source="cf_col58formula" datatype="number"
         width="20" precision="10" defaultWidth="0" defaultHeight="0"
         columnFlags="16" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <dataItem name="COL58" datatype="vchar2" columnOrder="73" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col58">
          <dataDescriptor expression="DIRECCION.V_DATOS_DESAGREGACION.COL5"
           descriptiveExpression="COL5" order="7" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <formula name="CF_COL59" source="cf_col59formula" datatype="number"
         width="20" precision="10" defaultWidth="0" defaultHeight="0"
         columnFlags="16" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <dataItem name="COL59" datatype="vchar2" columnOrder="74" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col59">
          <dataDescriptor expression="DIRECCION.V_DATOS_DESAGREGACION.COL6"
           descriptiveExpression="COL6" order="8" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <formula name="CF_COL60" source="cf_col60formula" datatype="number"
         width="20" precision="10" defaultWidth="0" defaultHeight="0"
         columnFlags="16" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <dataItem name="COL60" datatype="vchar2" columnOrder="75" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col60">
          <dataDescriptor expression="DIRECCION.V_DATOS_DESAGREGACION.COL7"
           descriptiveExpression="COL7" order="9" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <formula name="CF_COL61" source="cf_col61formula" datatype="number"
         width="20" precision="10" defaultWidth="0" defaultHeight="0"
         columnFlags="16" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <dataItem name="COL61" datatype="vchar2" columnOrder="76" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col61">
          <dataDescriptor expression="DIRECCION.V_DATOS_DESAGREGACION.COL8"
           descriptiveExpression="COL8" order="10" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <formula name="CF_COL62" source="cf_col62formula" datatype="number"
         width="20" precision="10" defaultWidth="0" defaultHeight="0"
         columnFlags="16" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <dataItem name="COL62" datatype="vchar2" columnOrder="77" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col62">
          <dataDescriptor expression="DIRECCION.V_DATOS_DESAGREGACION.COL9"
           descriptiveExpression="COL9" order="11" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <formula name="CF_COL63" source="cf_col63formula" datatype="number"
         width="20" precision="10" defaultWidth="0" defaultHeight="0"
         columnFlags="16" breakOrder="none">
          <displayInfo x="0.00000" y="0.00000" width="0.00000"
           height="0.00000"/>
        </formula>
        <dataItem name="COL63" datatype="vchar2" columnOrder="78" width="100"
         defaultWidth="50000" defaultHeight="10000" columnFlags="33"
         defaultLabel="Col63">
          <dataDescriptor expression="DIRECCION.V_DATOS_DESAGREGACION.COL10"
           descriptiveExpression="COL10" order="12" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="FILA1" datatype="vchar2" columnOrder="67" width="20"
         defaultWidth="100000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Fila1">
          <dataDescriptor expression="DIRECCION.V_DATOS_DESAGREGACION.FILA"
           descriptiveExpression="FILA" order="1" width="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="DESAGREGACION" oracleDatatype="number"
         columnOrder="68" width="22" defaultWidth="20000"
         defaultHeight="10000" columnFlags="1" defaultLabel="Desagregacion">
          <dataDescriptor
           expression="DIRECCION.V_DATOS_DESAGREGACION.DESAGREGACION"
           descriptiveExpression="DESAGREGACION" order="2" width="22"
           scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <dataSource name="Q_3">
      <select>
      <![CDATA[SELECT *
FROM DIRECCION.ESQUEMAS_DESAGREGACIONES]]>
      </select>
      <displayInfo x="2.43750" y="2.84375" width="0.69995" height="0.47974"/>
      <group name="ESQUEMAS_DESAGREGACIONES">
        <displayInfo x="0.30591" y="3.94788" width="2.17126" height="1.28516"
        />
        <dataItem name="COLUMNA" datatype="vchar2" columnOrder="79" width="20"
         defaultWidth="100000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Columna">
          <dataDescriptor
           expression="DIRECCION.ESQUEMAS_DESAGREGACIONES.COLUMNA"
           descriptiveExpression="COLUMNA" order="1" width="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="FILA2" datatype="vchar2" columnOrder="80" width="20"
         defaultWidth="100000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Fila2">
          <dataDescriptor expression="DIRECCION.ESQUEMAS_DESAGREGACIONES.FILA"
           descriptiveExpression="FILA" order="2" width="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="CODIGO_ESQUEMA" oracleDatatype="number"
         columnOrder="81" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="1" defaultLabel="Codigo Esquema">
          <dataDescriptor
           expression="DIRECCION.ESQUEMAS_DESAGREGACIONES.CODIGO_ESQUEMA"
           descriptiveExpression="CODIGO_ESQUEMA" order="3" width="22"
           precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="CODIGO_DESAGREGACION" oracleDatatype="number"
         columnOrder="82" width="22" defaultWidth="90000"
         defaultHeight="10000" columnFlags="1"
         defaultLabel="Codigo Desagregacion">
          <dataDescriptor
           expression="DIRECCION.ESQUEMAS_DESAGREGACIONES.CODIGO_DESAGREGACION"
           descriptiveExpression="CODIGO_DESAGREGACION" order="4" width="22"
           precision="38"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="DESAGREGACION_COLUMNA" datatype="vchar2"
         columnOrder="83" width="20" defaultWidth="100000"
         defaultHeight="10000" columnFlags="1"
         defaultLabel="Desagregacion Columna">
          <dataDescriptor
           expression="DIRECCION.ESQUEMAS_DESAGREGACIONES.DESAGREGACION_COLUMNA"
           descriptiveExpression="DESAGREGACION_COLUMNA" order="5" width="20"
          />
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="DESAGREGACION_FILA" datatype="vchar2" columnOrder="84"
         width="20" defaultWidth="100000" defaultHeight="10000"
         columnFlags="1" defaultLabel="Desagregacion Fila">
          <dataDescriptor
           expression="DIRECCION.ESQUEMAS_DESAGREGACIONES.DESAGREGACION_FILA"
           descriptiveExpression="DESAGREGACION_FILA" order="6" width="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <link name="L_1" parentGroup="V_DATOS_ESQUEMA" parentColumn="ESQUEMA"
     childQuery="Q_3" childColumn="CODIGO_ESQUEMA" condition="eq"
     sqlClause="where"/>
    <link name="L_2" parentGroup="ESQUEMAS_DESAGREGACIONES"
     parentColumn="CODIGO_DESAGREGACION" childQuery="Q_2"
     childColumn="DESAGREGACION" condition="eq" sqlClause="where"/>
    <link name="L_3" parentGroup="ESQUEMAS_DESAGREGACIONES"
     parentColumn="DESAGREGACION_FILA" childQuery="Q_2" childColumn="FILA1"
     condition="eq" sqlClause="where"/>
    <link name="L_4" parentGroup="V_DATOS_ESQUEMA" parentColumn="FILA"
     childQuery="Q_3" childColumn="FILA2" condition="eq" sqlClause="where"/>
  </data>
  <layout>
    <layoutPrivate maxNumOfHorizontalBodyPages="1"
     maxNumOfVerticalBodyPages="1"/>
  <section name="main" width="50.00000" height="8.50000"
   orientation="landscape">
    <body width="49.00000" height="6.50000">
      <frame name="M_G_FILA_GRPFR">
        <geometryInfo x="0.00000" y="0.00000" width="39.87500"
         height="1.12500"/>
        <generalLayout verticalElasticity="variable"/>
        <visualSettings fillPattern="transparent"/>
        <repeatingFrame name="R_G_FILA" source="V_DATOS_ESQUEMA"
         printDirection="down" minWidowRecords="1" columnMode="no">
          <geometryInfo x="0.12500" y="0.43750" width="39.75000"
           height="0.56250"/>
          <generalLayout verticalElasticity="variable"/>
          <visualSettings fillPattern="transparent"
           fillBackgroundColor="TableCell"/>
          <field name="F_COL1" source="COL1" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="0.12500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL1 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL1" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col1formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <repeatingFrame name="R_G_FILA1" source="V_DATOS_DESAGREGACION"
           printDirection="down" minWidowRecords="1" columnMode="no">
            <geometryInfo x="0.12500" y="0.62500" width="7.50000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="TableCell"/>
            <field name="F_COL54" source="COL54" minWidowLines="1" spacing="0"
             alignment="start">
              <font face="helvetica" size="8"/>
              <geometryInfo x="0.12500" y="0.62500" width="0.75000"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException label="(:COL54 IS NULL)">
                    <font face="helvetica" size="8"/>
                    <formatVisualSettings borderPattern="solid"
                     borderForegroundColor="gray96"/>
                  <cond name="first" column="COL54" exception="11"
                   conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout formatTrigger="f_col54formattrigger"/>
              <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
            </field>
            <field name="F_COL55" source="COL55" minWidowLines="1" spacing="0"
             alignment="center">
              <font face="helvetica" size="8"/>
              <geometryInfo x="0.87500" y="0.62500" width="0.75000"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException label="(:COL55 IS NULL)">
                    <font face="helvetica" size="8"/>
                    <formatVisualSettings borderPattern="solid"
                     borderForegroundColor="gray96"/>
                  <cond name="first" column="COL55" exception="11"
                   conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout formatTrigger="f_col55formattrigger"/>
              <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
            </field>
            <field name="F_COL56" source="COL56" minWidowLines="1" spacing="0"
             alignment="center">
              <font face="helvetica" size="8"/>
              <geometryInfo x="1.62500" y="0.62500" width="0.75000"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException label="(:COL56 IS NULL)">
                    <font face="helvetica" size="8"/>
                    <formatVisualSettings borderPattern="solid"
                     borderForegroundColor="gray96"/>
                  <cond name="first" column="COL56" exception="11"
                   conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout formatTrigger="f_col56formattrigger"/>
              <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
            </field>
            <field name="F_COL57" source="COL57" minWidowLines="1" spacing="0"
             alignment="start">
              <font face="helvetica" size="8"/>
              <geometryInfo x="2.37500" y="0.62500" width="0.75000"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException label="(:COL57 IS NULL)">
                    <font face="helvetica" size="8"/>
                    <formatVisualSettings borderPattern="solid"
                     borderForegroundColor="gray96"/>
                  <cond name="first" column="COL57" exception="11"
                   conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout formatTrigger="f_col57formattrigger"/>
              <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
            </field>
            <field name="F_COL58" source="COL58" minWidowLines="1" spacing="0"
             alignment="start">
              <font face="helvetica" size="8"/>
              <geometryInfo x="3.12500" y="0.62500" width="0.75000"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException label="(:COL58 IS NULL)">
                    <font face="helvetica" size="8"/>
                    <formatVisualSettings borderPattern="solid"
                     borderForegroundColor="gray96"/>
                  <cond name="first" column="COL58" exception="11"
                   conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout formatTrigger="f_col58formattrigger"/>
              <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
            </field>
            <field name="F_COL59" source="COL59" minWidowLines="1" spacing="0"
             alignment="start">
              <font face="helvetica" size="8"/>
              <geometryInfo x="3.87500" y="0.62500" width="0.75000"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException label="(:COL59 IS NULL)">
                    <font face="helvetica" size="8"/>
                    <formatVisualSettings borderPattern="solid"
                     borderForegroundColor="gray96"/>
                  <cond name="first" column="COL59" exception="11"
                   conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout formatTrigger="f_col59formattrigger"/>
              <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
            </field>
            <field name="F_COL60" source="COL60" minWidowLines="1" spacing="0"
             alignment="start">
              <font face="helvetica" size="8"/>
              <geometryInfo x="4.62500" y="0.62500" width="0.75000"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException label="(:COL60 IS NULL)">
                    <font face="helvetica" size="8"/>
                    <formatVisualSettings borderPattern="solid"
                     borderForegroundColor="gray96"/>
                  <cond name="first" column="COL60" exception="11"
                   conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout formatTrigger="f_col60formattrigger"/>
              <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
            </field>
            <field name="F_COL61" source="COL61" minWidowLines="1" spacing="0"
             alignment="start">
              <font face="helvetica" size="8"/>
              <geometryInfo x="6.12500" y="0.62500" width="0.75000"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException label="(:COL61 IS NULL)">
                    <font face="helvetica" size="8"/>
                    <formatVisualSettings borderPattern="solid"
                     borderForegroundColor="gray96"/>
                  <cond name="first" column="COL61" exception="11"
                   conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout formatTrigger="f_col61formattrigger"/>
              <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
            </field>
            <field name="F_COL62" source="COL62" minWidowLines="1" spacing="0"
             alignment="start">
              <font face="helvetica" size="8"/>
              <geometryInfo x="6.87500" y="0.62500" width="0.75000"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException label="(:COL62 IS NULL)">
                    <font face="helvetica" size="8"/>
                    <formatVisualSettings borderPattern="solid"
                     borderForegroundColor="gray96"/>
                  <cond name="first" column="COL62" exception="11"
                   conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout formatTrigger="f_col62formattrigger"/>
              <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
            </field>
            <field name="F_COL63" source="COL63" minWidowLines="1" spacing="0"
             alignment="start">
              <font face="helvetica" size="8"/>
              <geometryInfo x="5.37500" y="0.62500" width="0.75000"
               height="0.18750"/>
              <generalLayout verticalElasticity="expand">
                <conditionalFormat>
                  <formatException label="(:COL63 IS NULL)">
                    <font face="helvetica" size="8"/>
                    <formatVisualSettings borderPattern="solid"
                     borderForegroundColor="gray96"/>
                  <cond name="first" column="COL63" exception="11"
                   conjunction="1"/>
                  </formatException>
                </conditionalFormat>
              </generalLayout>
              <advancedLayout formatTrigger="f_col63formattrigger"/>
              <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
            </field>
          </repeatingFrame>
          <field name="F_CS_COL55" source="CS_COL55" minWidowLines="1"
           spacing="single" alignment="center">
            <font face="Courier New" size="10"/>
            <geometryInfo x="0.87500" y="0.81250" width="0.75000"
             height="0.18750"/>
            <generalLayout>
              <conditionalFormat>
                <formatException label="(:CS_COL55 IS NULL)">
                  <font face="Courier New" size="10"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="TableCell"/>
                <cond name="first" column="CS_COL55" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_cs_col55formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="TableCell" linePattern="solid"
             lineForegroundColor="gray96"/>
          </field>
          <field name="F_CS_COL56" source="CS_COL56" minWidowLines="1"
           spacing="single" alignment="center">
            <font face="Courier New" size="10"/>
            <geometryInfo x="1.62500" y="0.81250" width="0.75000"
             height="0.18750"/>
            <generalLayout>
              <conditionalFormat>
                <formatException label="(:CS_COL56 IS NULL)">
                  <font face="Courier New" size="10"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="TableCell" borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="CS_COL56" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_cs_col56formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="TableCell" linePattern="solid"
             lineForegroundColor="gray96"/>
          </field>
          <field name="F_CS_COL57" source="CS_COL57" minWidowLines="1"
           spacing="single" alignment="center">
            <font face="Courier New" size="10"/>
            <geometryInfo x="2.37500" y="0.81250" width="0.75000"
             height="0.18750"/>
            <generalLayout>
              <conditionalFormat>
                <formatException label="(:CS_COL57 IS NULL)">
                  <font face="Courier New" size="10"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="TableCell" borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="CS_COL57" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_cs_col57formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="TableCell" linePattern="solid"
             lineForegroundColor="gray96"/>
          </field>
          <field name="F_CS_COL58" source="CS_COL58" minWidowLines="1"
           spacing="single" alignment="center">
            <font face="Courier New" size="10"/>
            <geometryInfo x="3.12500" y="0.81250" width="0.75000"
             height="0.18750"/>
            <generalLayout>
              <conditionalFormat>
                <formatException label="(:CS_COL58 IS NULL)">
                  <font face="Courier New" size="10"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="TableCell" borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="CS_COL58" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_cs_col58formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="TableCell" linePattern="solid"
             lineForegroundColor="gray96"/>
          </field>
          <field name="F_CS_COL59" source="CS_COL59" minWidowLines="1"
           spacing="single" alignment="center">
            <font face="Courier New" size="10"/>
            <geometryInfo x="3.87500" y="0.81250" width="0.75000"
             height="0.18750"/>
            <generalLayout>
              <conditionalFormat>
                <formatException label="(:CS_COL59 IS NULL)">
                  <font face="Courier New" size="10"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="TableCell" borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="CS_COL59" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_cs_col59formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="TableCell" linePattern="solid"
             lineForegroundColor="gray96"/>
          </field>
          <field name="F_CS_COL60" source="CS_COL60" minWidowLines="1"
           spacing="single" alignment="center">
            <font face="Courier New" size="10"/>
            <geometryInfo x="4.62500" y="0.81250" width="0.75000"
             height="0.18750"/>
            <generalLayout>
              <conditionalFormat>
                <formatException label="(:CS_COL60 IS NULL)">
                  <font face="Courier New" size="10"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="TableCell" borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="CS_COL60" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_cs_col60formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="TableCell" linePattern="solid"
             lineForegroundColor="gray96"/>
          </field>
          <field name="F_CS_COL61" source="CS_COL61" minWidowLines="1"
           spacing="single" alignment="center">
            <font face="Courier New" size="10"/>
            <geometryInfo x="5.37500" y="0.81250" width="0.75000"
             height="0.18750"/>
            <generalLayout>
              <conditionalFormat>
                <formatException label="(:CS_COL61 IS NULL)">
                  <font face="Courier New" size="10"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="TableCell" borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="CS_COL61" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_cs_col61formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="TableCell" linePattern="solid"
             lineForegroundColor="gray96"/>
          </field>
          <field name="F_CS_COL62" source="CS_COL62" minWidowLines="1"
           spacing="single" alignment="center">
            <font face="Courier New" size="10"/>
            <geometryInfo x="6.12500" y="0.81250" width="0.75000"
             height="0.18750"/>
            <generalLayout>
              <conditionalFormat>
                <formatException label="(:CS_COL62 IS NULL)">
                  <font face="Courier New" size="10"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="TableCell" borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="CS_COL62" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_cs_col62formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="TableCell" linePattern="solid"
             lineForegroundColor="gray96"/>
          </field>
          <field name="F_CS_COL63" source="CS_COL63" minWidowLines="1"
           spacing="single" alignment="center">
            <font face="Courier New" size="10"/>
            <geometryInfo x="6.87500" y="0.81250" width="0.75000"
             height="0.18750"/>
            <generalLayout>
              <conditionalFormat>
                <formatException label="(:CS_COL63 IS NULL)">
                  <font face="Courier New" size="10"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="TableCell" borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="CS_COL63" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_cs_col63formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="TableCell" linePattern="solid"
             lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL3" source="COL3" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="1.62500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL3 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL3" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col3formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL2" source="COL2" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="0.87500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL2 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL2" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col2formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL4" source="COL4" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="2.37500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL4 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL4" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col4formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL5" source="COL5" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="3.12500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL5 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL5" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col5formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL6" source="COL6" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="3.87500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL6 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL6" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col6formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL7" source="COL7" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="4.62500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL7 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL7" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col7formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL8" source="COL8" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="5.37500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL8 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL8" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col8formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL9" source="COL9" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="6.12500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL9 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL9" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col9formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL10" source="COL10" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="6.87500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL10 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL10" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col10formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL11" source="COL11" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="7.62500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL11 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL11" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col11formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL12" source="COL12" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="8.37500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL12 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL12" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col12formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL13" source="COL13" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="9.12500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL13 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL13" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col13formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL14" source="COL14" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="9.87500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL14 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL14" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col14formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL15" source="COL15" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="10.62500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL15 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL15" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col15formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL16" source="COL16" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="11.37500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL16 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL16" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col16formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL17" source="COL17" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="12.12500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL17 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL17" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col17formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL18" source="COL18" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="12.87500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL18 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL18" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col18formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL19" source="COL19" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="13.62500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL19 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL19" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col19formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL20" source="COL20" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="14.37500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL20 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL20" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col20formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL21" source="COL21" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="15.12500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL21 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL21" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col21formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL22" source="COL22" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="15.87500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL22 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL22" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col22formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL23" source="COL23" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="16.62500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL23 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL23" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col23formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL24" source="COL24" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="17.37500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL24 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL24" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col24formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL25" source="COL25" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="18.12500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL25 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL25" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col25formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL26" source="COL26" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="18.87500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL26 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL26" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col26formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL27" source="COL27" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="19.62500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL27 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL27" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col27formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL28" source="COL28" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="20.37500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL28 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL28" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col28formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL29" source="COL29" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="21.12500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL29 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL29" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col29formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL30" source="COL30" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="21.87500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL30 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL30" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col30formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL31" source="COL31" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="22.62500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL31 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL31" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col31formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL32" source="COL32" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="23.37500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL32 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL32" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col32formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL33" source="COL33" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="24.12500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL33 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL33" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col33formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL34" source="COL34" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="24.87500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL34 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL34" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col34formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL35" source="COL35" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="25.62500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL35 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL35" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col35formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL36" source="COL36" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="26.37500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL36 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL36" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col36formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL37" source="COL37" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="27.12500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL37 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL37" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col37formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL38" source="COL38" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="27.87500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL38 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL38" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col38formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL39" source="COL39" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="28.62500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL39 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL39" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col39formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL40" source="COL40" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="29.37500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL40 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL40" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col40formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL41" source="COL41" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="30.12500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL41 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL41" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col41formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL42" source="COL42" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="30.87500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL42 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL42" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col42formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL43" source="COL43" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="31.62500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL43 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL43" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col43formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL44" source="COL44" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="32.37500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL44 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL44" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col44formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL45" source="COL45" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="33.12500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL45 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL45" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col45formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL46" source="COL46" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="33.87500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL46 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL46" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col46formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL47" source="COL47" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="34.62500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL47 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL47" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col47formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL48" source="COL48" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="35.37500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL48 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL48" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col48formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL49" source="COL49" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="36.12500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL49 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL49" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col49formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL50" source="COL50" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="36.87500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL50 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL50" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col50formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL51" source="COL51" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="37.62500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL51 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL51" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col51formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL52" source="COL52" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="38.37500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL52 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL52" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col52formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
          <field name="F_COL53" source="COL53" minWidowLines="1" spacing="0"
           alignment="start">
            <font face="helvetica" size="8" bold="yes" textColor="TextColor"/>
            <geometryInfo x="39.12500" y="0.43750" width="0.75000"
             height="0.18750"/>
            <generalLayout verticalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL53 IS NULL)">
                  <font face="helvetica" size="8" bold="yes"
                   textColor="TextColor"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray96"/>
                <cond name="first" column="COL53" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout printObjectOnPage="allPage"
             basePrintingOn="enclosingObject"
             formatTrigger="f_col53formattrigger"/>
            <visualSettings linePattern="solid" lineForegroundColor="gray96"/>
          </field>
        </repeatingFrame>
      </frame>
    </body>
  </section>
  </layout>
  <programUnits>
    <function name="g_filagroupfilter">
      <textSource>
      <![CDATA[function G_FILAGroupFilter return boolean is
begin
  
  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col2formattrigger">
      <textSource>
      <![CDATA[function F_COL2FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL2 IS NULL)
  then
    return (TRUE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col1formattrigger">
      <textSource>
      <![CDATA[function F_COL1FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL1 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col3formattrigger">
      <textSource>
      <![CDATA[function F_COL3FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL3 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col53formattrigger">
      <textSource>
      <![CDATA[function F_COL53FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL53 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col52formattrigger">
      <textSource>
      <![CDATA[function F_COL52FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL52 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col51formattrigger">
      <textSource>
      <![CDATA[function F_COL51FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL51 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col50formattrigger">
      <textSource>
      <![CDATA[function F_COL50FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL50 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col49formattrigger">
      <textSource>
      <![CDATA[function F_COL49FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL49 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col48formattrigger">
      <textSource>
      <![CDATA[function F_COL48FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL48 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col47formattrigger">
      <textSource>
      <![CDATA[function F_COL47FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL47 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col46formattrigger">
      <textSource>
      <![CDATA[function F_COL46FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL46 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col43formattrigger">
      <textSource>
      <![CDATA[function F_COL43FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL43 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col42formattrigger">
      <textSource>
      <![CDATA[function F_COL42FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL42 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col41formattrigger">
      <textSource>
      <![CDATA[function F_COL41FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL41 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col40formattrigger">
      <textSource>
      <![CDATA[function F_COL40FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL40 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col39formattrigger">
      <textSource>
      <![CDATA[function F_COL39FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL39 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col38formattrigger">
      <textSource>
      <![CDATA[function F_COL38FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL38 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col37formattrigger">
      <textSource>
      <![CDATA[function F_COL37FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL37 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col36formattrigger">
      <textSource>
      <![CDATA[function F_COL36FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL36 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col35formattrigger">
      <textSource>
      <![CDATA[function F_COL35FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL35 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col34formattrigger">
      <textSource>
      <![CDATA[function F_COL34FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL34 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col33formattrigger">
      <textSource>
      <![CDATA[function F_COL33FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL33 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col32formattrigger">
      <textSource>
      <![CDATA[function F_COL32FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL32 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col31formattrigger">
      <textSource>
      <![CDATA[function F_COL31FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL31 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col30formattrigger">
      <textSource>
      <![CDATA[function F_COL30FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL30 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col29formattrigger">
      <textSource>
      <![CDATA[function F_COL29FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL29 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col28formattrigger">
      <textSource>
      <![CDATA[function F_COL28FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL28 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col27formattrigger">
      <textSource>
      <![CDATA[function F_COL27FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL27 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col26formattrigger">
      <textSource>
      <![CDATA[function F_COL26FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL26 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col25formattrigger">
      <textSource>
      <![CDATA[function F_COL25FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL25 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col24formattrigger">
      <textSource>
      <![CDATA[function F_COL24FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL24 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col23formattrigger">
      <textSource>
      <![CDATA[function F_COL23FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL23 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col22formattrigger">
      <textSource>
      <![CDATA[function F_COL22FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL22 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col21formattrigger">
      <textSource>
      <![CDATA[function F_COL21FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL21 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col20formattrigger">
      <textSource>
      <![CDATA[function F_COL20FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL20 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col19formattrigger">
      <textSource>
      <![CDATA[function F_COL19FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL19 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col18formattrigger">
      <textSource>
      <![CDATA[function F_COL18FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL18 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col17formattrigger">
      <textSource>
      <![CDATA[function F_COL17FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL17 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col16formattrigger">
      <textSource>
      <![CDATA[function F_COL16FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL16 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col15formattrigger">
      <textSource>
      <![CDATA[function F_COL15FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL15 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col14formattrigger">
      <textSource>
      <![CDATA[function F_COL14FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL14 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col13formattrigger">
      <textSource>
      <![CDATA[function F_COL13FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL13 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col12formattrigger">
      <textSource>
      <![CDATA[function F_COL12FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL12 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col11formattrigger">
      <textSource>
      <![CDATA[function F_COL11FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL11 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col10formattrigger">
      <textSource>
      <![CDATA[function F_COL10FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL10 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col9formattrigger">
      <textSource>
      <![CDATA[function F_COL9FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL9 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col62formattrigger">
      <textSource>
      <![CDATA[function F_COL62FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL62 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col61formattrigger">
      <textSource>
      <![CDATA[function F_COL61FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL61 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col63formattrigger">
      <textSource>
      <![CDATA[function F_COL63FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL63 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col8formattrigger">
      <textSource>
      <![CDATA[function F_COL8FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL8 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col60formattrigger">
      <textSource>
      <![CDATA[function F_COL60FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL60 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col7formattrigger">
      <textSource>
      <![CDATA[function F_COL7FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL7 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col6formattrigger">
      <textSource>
      <![CDATA[function F_COL6FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL6 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col59formattrigger">
      <textSource>
      <![CDATA[function F_COL59FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL59 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col58formattrigger">
      <textSource>
      <![CDATA[function F_COL58FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL58 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col5formattrigger">
      <textSource>
      <![CDATA[function F_COL5FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL5 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col57formattrigger">
      <textSource>
      <![CDATA[function F_COL57FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL57 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col4formattrigger">
      <textSource>
      <![CDATA[function F_COL4FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL4 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col56formattrigger">
      <textSource>
      <![CDATA[function F_COL56FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL56 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col55formattrigger">
      <textSource>
      <![CDATA[function F_COL55FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL55 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col54formattrigger">
      <textSource>
      <![CDATA[function F_COL54FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL54 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col44formattrigger">
      <textSource>
      <![CDATA[function F_COL44FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL44 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_col45formattrigger">
      <textSource>
      <![CDATA[function F_COL45FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:COL45 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="cf_col55formula" returnType="number">
      <textSource>
      <![CDATA[function CF_COL55Formula return Number is
begin
  RETURN TO_NUMBER(:COL55);
end;]]>
      </textSource>
    </function>
    <function name="f_cs_col55formattrigger">
      <textSource>
      <![CDATA[function F_CS_COL55FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CS_COL55 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="cf_col56formula" returnType="number">
      <textSource>
      <![CDATA[function CF_COL56Formula return Number is
begin
  RETURN TO_NUMBER(:COL56);
end;]]>
      </textSource>
    </function>
    <function name="f_cs_col56formattrigger">
      <textSource>
      <![CDATA[function F_CS_COL56FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CS_COL56 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="cf_col57formula" returnType="number">
      <textSource>
      <![CDATA[function CF_COL57Formula return Number is
begin
  RETURN TO_NUMBER(:COL57);
end;]]>
      </textSource>
    </function>
    <function name="f_cs_col57formattrigger">
      <textSource>
      <![CDATA[function F_CS_COL57FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CS_COL57 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="cf_col58formula" returnType="number">
      <textSource>
      <![CDATA[function CF_COL58Formula return Number is
begin
  RETURN TO_NUMBER(:COL58);
end;]]>
      </textSource>
    </function>
    <function name="f_cs_col58formattrigger">
      <textSource>
      <![CDATA[function F_CS_COL58FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CS_COL58 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="cf_col59formula" returnType="number">
      <textSource>
      <![CDATA[function CF_COL59Formula return Number is
begin
  RETURN TO_NUMBER(:COL59);
end;]]>
      </textSource>
    </function>
    <function name="f_cs_col59formattrigger">
      <textSource>
      <![CDATA[function F_CS_COL59FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CS_COL59 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="cf_col60formula" returnType="number">
      <textSource>
      <![CDATA[function CF_COL60Formula return Number is
begin
  RETURN TO_NUMBER(:COL60);
end;]]>
      </textSource>
    </function>
    <function name="f_cs_col60formattrigger">
      <textSource>
      <![CDATA[function F_CS_COL60FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CS_COL60 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="cf_col61formula" returnType="number">
      <textSource>
      <![CDATA[function CF_COL61Formula return Number is
begin
  RETURN TO_NUMBER(:COL61);
end;]]>
      </textSource>
    </function>
    <function name="cf_col62formula" returnType="number">
      <textSource>
      <![CDATA[function CF_COL62Formula return Number is
begin
  RETURN TO_NUMBER(:COL62);
end;]]>
      </textSource>
    </function>
    <function name="cf_col63formula" returnType="number">
      <textSource>
      <![CDATA[function CF_COL63Formula return Number is
begin
  RETURN TO_NUMBER(:COL63);
end;]]>
      </textSource>
    </function>
    <function name="f_cs_col61formattrigger">
      <textSource>
      <![CDATA[function F_CS_COL61FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CS_COL61 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_cs_col62formattrigger">
      <textSource>
      <![CDATA[function F_CS_COL62FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CS_COL62 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="f_cs_col63formattrigger">
      <textSource>
      <![CDATA[function F_CS_COL63FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CS_COL63 IS NULL)
  then
    return (FALSE);
  end if;

  return (TRUE);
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
   templateName="rwbeige"/>
  <reportWebSettings>
  <![CDATA[]]>
  </reportWebSettings>
</report>
</rw:objects>
-->

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">

<HTML>

<HEAD>
  <TITLE> Your Title </TITLE>
  <rw:style id="rwbeige166">
<link rel="StyleSheet" type="text/css" href="css/rwbeige.css">
</rw:style>

  <META http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
</HEAD>

<BODY bgColor="#ffffff" link="#000000" vLink="#000000">

<TABLE border=0 cellPadding=0 cellSpacing=0 width="100%">
  <TBODY>
  <TR>
    <TD bgColor="#ffffff" rowSpan=2 vAlign=middle width=188><IMG alt="" src="images/rwbeige_logo.gif" width="135" height="36"></TD>
    <TD bgColor="#ffffff" height=40 vAlign=top><IMG alt="" height=1 src="images/stretch.gif" width=5></TD>
    <TD align=right bgColor="#ffffff" vAlign=bottom>&nbsp;</TD>
  </TR>
  </TBODY>
</TABLE>

<TABLE bgColor="#ff0000" border=0 cellPadding=0 cellSpacing=0 width="100%">
  <TBODY>
  <TR>
    <TD bgColor="#ff0000" class="OraColumnHeader">&nbsp;</TD>
  </TR>
  </TBODY>
</TABLE>

<TABLE border=0 cellPadding=0 cellSpacing=0 width="100%">
  <TBODY>
  <TR>
    <TD bgColor="#ff0000" vAlign=top class="OraColumnHeader"><IMG alt="" border=0 height=17 src="images/topcurl.gif" width=30></TD>
    <TD vAlign=top width="100%">
      <TABLE border=0 cellPadding=0 cellSpacing=0 width="100%">
        <TBODY>
        <TR>
          <TD bgColor="#000000" height=1><IMG alt="" border=0 height=1 src="images/stretch.gif" width=1></TD>
        </TR>
        <TR>
          <TD bgColor="#9a9c9a" height=1><IMG alt="" border=0 height=1 src="images/stretch.gif" width=1></TD>
        </TR>
        <TR>
          <TD bgColor="#b3b4b3" height=1><IMG alt="" border=0 height=1 src="images/stretch.gif" width=1></TD>
        </TR>
        </TBODY>
      </TABLE>
    </TD>
  </TR>
  </TBODY>
</TABLE>

<TABLE width="100%" border="0" cellspacing="0" cellpadding="0">
  <TR>
    <TD width="29%" valign="top">
      <TABLE width="77%" border="0" cellspacing="0" cellpadding="0">
        <TR>
          <TD width="10%" class="OraCellText"><IMG alt="" src="images/blue_d_arrow.gif" width="10" height="10"></TD>
          <TD width="90%" class="OraCellText">Navigation goes here </TD>
        </TR>
        <TR>
          <TD width="10%" class="OraCellText"><IMG alt="" src="images/blue_r_arrow.gif" width="10" height="10"></TD>
          <TD width="90%" class="OraCellText">Navigation Item</TD>
        </TR>
      </TABLE>
    </TD>
    <TD width="71%">
      <DIV align="center">
      <!-- Data Area Generated by Reports Developer -->
<rw:dataArea id="MGFILAGRPFR12">
<rw:foreach id="RGFILA121" src="G_FILA">
<!-- Start GetGroupHeader/n --> <table class="OraTable">
 <caption class="OraHeader">  <br>Col1 <rw:field id="F_COL1" src="COL1" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL1 </rw:field><br>
Col2 <rw:field id="F_COL2" src="COL2" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL2 </rw:field><br>
Col3 <rw:field id="F_COL3" src="COL3" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL3 </rw:field><br>
Col4 <rw:field id="F_COL4" src="COL4" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL4 </rw:field><br>
Col5 <rw:field id="F_COL5" src="COL5" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL5 </rw:field><br>
Col6 <rw:field id="F_COL6" src="COL6" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL6 </rw:field><br>
Col7 <rw:field id="F_COL7" src="COL7" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL7 </rw:field><br>
Col8 <rw:field id="F_COL8" src="COL8" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL8 </rw:field><br>
Col9 <rw:field id="F_COL9" src="COL9" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL9 </rw:field><br>
Col10 <rw:field id="F_COL10" src="COL10" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL10 </rw:field><br>
Col11 <rw:field id="F_COL11" src="COL11" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL11 </rw:field><br>
Col12 <rw:field id="F_COL12" src="COL12" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL12 </rw:field><br>
Col13 <rw:field id="F_COL13" src="COL13" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL13 </rw:field><br>
Col14 <rw:field id="F_COL14" src="COL14" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL14 </rw:field><br>
Col15 <rw:field id="F_COL15" src="COL15" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL15 </rw:field><br>
Col16 <rw:field id="F_COL16" src="COL16" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL16 </rw:field><br>
Col17 <rw:field id="F_COL17" src="COL17" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL17 </rw:field><br>
Col18 <rw:field id="F_COL18" src="COL18" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL18 </rw:field><br>
Col19 <rw:field id="F_COL19" src="COL19" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL19 </rw:field><br>
Col20 <rw:field id="F_COL20" src="COL20" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL20 </rw:field><br>
Col21 <rw:field id="F_COL21" src="COL21" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL21 </rw:field><br>
Col22 <rw:field id="F_COL22" src="COL22" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL22 </rw:field><br>
Col23 <rw:field id="F_COL23" src="COL23" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL23 </rw:field><br>
Col24 <rw:field id="F_COL24" src="COL24" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL24 </rw:field><br>
Col25 <rw:field id="F_COL25" src="COL25" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL25 </rw:field><br>
Col26 <rw:field id="F_COL26" src="COL26" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL26 </rw:field><br>
Col27 <rw:field id="F_COL27" src="COL27" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL27 </rw:field><br>
Col28 <rw:field id="F_COL28" src="COL28" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL28 </rw:field><br>
Col29 <rw:field id="F_COL29" src="COL29" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL29 </rw:field><br>
Col30 <rw:field id="F_COL30" src="COL30" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL30 </rw:field><br>
Col31 <rw:field id="F_COL31" src="COL31" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL31 </rw:field><br>
Col32 <rw:field id="F_COL32" src="COL32" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL32 </rw:field><br>
Col33 <rw:field id="F_COL33" src="COL33" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL33 </rw:field><br>
Col34 <rw:field id="F_COL34" src="COL34" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL34 </rw:field><br>
Col35 <rw:field id="F_COL35" src="COL35" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL35 </rw:field><br>
Col36 <rw:field id="F_COL36" src="COL36" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL36 </rw:field><br>
Col37 <rw:field id="F_COL37" src="COL37" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL37 </rw:field><br>
Col38 <rw:field id="F_COL38" src="COL38" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL38 </rw:field><br>
Col39 <rw:field id="F_COL39" src="COL39" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL39 </rw:field><br>
Col40 <rw:field id="F_COL40" src="COL40" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL40 </rw:field><br>
Col41 <rw:field id="F_COL41" src="COL41" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL41 </rw:field><br>
Col42 <rw:field id="F_COL42" src="COL42" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL42 </rw:field><br>
Col43 <rw:field id="F_COL43" src="COL43" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL43 </rw:field><br>
Col44 <rw:field id="F_COL44" src="COL44" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL44 </rw:field><br>
Col45 <rw:field id="F_COL45" src="COL45" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL45 </rw:field><br>
Col46 <rw:field id="F_COL46" src="COL46" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL46 </rw:field><br>
Col47 <rw:field id="F_COL47" src="COL47" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL47 </rw:field><br>
Col48 <rw:field id="F_COL48" src="COL48" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL48 </rw:field><br>
Col49 <rw:field id="F_COL49" src="COL49" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL49 </rw:field><br>
Col50 <rw:field id="F_COL50" src="COL50" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL50 </rw:field><br>
Col51 <rw:field id="F_COL51" src="COL51" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL51 </rw:field><br>
Col52 <rw:field id="F_COL52" src="COL52" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL52 </rw:field><br>
Col53 <rw:field id="F_COL53" src="COL53" breakLevel="RGFILA121" breakValue="&nbsp;"> F_COL53 </rw:field><br>
 </caption>
<!-- End GetGroupHeader/n -->   <tr>
    <td valign="top">
    <table class="OraTable" summary="">
     <!-- Header -->
     <thead>
      <tr>
       <th <rw:id id="HBCOL5412" asArray="no"/> class="OraColumnHeader"> Col54 </th>
       <th <rw:id id="HBCOL5512" asArray="no"/> class="OraColumnHeader"> Col55 </th>
       <th <rw:id id="HBCOL5612" asArray="no"/> class="OraColumnHeader"> Col56 </th>
       <th <rw:id id="HBCOL5712" asArray="no"/> class="OraColumnHeader"> Col57 </th>
       <th <rw:id id="HBCOL5812" asArray="no"/> class="OraColumnHeader"> Col58 </th>
       <th <rw:id id="HBCOL5912" asArray="no"/> class="OraColumnHeader"> Col59 </th>
       <th <rw:id id="HBCOL6012" asArray="no"/> class="OraColumnHeader"> Col60 </th>
       <th <rw:id id="HBCOL6112" asArray="no"/> class="OraColumnHeader"> Col61 </th>
       <th <rw:id id="HBCOL6212" asArray="no"/> class="OraColumnHeader"> Col62 </th>
       <th <rw:id id="HBCOL6312" asArray="no"/> class="OraColumnHeader"> Col63 </th>
      </tr>
     </thead>
     <!-- Body -->
     <tbody>
      <rw:foreach id="RGFILA1121" src="G_FILA1">
       <tr>
        <td <rw:headers id="HFCOL5412" src="HBCOL5412"/> class="OraCellText"><rw:field id="FCOL5412" src="COL54" nullValue="&nbsp;"> F_COL54 </rw:field></td>
        <td <rw:headers id="HFCOL5512" src="HBCOL5512"/> class="OraCellText"><rw:field id="FCOL5512" src="COL55" nullValue="&nbsp;"> F_COL55 </rw:field></td>
        <td <rw:headers id="HFCOL5612" src="HBCOL5612"/> class="OraCellText"><rw:field id="FCOL5612" src="COL56" nullValue="&nbsp;"> F_COL56 </rw:field></td>
        <td <rw:headers id="HFCOL5712" src="HBCOL5712"/> class="OraCellText"><rw:field id="FCOL5712" src="COL57" nullValue="&nbsp;"> F_COL57 </rw:field></td>
        <td <rw:headers id="HFCOL5812" src="HBCOL5812"/> class="OraCellText"><rw:field id="FCOL5812" src="COL58" nullValue="&nbsp;"> F_COL58 </rw:field></td>
        <td <rw:headers id="HFCOL5912" src="HBCOL5912"/> class="OraCellText"><rw:field id="FCOL5912" src="COL59" nullValue="&nbsp;"> F_COL59 </rw:field></td>
        <td <rw:headers id="HFCOL6012" src="HBCOL6012"/> class="OraCellText"><rw:field id="FCOL6012" src="COL60" nullValue="&nbsp;"> F_COL60 </rw:field></td>
        <td <rw:headers id="HFCOL6112" src="HBCOL6112"/> class="OraCellText"><rw:field id="FCOL6112" src="COL61" nullValue="&nbsp;"> F_COL61 </rw:field></td>
        <td <rw:headers id="HFCOL6212" src="HBCOL6212"/> class="OraCellText"><rw:field id="FCOL6212" src="COL62" nullValue="&nbsp;"> F_COL62 </rw:field></td>
        <td <rw:headers id="HFCOL6312" src="HBCOL6312"/> class="OraCellText"><rw:field id="FCOL6312" src="COL63" nullValue="&nbsp;"> F_COL63 </rw:field></td>
       </tr>
      </rw:foreach>
     </tbody>
     <tr>
     </tr>
    </table>
   </td>
  </tr>
 </table>
</rw:foreach>
<table class="OraTable" summary="">
</table>
</rw:dataArea> <!-- id="MGFILAGRPFR12" -->
<!-- End of Data Area Generated by Reports Developer -->

      </DIV>
    </TD>
  </TR>
</TABLE>

<P>
  <BR>
</P>

<TABLE border=0 cellPadding=0 cellSpacing=0 width="100%">
  <TBODY>
  <TR>
    <TD bgColor="#000000" colSpan=2><IMG alt="" border=0 height=1 src="images/stretch.gif" width=1></TD>
  </TR>
  <TR>
    <TD bgColor="#ff0000" colSpan=2 class="OraColumnHeader"><IMG alt="" border=0 height=4 src="images/stretch.gif" width=1></TD>
  </TR>
  <TR>
    <TD bgColor="#000000" colSpan=2><IMG alt="" border=0 height=1 src="images/stretch.gif" width=1></TD>
  </TR>
  <TR>
    <TD bgColor="#ffffff">&nbsp;</TD>
    <TD align=right bgColor="#ffffff">&nbsp;</TD>
  </TR>
  </TBODY>
</TABLE>

</BODY>

</HTML>

<!--
</rw:report>
-->
