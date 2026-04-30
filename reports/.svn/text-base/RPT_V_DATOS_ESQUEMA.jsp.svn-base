<%@ taglib uri="/WEB-INF/lib/reports_tld.jar" prefix="rw" %>
<%@ page language="java" import="java.io.*" errorPage="/rwerror.jsp" session="false" %>
<!--
<rw:report id="report">
<rw:objects id="objects">
<?xml version="1.0" encoding="WINDOWS-1252" ?>
<report name="RPT_V_DATOS_ESQUEMA" DTDVersion="9.0.2.0.10"
 unitOfMeasurement="centimeter">
  <xmlSettings xmlTag="RPT_V_DATOS_ESQUEMA" xmlPrologType="text">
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
    <beforePageHtmlEscape>
    <![CDATA[#NULL#]]>
    </beforePageHtmlEscape>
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
    <userParameter name="P_ESQUEMA" datatype="number" precision="10"
     defaultWidth="0" defaultHeight="0"/>
    <systemParameter name="MODE" initialValue="Default" display="yes"/>
    <systemParameter name="ORIENTATION" initialValue="Default" display="yes"/>
    <dataSource name="Q_1">
      <select>
      <![CDATA[SELECT ALL FILA, ESQUEMA, COL1 , COL2 , COL3 , COL4 , COL5 ,
COL6 , COL7 , COL8 , COL9 ,  COL10,  COL11, 
 COL12,  COL13,  COL14,  COL15,  COL16,  COL17, 
 COL18,  COL19,  COL20,  COL21,  COL22,  COL23, 
 COL24,  COL25,  COL26,  COL27,  COL28,  COL29, 
 COL30,  COL31,  COL32,  COL33,  COL34,  COL35, 
 COL36,  COL37,  COL38,  COL39,  COL40,  COL41, 
 COL42,  COL43,  COL44,  COL45,  COL46,  COL47,
 COL48,  COL49,  COL50,  COL51,  COL52,  COL53
FROM V_DATOS_ESQUEMA 
WHERE ESQUEMA=:P_ESQUEMA]]>
      </select>
      <displayInfo x="9.05960" y="2.67240" width="1.77788" height="0.50788"/>
      <group name="G_1">
        <displayInfo x="8.45995" y="5.08527" width="2.97749" height="4.13246"
        />
        <dataItem name="FILA" datatype="vchar2" columnOrder="12" width="20"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Fila">
          <dataDescriptor expression="FILA" descriptiveExpression="FILA"
           order="1" width="20"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="ESQUEMA" oracleDatatype="number" columnOrder="13"
         width="22" defaultWidth="20000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Esquema">
          <dataDescriptor expression="ESQUEMA" descriptiveExpression="ESQUEMA"
           order="2" oracleDatatype="number" width="22" scale="-127"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL1" datatype="vchar2" columnOrder="14" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col1">
          <dataDescriptor expression="COL1" descriptiveExpression="COL1"
           order="3" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL2" datatype="vchar2" columnOrder="15" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col2">
          <dataDescriptor expression="COL2" descriptiveExpression="COL2"
           order="4" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL3" datatype="vchar2" columnOrder="16" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col3">
          <dataDescriptor expression="COL3" descriptiveExpression="COL3"
           order="5" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL4" datatype="vchar2" columnOrder="17" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col4">
          <dataDescriptor expression="COL4" descriptiveExpression="COL4"
           order="6" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL5" datatype="vchar2" columnOrder="18" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col5">
          <dataDescriptor expression="COL5" descriptiveExpression="COL5"
           order="7" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL6" datatype="vchar2" columnOrder="19" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col6">
          <dataDescriptor expression="COL6" descriptiveExpression="COL6"
           order="8" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL7" datatype="vchar2" columnOrder="20" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col7">
          <dataDescriptor expression="COL7" descriptiveExpression="COL7"
           order="9" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL8" datatype="vchar2" columnOrder="21" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col8">
          <dataDescriptor expression="COL8" descriptiveExpression="COL8"
           order="10" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL9" datatype="vchar2" columnOrder="22" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col9">
          <dataDescriptor expression="COL9" descriptiveExpression="COL9"
           order="11" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL10" datatype="vchar2" columnOrder="23" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col10">
          <dataDescriptor expression="COL10" descriptiveExpression="COL10"
           order="12" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL11" datatype="vchar2" columnOrder="24" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col11">
          <dataDescriptor expression="COL11" descriptiveExpression="COL11"
           order="13" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL12" datatype="vchar2" columnOrder="25" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col12">
          <dataDescriptor expression="COL12" descriptiveExpression="COL12"
           order="14" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL13" datatype="vchar2" columnOrder="26" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col13">
          <dataDescriptor expression="COL13" descriptiveExpression="COL13"
           order="15" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL14" datatype="vchar2" columnOrder="27" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col14">
          <dataDescriptor expression="COL14" descriptiveExpression="COL14"
           order="16" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL15" datatype="vchar2" columnOrder="28" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col15">
          <dataDescriptor expression="COL15" descriptiveExpression="COL15"
           order="17" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL16" datatype="vchar2" columnOrder="29" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col16">
          <dataDescriptor expression="COL16" descriptiveExpression="COL16"
           order="18" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL17" datatype="vchar2" columnOrder="30" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col17">
          <dataDescriptor expression="COL17" descriptiveExpression="COL17"
           order="19" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL18" datatype="vchar2" columnOrder="31" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col18">
          <dataDescriptor expression="COL18" descriptiveExpression="COL18"
           order="20" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL19" datatype="vchar2" columnOrder="32" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col19">
          <dataDescriptor expression="COL19" descriptiveExpression="COL19"
           order="21" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL20" datatype="vchar2" columnOrder="33" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col20">
          <dataDescriptor expression="COL20" descriptiveExpression="COL20"
           order="22" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL21" datatype="vchar2" columnOrder="34" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col21">
          <dataDescriptor expression="COL21" descriptiveExpression="COL21"
           order="23" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL22" datatype="vchar2" columnOrder="35" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col22">
          <dataDescriptor expression="COL22" descriptiveExpression="COL22"
           order="24" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL23" datatype="vchar2" columnOrder="36" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col23">
          <dataDescriptor expression="COL23" descriptiveExpression="COL23"
           order="25" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL24" datatype="vchar2" columnOrder="37" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col24">
          <dataDescriptor expression="COL24" descriptiveExpression="COL24"
           order="26" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL25" datatype="vchar2" columnOrder="38" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col25">
          <dataDescriptor expression="COL25" descriptiveExpression="COL25"
           order="27" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL26" datatype="vchar2" columnOrder="39" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col26">
          <dataDescriptor expression="COL26" descriptiveExpression="COL26"
           order="28" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL27" datatype="vchar2" columnOrder="40" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col27">
          <dataDescriptor expression="COL27" descriptiveExpression="COL27"
           order="29" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL28" datatype="vchar2" columnOrder="41" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col28">
          <dataDescriptor expression="COL28" descriptiveExpression="COL28"
           order="30" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL29" datatype="vchar2" columnOrder="42" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col29">
          <dataDescriptor expression="COL29" descriptiveExpression="COL29"
           order="31" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL30" datatype="vchar2" columnOrder="43" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col30">
          <dataDescriptor expression="COL30" descriptiveExpression="COL30"
           order="32" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL31" datatype="vchar2" columnOrder="44" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col31">
          <dataDescriptor expression="COL31" descriptiveExpression="COL31"
           order="33" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL32" datatype="vchar2" columnOrder="45" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col32">
          <dataDescriptor expression="COL32" descriptiveExpression="COL32"
           order="34" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL33" datatype="vchar2" columnOrder="46" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col33">
          <dataDescriptor expression="COL33" descriptiveExpression="COL33"
           order="35" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL34" datatype="vchar2" columnOrder="47" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col34">
          <dataDescriptor expression="COL34" descriptiveExpression="COL34"
           order="36" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL35" datatype="vchar2" columnOrder="48" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col35">
          <dataDescriptor expression="COL35" descriptiveExpression="COL35"
           order="37" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL36" datatype="vchar2" columnOrder="49" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col36">
          <dataDescriptor expression="COL36" descriptiveExpression="COL36"
           order="38" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL37" datatype="vchar2" columnOrder="50" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col37">
          <dataDescriptor expression="COL37" descriptiveExpression="COL37"
           order="39" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL38" datatype="vchar2" columnOrder="51" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col38">
          <dataDescriptor expression="COL38" descriptiveExpression="COL38"
           order="40" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL39" datatype="vchar2" columnOrder="52" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col39">
          <dataDescriptor expression="COL39" descriptiveExpression="COL39"
           order="41" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL40" datatype="vchar2" columnOrder="53" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col40">
          <dataDescriptor expression="COL40" descriptiveExpression="COL40"
           order="42" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL41" datatype="vchar2" columnOrder="54" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col41">
          <dataDescriptor expression="COL41" descriptiveExpression="COL41"
           order="43" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL42" datatype="vchar2" columnOrder="55" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col42">
          <dataDescriptor expression="COL42" descriptiveExpression="COL42"
           order="44" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL43" datatype="vchar2" columnOrder="56" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col43">
          <dataDescriptor expression="COL43" descriptiveExpression="COL43"
           order="45" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL44" datatype="vchar2" columnOrder="57" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col44">
          <dataDescriptor expression="COL44" descriptiveExpression="COL44"
           order="46" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL45" datatype="vchar2" columnOrder="58" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col45">
          <dataDescriptor expression="COL45" descriptiveExpression="COL45"
           order="47" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL46" datatype="vchar2" columnOrder="59" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col46">
          <dataDescriptor expression="COL46" descriptiveExpression="COL46"
           order="48" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL47" datatype="vchar2" columnOrder="60" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col47">
          <dataDescriptor expression="COL47" descriptiveExpression="COL47"
           order="49" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL48" datatype="vchar2" columnOrder="61" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col48">
          <dataDescriptor expression="COL48" descriptiveExpression="COL48"
           order="50" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL49" datatype="vchar2" columnOrder="62" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col49">
          <dataDescriptor expression="COL49" descriptiveExpression="COL49"
           order="51" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL50" datatype="vchar2" columnOrder="63" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col50">
          <dataDescriptor expression="COL50" descriptiveExpression="COL50"
           order="52" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL51" datatype="vchar2" columnOrder="64" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col51">
          <dataDescriptor expression="COL51" descriptiveExpression="COL51"
           order="53" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL52" datatype="vchar2" columnOrder="65" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col52">
          <dataDescriptor expression="COL52" descriptiveExpression="COL52"
           order="54" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
        <dataItem name="COL53" datatype="vchar2" columnOrder="66" width="100"
         defaultWidth="200000" defaultHeight="10000" columnFlags="1"
         defaultLabel="Col53">
          <dataDescriptor expression="COL53" descriptiveExpression="COL53"
           order="55" width="100"/>
          <dataItemPrivate adtName="" schemaName=""/>
        </dataItem>
      </group>
    </dataSource>
    <formula name="CF_ETAPAS" source="cf_etapasformula" datatype="character"
     width="200" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="0.00000" y="0.00000" width="2.03181" height="0.50788"/>
    </formula>
    <formula name="CF_PROVINCIA" source="cf_provinciaformula"
     datatype="character" width="50" precision="10" defaultWidth="0"
     defaultHeight="0" columnFlags="16" breakOrder="none">
      <displayInfo x="2.03740" y="0.00000" width="2.03181" height="0.50788"/>
    </formula>
    <formula name="CF_APERTURAS" source="cf_aperturasformula"
     datatype="character" width="200" precision="10" defaultWidth="0"
     defaultHeight="0" columnFlags="16" breakOrder="none">
      <displayInfo x="4.07448" y="0.00000" width="2.03181" height="0.50788"/>
    </formula>
    <formula name="CF_MAXCOL" source="cf_maxcolformula" datatype="number"
     width="20" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="6.16490" y="0.00000" width="2.03181" height="0.50788"/>
    </formula>
    <formula name="CF_PERIODO" source="cf_periodoformula" datatype="character"
     width="200" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="8.22865" y="0.00000" width="2.03181" height="0.50788"/>
    </formula>
    <formula name="CF_ANIO_ACUMULADO" source="cf_anio_acumuladoformula"
     datatype="character" width="200" precision="10" defaultWidth="0"
     defaultHeight="0" columnFlags="16" breakOrder="none">
      <displayInfo x="10.29208" y="0.00000" width="2.03181" height="0.50788"/>
    </formula>
    <formula name="CF_FORMATO" source="cf_formatoformula" datatype="character"
     width="200" precision="10" defaultWidth="0" defaultHeight="0"
     columnFlags="16" breakOrder="none">
      <displayInfo x="12.46188" y="0.02635" width="2.03181" height="0.50788"/>
    </formula>
  </data>
  <layout>
    <layoutPrivate maxNumOfVerticalBodyPages="1"/>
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
  <section name="main" width="99.99979" height="49.99974"
   orientation="landscape">
    <body width="97.45979" height="45.14236">
      <location x="1.27000" y="2.85750"/>
      <frame name="M_G_1_GRPFR">
        <geometryInfo x="0.00000" y="1.37635" width="86.36000"
         height="0.80863"/>
        <generalLayout verticalElasticity="expand"
         horizontalElasticity="variable"/>
        <visualSettings fillPattern="transparent"/>
        <repeatingFrame name="R_G_1" source="G_1" printDirection="down"
         minWidowRecords="1" columnMode="no">
          <geometryInfo x="0.00000" y="1.86748" width="86.36000"
           height="0.31750"/>
          <generalLayout verticalElasticity="expand"
           horizontalElasticity="contract"/>
          <advancedLayout formatTrigger="r_g_1formattrigger"/>
          <visualSettings fillPattern="transparent" linePattern="solid"
           lineForegroundColor="gray64" hideTopBorder="yes"/>
          <field name="F_FILA" source="FILA" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="0.00000" y="1.86748" width="0.63500"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_ESQUEMA" source="ESQUEMA" visible="no"
           minWidowLines="1" spacing="0" alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="1.43743" y="1.87492" width="0.60492"
             height="0.31006"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL1" source="COL1" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="0.63500" y="1.86748" width="8.73125"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand"/>
            <advancedLayout formatTrigger="f_col1formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL2" source="COL2" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="9.36625" y="1.86748" width="3.65125"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL2 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL2" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col2formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL3" source="COL3" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="13.01750" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL3 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL3" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col3formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL4" source="COL4" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="14.44625" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL4 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL4" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col4formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL5" source="COL5" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="15.87500" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL5 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL5" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col5formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL6" source="COL6" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="17.30375" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL6 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL6" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col6formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL7" source="COL7" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="18.73250" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL7 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL7" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col7formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL8" source="COL8" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="20.16125" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL8 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL8" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col8formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL9" source="COL9" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="21.59000" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL9 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL9" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col9formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL10" source="COL10" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="23.01875" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL10 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL10" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col10formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL11" source="COL11" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="24.44750" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout pageBreakAfter="yes" verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL11 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL11" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col11formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL12" source="COL12" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="25.87625" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL12 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL12" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col12formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL13" source="COL13" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="27.30500" y="1.86748" width="1.58750"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL13 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL13" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col13formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL14" source="COL14" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="28.89250" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL14 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL14" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col14formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL15" source="COL15" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="30.32125" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL15 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL15" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col15formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL16" source="COL16" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="31.75000" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL16 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL16" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col16formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL17" source="COL17" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="33.17875" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL17 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL17" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col17formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL18" source="COL18" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="34.60750" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL18 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL18" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col18formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL19" source="COL19" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="36.03625" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL19 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL19" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col19formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL20" source="COL20" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="37.46500" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL20 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL20" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col20formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL21" source="COL21" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="38.89375" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL21 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL21" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col21formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL22" source="COL22" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="40.32250" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL22 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL22" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col22formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL23" source="COL23" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="41.75125" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL23 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL23" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col23formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL24" source="COL24" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="43.18000" y="1.86748" width="1.58750"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL24 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL24" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col24formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL25" source="COL25" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="44.76750" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL25 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL25" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col25formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL26" source="COL26" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="46.19625" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL26 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL26" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col26formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL27" source="COL27" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="47.62500" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL27 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL27" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col27formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL28" source="COL28" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="49.05375" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL28 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL28" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col28formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL29" source="COL29" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="50.48250" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL29 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL29" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col29formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL30" source="COL30" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="51.91125" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL30 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL30" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col30formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL31" source="COL31" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="53.34000" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL31 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL31" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col31formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL32" source="COL32" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="54.76875" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL32 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL32" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col32formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL33" source="COL33" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="56.19750" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL33 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL33" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col33formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL34" source="COL34" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="57.62625" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL34 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL34" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col34formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL35" source="COL35" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="59.05500" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL35 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL35" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col35formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL36" source="COL36" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="60.48375" y="1.86748" width="1.58750"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL36 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL36" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col36formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL37" source="COL37" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="62.07125" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL37 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL37" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col37formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL38" source="COL38" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="63.50000" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL38 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL38" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col38formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL39" source="COL39" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="64.92875" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL39 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL39" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col39formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL40" source="COL40" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="66.35750" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL40 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL40" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col40formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL41" source="COL41" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="67.78625" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL41 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL41" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col41formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL42" source="COL42" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="69.21500" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL42 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL42" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col42formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL43" source="COL43" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="70.64375" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL43 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL43" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col43formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL44" source="COL44" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="72.07250" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL44 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL44" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col44formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL45" source="COL45" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="73.50125" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL45 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL45" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col45formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL46" source="COL46" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="74.93000" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL46 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL46" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col46formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL47" source="COL47" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="76.35875" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL47 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL47" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col47formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL48" source="COL48" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="77.78750" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL48 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL48" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col48formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL49" source="COL49" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="79.21625" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL49 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL49" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col49formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL50" source="COL50" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="80.64500" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL50 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL50" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col50formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL51" source="COL51" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="82.07375" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL51 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL51" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col51formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL52" source="COL52" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="83.50250" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL52 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL52" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col52formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
          <field name="F_COL53" source="COL53" minWidowLines="1" spacing="0"
           alignment="center">
            <font face="Arial" size="8"/>
            <geometryInfo x="84.93125" y="1.86748" width="1.42875"
             height="0.31750"/>
            <generalLayout verticalElasticity="expand"
             horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL53 IS NULL)">
                  <font face="Arial" size="6"/>
                  <formatVisualSettings borderPattern="solid"
                   borderForegroundColor="gray64"/>
                <cond name="first" column="COL53" exception="11"
                 conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="f_col53formattrigger"/>
            <visualSettings fillPattern="transparent" linePattern="solid"
             lineForegroundColor="gray64" hideTopBorder="yes"/>
          </field>
        </repeatingFrame>
        <frame name="M_G_1_HDR">
          <geometryInfo x="0.00000" y="1.37635" width="86.36000"
           height="0.48989"/>
          <generalLayout horizontalElasticity="contract"/>
          <advancedLayout printObjectOnPage="allPage"
           basePrintingOn="anchoringObject"/>
          <visualSettings fillPattern="transparent"
           fillBackgroundColor="gray16" linePattern="solid"/>
          <text name="B_FILA" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="0.00000" y="1.37635" width="0.63500"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Fila]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL1" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="0.63500" y="1.37635" width="8.73125"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col1]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL2" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="9.36625" y="1.37635" width="3.65125"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;2&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="2" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col2formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col2]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL3" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="13.01750" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;3&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="3" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col3formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col3]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL4" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="14.44625" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;4&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="4" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col4formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col4]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL5" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="15.87500" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;5&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="5" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col5formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col5]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL6" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="17.30375" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;6&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="6" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col6formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col6]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL7" minWidowLines="1">
            <webSettings containHTMLTags="yes">
            <![CDATA[#NULL#]]>
            </webSettings>
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="18.73250" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;7&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="7" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col7formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col7]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL8" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="20.16125" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;8&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="8" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col8formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col8]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL9" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="21.59000" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;9&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="9" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col9formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col9]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL10" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="23.01875" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;10&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="10" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col10formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col10]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL11" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="24.44750" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout pageBreakAfter="yes" horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;11&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="11" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col11formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col11]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL12" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="25.87625" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;12&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="12" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col12formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col12]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL13" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="27.30500" y="1.37635" width="1.58750"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;13&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="13" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col13formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col13]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL14" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="28.89250" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;14&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="14" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col14formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col14]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL15" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="30.32125" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;15&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="15" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col15formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col15]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL16" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="31.75000" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;16&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="16" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col16formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col16]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL17" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="33.17875" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;17&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="17" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col17formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col17]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL18" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="34.60750" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;18&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="18" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col18formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col18]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL19" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="36.03625" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:COL19 IS NULL)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="r75g88b100" borderPattern="solid"/>
                <cond name="first" column="COL19" exception="11"
                 conjunction="1"/>
                </formatException>
                <formatException label="(:CF_MAXCOL &lt; &apos;19&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="19" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col19formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col19]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL20" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="37.46500" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;20&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="20" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col20formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col20]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL21" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="38.89375" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;21&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="21" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col21formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col21]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL22" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="40.32250" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;22&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="22" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col22formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col22]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL23" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="41.75125" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;23&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="23" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col23formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col23]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL24" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="43.18000" y="1.37635" width="1.58750"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;24&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="24" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col24formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col24]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL25" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="44.76750" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;25&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="25" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col25formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col25]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL26" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="46.19625" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;26&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="26" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col26formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col26]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL27" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="47.62500" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;27&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="27" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col27formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col27]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL28" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="49.05375" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;28&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="28" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col28formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col28]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL29" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="50.48250" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;29&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="29" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col29formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col29]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL30" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="51.91125" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;30&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="30" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col30formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col30]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL31" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="53.34000" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;31&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="31" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col31formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col31]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL32" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="54.76875" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;32&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="32" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col32formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col32]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL33" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="56.19750" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;32&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="32" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col33formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col33]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL34" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="57.62625" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;34&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="34" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col34formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col34]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL35" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="59.05500" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;35&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="35" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col35formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col35]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL36" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="60.48375" y="1.37635" width="1.58750"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;36&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="36" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col36formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col36]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL37" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="62.07125" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;37&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="37" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col37formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col37]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL38" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="63.50000" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;38&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="38" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col38formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col38]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL39" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="64.92875" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;39&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="39" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col39formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col39]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL40" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="66.35750" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;40&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="40" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col40formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col40]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL41" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="67.78625" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;41&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="41" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col41formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col41]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL42" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="69.21500" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;42&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="42" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col42formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col42]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL43" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="70.64375" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;43&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="43" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col43formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col43]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL44" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="72.07250" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;44&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="44" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col44formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col44]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL45" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="73.50125" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;45&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="45" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col45formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col45]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL46" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="74.93000" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;46&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="46" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col46formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col46]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL47" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="76.35875" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;47&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="47" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col47formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col47]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL48" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="77.78750" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;48&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="48" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col48formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col48]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL49" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="79.21625" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;49&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="49" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col49formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col49]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL50" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="80.64500" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;50&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="50" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col50formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col50]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL51" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="82.07375" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;51&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="51" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col51formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col51]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL52" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="83.50250" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;52&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="52" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col52formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col52]]>
              </string>
            </textSegment>
          </text>
          <text name="B_COL53" minWidowLines="1">
            <textSettings justify="center" spacing="0"/>
            <geometryInfo x="84.93125" y="1.37635" width="1.42875"
             height="0.48989"/>
            <generalLayout horizontalElasticity="expand">
              <conditionalFormat>
                <formatException label="(:CF_MAXCOL &lt; &apos;53&apos;)">
                  <font face="Courier New" size="12"/>
                  <formatVisualSettings fillPattern="transparent"
                   fillForegroundColor="gray16" borderPattern="solid"/>
                <cond name="first" column="CF_MAXCOL" exception="5"
                 lowValue="53" conjunction="1"/>
                </formatException>
              </conditionalFormat>
            </generalLayout>
            <advancedLayout formatTrigger="b_col53formattrigger"/>
            <visualSettings fillPattern="transparent"
             fillBackgroundColor="gray16" linePattern="solid"/>
            <textSegment>
              <font face="Arial" size="8" bold="yes"/>
              <string>
              <![CDATA[Col53]]>
              </string>
            </textSegment>
          </text>
        </frame>
      </frame>
      <field name="F_2" source="CF_APERTURAS" minWidowLines="1"
       spacing="single" alignment="start">
        <font face="Arial" size="8"/>
        <geometryInfo x="0.24836" y="0.51749" width="8.29221" height="0.43749"
        />
        <generalLayout horizontalElasticity="expand"/>
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="anchoringObject"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray16"/>
      </field>
      <field name="F_4" source="CF_PERIODO" minWidowLines="1" spacing="single"
       alignment="start">
        <font face="Arial" size="8"/>
        <geometryInfo x="0.24805" y="0.01705" width="8.29252" height="0.37486"
        />
        <generalLayout horizontalElasticity="expand"/>
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="anchoringObject"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray16"/>
      </field>
      <field name="F_3" source="CF_ETAPAS" minWidowLines="1" spacing="single"
       alignment="start">
        <font face="Arial" size="8"/>
        <geometryInfo x="9.54205" y="0.01736" width="12.75085"
         height="0.43749"/>
        <generalLayout horizontalElasticity="expand"/>
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="anchoringObject"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray16"/>
      </field>
    </body>
    <margin>
      <image name="B_1_SEC2" templateSection="main">
        <geometryInfo x="1.00118" y="0.03380" width="18.37376"
         height="2.15398"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="black"
         linePattern="transparent" lineBackgroundColor="black"/>
        <points>
          <point x="0.00000" y="0.00000"/>
          <point x="18.37376" y="2.15398"/>
          <point x="1.00118" y="0.03380"/>
          <point x="18.37376" y="2.15398"/>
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
        <geometryInfo x="1.66998" y="47.87832" width="17.70063"
         height="1.24333"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="black"
         linePattern="transparent" lineBackgroundColor="black"/>
        <points>
          <point x="0.00000" y="0.00000"/>
          <point x="17.70063" y="1.24333"/>
          <point x="1.66998" y="47.87832"/>
          <point x="17.70063" y="1.24333"/>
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
      <field name="F_1" source="CF_PROVINCIA" minWidowLines="1"
       spacing="single" alignment="start">
        <font face="Arial" size="8" bold="yes"/>
        <geometryInfo x="4.49926" y="0.37486" width="9.81335" height="0.43749"
        />
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="anchoringObject"/>
        <visualSettings fillBackgroundColor="gray16"/>
      </field>
      <text name="B_1" minWidowLines="1">
        <textSettings spacing="single"/>
        <geometryInfo x="4.50391" y="0.71189" width="4.05123" height="0.42633"
        />
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="anchoringObject"/>
        <textSegment>
          <font face="Arial" size="8" bold="yes"/>
          <string>
          <![CDATA[ESQUEMA: &P_ESQUEMA]]>
          </string>
        </textSegment>
      </text>
      <field name="F_5" source="CF_ANIO_ACUMULADO" minWidowLines="1"
       spacing="single" alignment="start">
        <font face="Arial" size="8"/>
        <geometryInfo x="10.81143" y="3.43638" width="3.68846"
         height="0.37486"/>
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="anchoringObject"/>
        <visualSettings fillPattern="transparent" fillBackgroundColor="gray16"/>
      </field>
      <field name="F_6" source="CF_FORMATO" minWidowLines="1" spacing="single"
       alignment="start">
        <font face="Arial" size="8" bold="yes"/>
        <geometryInfo x="4.49988" y="1.06288" width="4.12502" height="0.43749"
        />
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="anchoringObject"/>
        <visualSettings fillBackgroundColor="gray16"/>
      </field>
      <field name="F_DATE1" source="CurrentDate" minWidowLines="1"
       formatMask="MON-DD-RR HH24:MI:SS" spacing="0" alignment="center">
        <font face="Arial" size="8"/>
        <geometryInfo x="16.25885" y="48.08265" width="4.23323"
         height="0.42323"/>
        <generalLayout horizontalElasticity="variable"/>
      </field>
      <text name="B_2" minWidowLines="1">
        <textSettings justify="center" spacing="0"/>
        <geometryInfo x="15.71377" y="48.46433" width="3.33685"
         height="0.37362"/>
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="anchoringObject"/>
        <visualSettings lineBackgroundColor="black"/>
        <textSegment>
          <font face="Arial" size="8"/>
          <string>
          <![CDATA[rpt_v_datos_esquema.jsp]]>
          </string>
        </textSegment>
      </text>
      <text name="B_PAGENUM1" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="1.98313" y="48.07862" width="7.40823"
         height="0.42323"/>
        <textSegment>
          <font face="Arial" size="8"/>
          <string>
          <![CDATA[Página &<PageNumber> de &<TotalPages>]]>
          </string>
        </textSegment>
      </text>
      <text name="B_3" minWidowLines="1">
        <textSettings spacing="0"/>
        <geometryInfo x="1.90469" y="48.47425" width="8.97000"
         height="0.37362"/>
        <advancedLayout printObjectOnPage="allPage"
         basePrintingOn="anchoringObject"/>
        <visualSettings lineBackgroundColor="black"/>
        <textSegment>
          <font face="Arial" size="8"/>
          <string>
          <![CDATA[Sistema de Información Fiscal/Financiera Provincial y Municipal]]>
          </string>
        </textSegment>
      </text>
    </margin>
  </section>
  </layout>
  <parameterForm width="10.16000" height="10.16000"/>
  <programUnits>
    <function name="f_col2formattrigger">
      <textSource>
      <![CDATA[function F_COL2FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 2)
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
  if (:CF_MAXCOL < 3)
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
  if (:CF_MAXCOL < 4)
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
  if (:CF_MAXCOL < 5)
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
  if (:CF_MAXCOL < 6)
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
  if (:CF_MAXCOL < 7)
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
  if (:CF_MAXCOL < 8)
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
  if (:CF_MAXCOL < 9)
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
  if (:CF_MAXCOL < 10)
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
  if (:CF_MAXCOL < 11)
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
  if (:CF_MAXCOL < 12)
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
  if (:CF_MAXCOL < 13)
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
  if (:CF_MAXCOL < 14)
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
  if (:CF_MAXCOL < 15)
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
  if (:CF_MAXCOL < 16)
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
  if (:CF_MAXCOL < 17)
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
  if (:CF_MAXCOL < 18)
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
  if (:CF_MAXCOL < 19)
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
  if (:CF_MAXCOL < 20)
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
  if (:CF_MAXCOL < 21)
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
  if (:CF_MAXCOL < 22)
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
  if (:CF_MAXCOL < 23)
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
  if (:CF_MAXCOL < 24)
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
  if (:CF_MAXCOL < 25)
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
  if (:CF_MAXCOL < 26)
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
  if (:CF_MAXCOL < 27)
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
  if (:CF_MAXCOL < 28)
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
  if (:CF_MAXCOL < 29)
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
  if (:CF_MAXCOL < 30)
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
  if (:CF_MAXCOL < 31)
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
  if (:CF_MAXCOL < 32)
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
  if (:CF_MAXCOL < 33)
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
  if (:CF_MAXCOL < 34)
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
  if (:CF_MAXCOL < 35)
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
  if (:CF_MAXCOL < 37)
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
  if (:CF_MAXCOL < 37)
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
  if (:CF_MAXCOL < 38)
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
  if (:CF_MAXCOL < 39)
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
  if (:CF_MAXCOL < 40)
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
  if (:CF_MAXCOL < 41)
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
  if (:CF_MAXCOL < 42)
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
  if (:CF_MAXCOL < 43)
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
  if (:CF_MAXCOL < 44)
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
  if (:CF_MAXCOL < 45)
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
  if (:CF_MAXCOL < 46)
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
  if (:CF_MAXCOL < 47)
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
  if (:CF_MAXCOL < 48)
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
  if (:CF_MAXCOL < 49)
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
  if (:CF_MAXCOL < 50)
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
  if (:CF_MAXCOL < 51)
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
  if (:CF_MAXCOL < 52)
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
  if (:CF_MAXCOL < 53)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="r_g_1formattrigger">
      <textSource>
      <![CDATA[function R_G_1FormatTrigger return boolean is
begin

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="cf_provinciaformula" returnType="character">
      <textSource>
      <![CDATA[function CF_PROVINCIAFormula return Char is
PROVINCIA VARCHAR2(50);
begin
 select nombre_provincia into PROVINCIA
 from direccion.provincias p,direccion.planillas_originales_1_4 po
 where p.codigo_provincia = po.codigo_provincia
 and po.codigo_Esquema = :P_ESQUEMA; 
 RETURN PROVINCIA;
end;]]>
      </textSource>
    </function>
    <function name="cf_aperturasformula" returnType="character">
      <textSource>
      <![CDATA[function CF_APERTURASFormula return Char is
vaperturasAux varchar2(200);
begin
   --Aperturas
 vaperturasAux := 'Aperturas : ';
 for reg in (select descripcion from direccion.apertura_institucional ai
             ,direccion.esquemas_aperturas ea
             where ai.codigo_apertura = ea.codigo_apertura
             and ea.codigo_Esquema = :P_ESQUEMA)
 loop
 vaperturasAux := vaperturasAux|| reg.descripcion ||',';
 end loop;
 return rtrim(vaperturasAux,',');
end;]]>
      </textSource>
    </function>
    <function name="cf_etapasformula" returnType="character">
      <textSource>
      <![CDATA[function CF_ETAPASFormula return Char is
vEtapasAux varchar2(200);
begin
 for reg in (select descripcion from direccion.etapas e,
             direccion.esquemas_etapas ee
             where e.codigo_etapa = ee.codigo_etapa
             and ee.codigo_Esquema = :P_ESQUEMA)loop
    vEtapasAux := vEtapasAux|| reg.descripcion ||',';
  end loop; 
  vEtapasAux:='Etapas: '||vEtapasAux;
  RETURN rtrim(vEtapasAux,',');
end;
]]>
      </textSource>
    </function>
    <function name="cf_maxcolformula" returnType="number">
      <textSource>
      <![CDATA[function CF_MAXCOLFormula return Number is
maxcolum number;
begin
  select distinct SUBSTR(max(columna),2) into maxcolum from direccion.datos_esquema
  where codigo_esquema=:P_ESQUEMA;
  return maxcolum;
end;]]>
      </textSource>
    </function>
    <function name="b_col10formattrigger">
      <textSource>
      <![CDATA[function B_COL10FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 10)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col11formattrigger">
      <textSource>
      <![CDATA[function B_COL11FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 11)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col12formattrigger">
      <textSource>
      <![CDATA[function B_COL12FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 12)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col13formattrigger">
      <textSource>
      <![CDATA[function B_COL13FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 13)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col14formattrigger">
      <textSource>
      <![CDATA[function B_COL14FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 14)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col15formattrigger">
      <textSource>
      <![CDATA[function B_COL15FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL <15)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col16formattrigger">
      <textSource>
      <![CDATA[function B_COL16FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 16)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col17formattrigger">
      <textSource>
      <![CDATA[function B_COL17FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 17)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col18formattrigger">
      <textSource>
      <![CDATA[function B_COL18FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 18)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col19formattrigger">
      <textSource>
      <![CDATA[function B_COL19FormatTrigger return boolean is
begin



  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 19)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col9formattrigger">
      <textSource>
      <![CDATA[function B_COL9FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 9)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col20formattrigger">
      <textSource>
      <![CDATA[function B_COL20FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 20)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col21formattrigger">
      <textSource>
      <![CDATA[function B_COL21FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 21)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col22formattrigger">
      <textSource>
      <![CDATA[function B_COL22FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 22)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col23formattrigger">
      <textSource>
      <![CDATA[function B_COL23FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 23)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col24formattrigger">
      <textSource>
      <![CDATA[function B_COL24FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 24)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col25formattrigger">
      <textSource>
      <![CDATA[function B_COL25FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 25)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col26formattrigger">
      <textSource>
      <![CDATA[function B_COL26FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 26)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col27formattrigger">
      <textSource>
      <![CDATA[function B_COL27FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 27)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col28formattrigger">
      <textSource>
      <![CDATA[function B_COL28FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 28)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col29formattrigger">
      <textSource>
      <![CDATA[function B_COL29FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 29)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col30formattrigger">
      <textSource>
      <![CDATA[function B_COL30FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 30)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col31formattrigger">
      <textSource>
      <![CDATA[function B_COL31FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 31)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col32formattrigger">
      <textSource>
      <![CDATA[function B_COL32FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 32)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col33formattrigger">
      <textSource>
      <![CDATA[function B_COL33FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 33)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col34formattrigger">
      <textSource>
      <![CDATA[function B_COL34FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 34)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col35formattrigger">
      <textSource>
      <![CDATA[function B_COL35FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 35)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col36formattrigger">
      <textSource>
      <![CDATA[function B_COL36FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 36)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col37formattrigger">
      <textSource>
      <![CDATA[function B_COL37FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 37)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col38formattrigger">
      <textSource>
      <![CDATA[function B_COL38FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL <38)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col39formattrigger">
      <textSource>
      <![CDATA[function B_COL39FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 39)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col40formattrigger">
      <textSource>
      <![CDATA[function B_COL40FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 40)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col41formattrigger">
      <textSource>
      <![CDATA[function B_COL41FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 41)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col42formattrigger">
      <textSource>
      <![CDATA[function B_COL42FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 42)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col43formattrigger">
      <textSource>
      <![CDATA[function B_COL43FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 43)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col44formattrigger">
      <textSource>
      <![CDATA[function B_COL44FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 44)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col45formattrigger">
      <textSource>
      <![CDATA[function B_COL45FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 45)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col46formattrigger">
      <textSource>
      <![CDATA[function B_COL46FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 46)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col47formattrigger">
      <textSource>
      <![CDATA[function B_COL47FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 47)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col48formattrigger">
      <textSource>
      <![CDATA[function B_COL48FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 48)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col49formattrigger">
      <textSource>
      <![CDATA[function B_COL49FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 49)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col50formattrigger">
      <textSource>
      <![CDATA[function B_COL50FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 50)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col51formattrigger">
      <textSource>
      <![CDATA[function B_COL51FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 51)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col52formattrigger">
      <textSource>
      <![CDATA[function B_COL52FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 52)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col53formattrigger">
      <textSource>
      <![CDATA[function B_COL53FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 53)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col8formattrigger">
      <textSource>
      <![CDATA[function B_COL8FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 8)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col7formattrigger">
      <textSource>
      <![CDATA[function B_COL7FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 7)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col6formattrigger">
      <textSource>
      <![CDATA[function B_COL6FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 6)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col5formattrigger">
      <textSource>
      <![CDATA[function B_COL5FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 5)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col4formattrigger">
      <textSource>
      <![CDATA[function B_COL4FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 4)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col3formattrigger">
      <textSource>
      <![CDATA[function B_COL3FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 3)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="b_col2formattrigger">
      <textSource>
      <![CDATA[function B_COL2FormatTrigger return boolean is
begin

  -- Automatically Generated from Reports Builder.
  if (:CF_MAXCOL < 2)
  then
    return (FALSE);
  end if;

  return (TRUE);
end;]]>
      </textSource>
    </function>
    <function name="cf_periodoformula" returnType="character">
      <textSource>
      <![CDATA[function CF_PERIODOFormula return Char is
NTIPO_PERIODO NUMBER;
naux number;
vtipoPeriodo varchar2(500);
vperiodos varchar2(500);

begin
  select descripcion,po.codigo_tipo_periodo into vtipoPeriodo,NTIPO_PERIODO
  from direccion.tipo_periodo p,direccion.planillas_originales_1_4 po
  where p.codigo_tipo_periodo = po.codigo_tipo_periodo
  and po.codigo_Esquema = :P_ESQUEMA;
  vperiodos := 'Periodos: ';
  
  case NTIPO_PERIODO
  ---------------------------
  --si es mensual
  ---------------------------
  when 1 then
   for reg in (select m.descripcion from direccion.meses m
               ,direccion.periodos_carga pc
               where m.id_mes = pc.periodo
               and pc.codigo_Esquema = :P_ESQUEMA)loop
                      vperiodos := vperiodos|| reg.descripcion ||',';
   end loop;                                             
  ---------------------------
  --si es trimestral
  ---------------------------          
  when 2 then -- tiene 4 trimestre               
	  			select count(*) into naux from direccion.periodos_carga
	        where codigo_esquema = :P_ESQUEMA
	        and periodo in (10,11,12); 
	        if naux = 3 then
	               vperiodos := vperiodos|| ' 4 trimestre ' ||',';
	        end if;
      		-- tiene 3 trimestre
        	select count(*) into naux from direccion.periodos_carga
          where codigo_esquema = :P_ESQUEMA
          and periodo in (7,8,9);
          if naux = 3 then
               vperiodos := vperiodos|| ' 3 trimestre ' ||',';
          end if;
          -- tiene 2 trimestre
          select count(*) into naux from direccion.periodos_carga
          where codigo_esquema = :P_ESQUEMA
          and periodo in (4,5,6);
          if naux = 3 then
       					vperiodos := vperiodos|| ' 2 trimestre ' ||',';
          end if;
          -- tiene 1 trimestre
          select count(*) into naux from direccion.periodos_carga
          where codigo_esquema = :P_ESQUEMA
          and periodo in (1,2,3);
          if naux = 3 then
               vperiodos := vperiodos|| ' 1 trimestre ' ||',';
          end if;

  ---------------------------
  --si es semestral
  ---------------------------
  when 3 then-- tiene 2 semestre
           select count(*) into naux from direccion.periodos_carga
           where codigo_esquema = :P_ESQUEMA
           and periodo in (7,8,9,10,11,12);
           if naux = 6 then
               vperiodos := vperiodos|| ' 2 Semestre ' ||',';
           end if;
           -- tiene 1 semestre
           select count(*) into naux from direccion.periodos_carga
           where codigo_esquema = :P_ESQUEMA
           and periodo in (1,2,3,4,5,6);
           if naux = 6 then
                vperiodos := vperiodos|| ' 1 Semestre ' ||',';
           end if;

/* ---------------------------
   --si es anual
   ---------------------------
   when 4 then
          select count(*) into naux from periodos_carga
          where codigo_esquema = :codigo_Esquema
          and periodo in (1,2,3,4,5,6,7,8,9,10,11,12);
          if naux = 12 then
          end if;*/
  else
  null;
  end case;
  vperiodos :=  SUBSTR(vperiodos, 0,LENGTH(vperiodos)-1 );
  
  RETURN(vperiodos);             
End;]]>
      </textSource>
    </function>
    <function name="cf_anio_acumuladoformula" returnType="character">
      <textSource>
      <![CDATA[function CF_ANIO_ACUMULADOFormula return Char is
vanioAux varchar2(100);
vacumAux varchar2(100);
vcadena varchar2(100);
begin
  select 'Año: '||anio, 'Acum: '|| decode(acumulada,'1','SI','NO')
	into vanioAux,vacumAux from  direccion.planillas_originales_1_4 where
	codigo_Esquema = :P_ESQUEMA;
	vcadena:= vanioAux || '-' ||vacumAux;
	RETURN (vcadena);
end;]]>
      </textSource>
    </function>
    <function name="cf_formatoformula" returnType="character">
      <textSource>
      <![CDATA[function CF_FORMATOFormula return Char is
vformatoAux varchar2(200);
begin
  select descripcion into vformatoAux
  from direccion.formatos_numericos fn,direccion.planillas_originales_1_4 po
  where fn.codigo_formato = po.codigo_formato
  and po.codigo_Esquema = :P_ESQUEMA;
  RETURN('EN '|| rtrim(vformatoAux,','));
end;]]>
      </textSource>
    </function>
    <function name="f_col1formattrigger">
      <textSource>
      <![CDATA[function F_COL1FormatTrigger return boolean is
begin
  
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
  <reportPrivate defaultReportType="tabular" versionFlags2="0"
   templateName="DNCFP"/>
  <reportWebSettings>
  <![CDATA[#NULL#]]>
  </reportWebSettings>
</report>
</rw:objects>
-->

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">

<HTML>

<HEAD>
 <TITLE> Your Title </TITLE>
  <rw:style id="DNCFP218">
<link rel="StyleSheet" type="text/css" href="css/DNCFP.css">
</rw:style>

  <META http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
</HEAD>

<BODY bgColor="#ffffff" link="#000000" vLink="#000000">
<TABLE width="82%" height="80%" border="0"  align="center" cellpadding="0" cellspacing="0" background="imagenes/encabezado.jpg" style="background-repeat:no-repeat; background-position: top">
  <TR>
    <TD width="0%" height="80%" valign="top">    </TD>
    <TD width="100%">
      <DIV align="center">
      <!-- Data Area Generated by Reports Developer -->
<rw:dataArea id="MG1GRPFR51">
<table class="OraTable">
<caption>  </caption>
 <!-- Header -->
 <thead>
  <tr>
   <th <rw:id id="HBFILA51" asArray="no"/> class="OraColumnHeader"> Fila </th>
   <th <rw:id id="HBESQUEMA51" asArray="no"/> class="OraColumnHeader"> Esquema </th>
   <th <rw:id id="HBCOL151" asArray="no"/> class="OraColumnHeader"> Col1 </th>
   <th <rw:id id="HBCOL251" asArray="no"/> class="OraColumnHeader"> Col2 </th>
   <th <rw:id id="HBCOL351" asArray="no"/> class="OraColumnHeader"> Col3 </th>
   <th <rw:id id="HBCOL451" asArray="no"/> class="OraColumnHeader"> Col4 </th>
   <th <rw:id id="HBCOL551" asArray="no"/> class="OraColumnHeader"> Col5 </th>
   <th <rw:id id="HBCOL651" asArray="no"/> class="OraColumnHeader"> Col6 </th>
   <th <rw:id id="HBCOL751" asArray="no"/> class="OraColumnHeader"> Col7 </th>
   <th <rw:id id="HBCOL851" asArray="no"/> class="OraColumnHeader"> Col8 </th>
   <th <rw:id id="HBCOL951" asArray="no"/> class="OraColumnHeader"> Col9 </th>
   <th <rw:id id="HBCOL1051" asArray="no"/> class="OraColumnHeader"> Col10 </th>
   <th <rw:id id="HBCOL1151" asArray="no"/> class="OraColumnHeader"> Col11 </th>
   <th <rw:id id="HBCOL1251" asArray="no"/> class="OraColumnHeader"> Col12 </th>
   <th <rw:id id="HBCOL1351" asArray="no"/> class="OraColumnHeader"> Col13 </th>
   <th <rw:id id="HBCOL1451" asArray="no"/> class="OraColumnHeader"> Col14 </th>
   <th <rw:id id="HBCOL1551" asArray="no"/> class="OraColumnHeader"> Col15 </th>
   <th <rw:id id="HBCOL1651" asArray="no"/> class="OraColumnHeader"> Col16 </th>
   <th <rw:id id="HBCOL1751" asArray="no"/> class="OraColumnHeader"> Col17 </th>
   <th <rw:id id="HBCOL1851" asArray="no"/> class="OraColumnHeader"> Col18 </th>
   <th <rw:id id="HBCOL1951" asArray="no"/> class="OraColumnHeader"> Col19 </th>
   <th <rw:id id="HBCOL2051" asArray="no"/> class="OraColumnHeader"> Col20 </th>
   <th <rw:id id="HBCOL2151" asArray="no"/> class="OraColumnHeader"> Col21 </th>
   <th <rw:id id="HBCOL2251" asArray="no"/> class="OraColumnHeader"> Col22 </th>
   <th <rw:id id="HBCOL2351" asArray="no"/> class="OraColumnHeader"> Col23 </th>
   <th <rw:id id="HBCOL2451" asArray="no"/> class="OraColumnHeader"> Col24 </th>
   <th <rw:id id="HBCOL2551" asArray="no"/> class="OraColumnHeader"> Col25 </th>
   <th <rw:id id="HBCOL2651" asArray="no"/> class="OraColumnHeader"> Col26 </th>
   <th <rw:id id="HBCOL2751" asArray="no"/> class="OraColumnHeader"> Col27 </th>
   <th <rw:id id="HBCOL2851" asArray="no"/> class="OraColumnHeader"> Col28 </th>
   <th <rw:id id="HBCOL2951" asArray="no"/> class="OraColumnHeader"> Col29 </th>
   <th <rw:id id="HBCOL3051" asArray="no"/> class="OraColumnHeader"> Col30 </th>
   <th <rw:id id="HBCOL3151" asArray="no"/> class="OraColumnHeader"> Col31 </th>
   <th <rw:id id="HBCOL3251" asArray="no"/> class="OraColumnHeader"> Col32 </th>
   <th <rw:id id="HBCOL3351" asArray="no"/> class="OraColumnHeader"> Col33 </th>
   <th <rw:id id="HBCOL3451" asArray="no"/> class="OraColumnHeader"> Col34 </th>
   <th <rw:id id="HBCOL3551" asArray="no"/> class="OraColumnHeader"> Col35 </th>
   <th <rw:id id="HBCOL3651" asArray="no"/> class="OraColumnHeader"> Col36 </th>
   <th <rw:id id="HBCOL3751" asArray="no"/> class="OraColumnHeader"> Col37 </th>
   <th <rw:id id="HBCOL3851" asArray="no"/> class="OraColumnHeader"> Col38 </th>
   <th <rw:id id="HBCOL3951" asArray="no"/> class="OraColumnHeader"> Col39 </th>
   <th <rw:id id="HBCOL4051" asArray="no"/> class="OraColumnHeader"> Col40 </th>
   <th <rw:id id="HBCOL4151" asArray="no"/> class="OraColumnHeader"> Col41 </th>
   <th <rw:id id="HBCOL4251" asArray="no"/> class="OraColumnHeader"> Col42 </th>
   <th <rw:id id="HBCOL4351" asArray="no"/> class="OraColumnHeader"> Col43 </th>
   <th <rw:id id="HBCOL4451" asArray="no"/> class="OraColumnHeader"> Col44 </th>
   <th <rw:id id="HBCOL4551" asArray="no"/> class="OraColumnHeader"> Col45 </th>
   <th <rw:id id="HBCOL4651" asArray="no"/> class="OraColumnHeader"> Col46 </th>
   <th <rw:id id="HBCOL4751" asArray="no"/> class="OraColumnHeader"> Col47 </th>
   <th <rw:id id="HBCOL4851" asArray="no"/> class="OraColumnHeader"> Col48 </th>
   <th <rw:id id="HBCOL4951" asArray="no"/> class="OraColumnHeader"> Col49 </th>
   <th <rw:id id="HBCOL5051" asArray="no"/> class="OraColumnHeader"> Col50 </th>
   <th <rw:id id="HBCOL5151" asArray="no"/> class="OraColumnHeader"> Col51 </th>
   <th <rw:id id="HBCOL5251" asArray="no"/> class="OraColumnHeader"> Col52 </th>
   <th <rw:id id="HBCOL5351" asArray="no"/> class="OraColumnHeader"> Col53 </th>
  </tr>
 </thead>
 <!-- Body -->
 <tbody>
  <rw:foreach id="RG1511" src="G_1">
   <tr>
    <td <rw:headers id="HFFILA51" src="HBFILA51"/> class="OraCellText"><rw:field id="FFILA51" src="FILA" nullValue="&nbsp;"> F_FILA </rw:field></td>
    <td <rw:headers id="HFESQUEMA51" src="HBESQUEMA51"/> class="OraCellNumber"><rw:field id="FESQUEMA51" src="ESQUEMA" nullValue="&nbsp;"> F_ESQUEMA </rw:field></td>
    <td <rw:headers id="HFCOL151" src="HBCOL151"/> class="OraCellText"><rw:field id="FCOL151" src="COL1" nullValue="&nbsp;"> F_COL1 </rw:field></td>
    <td <rw:headers id="HFCOL251" src="HBCOL251"/> class="OraCellText"><rw:field id="FCOL251" src="COL2" nullValue="&nbsp;"> F_COL2 </rw:field></td>
    <td <rw:headers id="HFCOL351" src="HBCOL351"/> class="OraCellText"><rw:field id="FCOL351" src="COL3" nullValue="&nbsp;"> F_COL3 </rw:field></td>
    <td <rw:headers id="HFCOL451" src="HBCOL451"/> class="OraCellText"><rw:field id="FCOL451" src="COL4" nullValue="&nbsp;"> F_COL4 </rw:field></td>
    <td <rw:headers id="HFCOL551" src="HBCOL551"/> class="OraCellText"><rw:field id="FCOL551" src="COL5" nullValue="&nbsp;"> F_COL5 </rw:field></td>
    <td <rw:headers id="HFCOL651" src="HBCOL651"/> class="OraCellText"><rw:field id="FCOL651" src="COL6" nullValue="&nbsp;"> F_COL6 </rw:field></td>
    <td <rw:headers id="HFCOL751" src="HBCOL751"/> class="OraCellText"><rw:field id="FCOL751" src="COL7" nullValue="&nbsp;"> F_COL7 </rw:field></td>
    <td <rw:headers id="HFCOL851" src="HBCOL851"/> class="OraCellText"><rw:field id="FCOL851" src="COL8" nullValue="&nbsp;"> F_COL8 </rw:field></td>
    <td <rw:headers id="HFCOL951" src="HBCOL951"/> class="OraCellText"><rw:field id="FCOL951" src="COL9" nullValue="&nbsp;"> F_COL9 </rw:field></td>
    <td <rw:headers id="HFCOL1051" src="HBCOL1051"/> class="OraCellText"><rw:field id="FCOL1051" src="COL10" nullValue="&nbsp;"> F_COL10 </rw:field></td>
    <td <rw:headers id="HFCOL1151" src="HBCOL1151"/> class="OraCellText"><rw:field id="FCOL1151" src="COL11" nullValue="&nbsp;"> F_COL11 </rw:field></td>
    <td <rw:headers id="HFCOL1251" src="HBCOL1251"/> class="OraCellText"><rw:field id="FCOL1251" src="COL12" nullValue="&nbsp;"> F_COL12 </rw:field></td>
    <td <rw:headers id="HFCOL1351" src="HBCOL1351"/> class="OraCellText"><rw:field id="FCOL1351" src="COL13" nullValue="&nbsp;"> F_COL13 </rw:field></td>
    <td <rw:headers id="HFCOL1451" src="HBCOL1451"/> class="OraCellText"><rw:field id="FCOL1451" src="COL14" nullValue="&nbsp;"> F_COL14 </rw:field></td>
    <td <rw:headers id="HFCOL1551" src="HBCOL1551"/> class="OraCellText"><rw:field id="FCOL1551" src="COL15" nullValue="&nbsp;"> F_COL15 </rw:field></td>
    <td <rw:headers id="HFCOL1651" src="HBCOL1651"/> class="OraCellText"><rw:field id="FCOL1651" src="COL16" nullValue="&nbsp;"> F_COL16 </rw:field></td>
    <td <rw:headers id="HFCOL1751" src="HBCOL1751"/> class="OraCellText"><rw:field id="FCOL1751" src="COL17" nullValue="&nbsp;"> F_COL17 </rw:field></td>
    <td <rw:headers id="HFCOL1851" src="HBCOL1851"/> class="OraCellText"><rw:field id="FCOL1851" src="COL18" nullValue="&nbsp;"> F_COL18 </rw:field></td>
    <td <rw:headers id="HFCOL1951" src="HBCOL1951"/> class="OraCellText"><rw:field id="FCOL1951" src="COL19" nullValue="&nbsp;"> F_COL19 </rw:field></td>
    <td <rw:headers id="HFCOL2051" src="HBCOL2051"/> class="OraCellText"><rw:field id="FCOL2051" src="COL20" nullValue="&nbsp;"> F_COL20 </rw:field></td>
    <td <rw:headers id="HFCOL2151" src="HBCOL2151"/> class="OraCellText"><rw:field id="FCOL2151" src="COL21" nullValue="&nbsp;"> F_COL21 </rw:field></td>
    <td <rw:headers id="HFCOL2251" src="HBCOL2251"/> class="OraCellText"><rw:field id="FCOL2251" src="COL22" nullValue="&nbsp;"> F_COL22 </rw:field></td>
    <td <rw:headers id="HFCOL2351" src="HBCOL2351"/> class="OraCellText"><rw:field id="FCOL2351" src="COL23" nullValue="&nbsp;"> F_COL23 </rw:field></td>
    <td <rw:headers id="HFCOL2451" src="HBCOL2451"/> class="OraCellText"><rw:field id="FCOL2451" src="COL24" nullValue="&nbsp;"> F_COL24 </rw:field></td>
    <td <rw:headers id="HFCOL2551" src="HBCOL2551"/> class="OraCellText"><rw:field id="FCOL2551" src="COL25" nullValue="&nbsp;"> F_COL25 </rw:field></td>
    <td <rw:headers id="HFCOL2651" src="HBCOL2651"/> class="OraCellText"><rw:field id="FCOL2651" src="COL26" nullValue="&nbsp;"> F_COL26 </rw:field></td>
    <td <rw:headers id="HFCOL2751" src="HBCOL2751"/> class="OraCellText"><rw:field id="FCOL2751" src="COL27" nullValue="&nbsp;"> F_COL27 </rw:field></td>
    <td <rw:headers id="HFCOL2851" src="HBCOL2851"/> class="OraCellText"><rw:field id="FCOL2851" src="COL28" nullValue="&nbsp;"> F_COL28 </rw:field></td>
    <td <rw:headers id="HFCOL2951" src="HBCOL2951"/> class="OraCellText"><rw:field id="FCOL2951" src="COL29" nullValue="&nbsp;"> F_COL29 </rw:field></td>
    <td <rw:headers id="HFCOL3051" src="HBCOL3051"/> class="OraCellText"><rw:field id="FCOL3051" src="COL30" nullValue="&nbsp;"> F_COL30 </rw:field></td>
    <td <rw:headers id="HFCOL3151" src="HBCOL3151"/> class="OraCellText"><rw:field id="FCOL3151" src="COL31" nullValue="&nbsp;"> F_COL31 </rw:field></td>
    <td <rw:headers id="HFCOL3251" src="HBCOL3251"/> class="OraCellText"><rw:field id="FCOL3251" src="COL32" nullValue="&nbsp;"> F_COL32 </rw:field></td>
    <td <rw:headers id="HFCOL3351" src="HBCOL3351"/> class="OraCellText"><rw:field id="FCOL3351" src="COL33" nullValue="&nbsp;"> F_COL33 </rw:field></td>
    <td <rw:headers id="HFCOL3451" src="HBCOL3451"/> class="OraCellText"><rw:field id="FCOL3451" src="COL34" nullValue="&nbsp;"> F_COL34 </rw:field></td>
    <td <rw:headers id="HFCOL3551" src="HBCOL3551"/> class="OraCellText"><rw:field id="FCOL3551" src="COL35" nullValue="&nbsp;"> F_COL35 </rw:field></td>
    <td <rw:headers id="HFCOL3651" src="HBCOL3651"/> class="OraCellText"><rw:field id="FCOL3651" src="COL36" nullValue="&nbsp;"> F_COL36 </rw:field></td>
    <td <rw:headers id="HFCOL3751" src="HBCOL3751"/> class="OraCellText"><rw:field id="FCOL3751" src="COL37" nullValue="&nbsp;"> F_COL37 </rw:field></td>
    <td <rw:headers id="HFCOL3851" src="HBCOL3851"/> class="OraCellText"><rw:field id="FCOL3851" src="COL38" nullValue="&nbsp;"> F_COL38 </rw:field></td>
    <td <rw:headers id="HFCOL3951" src="HBCOL3951"/> class="OraCellText"><rw:field id="FCOL3951" src="COL39" nullValue="&nbsp;"> F_COL39 </rw:field></td>
    <td <rw:headers id="HFCOL4051" src="HBCOL4051"/> class="OraCellText"><rw:field id="FCOL4051" src="COL40" nullValue="&nbsp;"> F_COL40 </rw:field></td>
    <td <rw:headers id="HFCOL4151" src="HBCOL4151"/> class="OraCellText"><rw:field id="FCOL4151" src="COL41" nullValue="&nbsp;"> F_COL41 </rw:field></td>
    <td <rw:headers id="HFCOL4251" src="HBCOL4251"/> class="OraCellText"><rw:field id="FCOL4251" src="COL42" nullValue="&nbsp;"> F_COL42 </rw:field></td>
    <td <rw:headers id="HFCOL4351" src="HBCOL4351"/> class="OraCellText"><rw:field id="FCOL4351" src="COL43" nullValue="&nbsp;"> F_COL43 </rw:field></td>
    <td <rw:headers id="HFCOL4451" src="HBCOL4451"/> class="OraCellText"><rw:field id="FCOL4451" src="COL44" nullValue="&nbsp;"> F_COL44 </rw:field></td>
    <td <rw:headers id="HFCOL4551" src="HBCOL4551"/> class="OraCellText"><rw:field id="FCOL4551" src="COL45" nullValue="&nbsp;"> F_COL45 </rw:field></td>
    <td <rw:headers id="HFCOL4651" src="HBCOL4651"/> class="OraCellText"><rw:field id="FCOL4651" src="COL46" nullValue="&nbsp;"> F_COL46 </rw:field></td>
    <td <rw:headers id="HFCOL4751" src="HBCOL4751"/> class="OraCellText"><rw:field id="FCOL4751" src="COL47" nullValue="&nbsp;"> F_COL47 </rw:field></td>
    <td <rw:headers id="HFCOL4851" src="HBCOL4851"/> class="OraCellText"><rw:field id="FCOL4851" src="COL48" nullValue="&nbsp;"> F_COL48 </rw:field></td>
    <td <rw:headers id="HFCOL4951" src="HBCOL4951"/> class="OraCellText"><rw:field id="FCOL4951" src="COL49" nullValue="&nbsp;"> F_COL49 </rw:field></td>
    <td <rw:headers id="HFCOL5051" src="HBCOL5051"/> class="OraCellText"><rw:field id="FCOL5051" src="COL50" nullValue="&nbsp;"> F_COL50 </rw:field></td>
    <td <rw:headers id="HFCOL5151" src="HBCOL5151"/> class="OraCellText"><rw:field id="FCOL5151" src="COL51" nullValue="&nbsp;"> F_COL51 </rw:field></td>
    <td <rw:headers id="HFCOL5251" src="HBCOL5251"/> class="OraCellText"><rw:field id="FCOL5251" src="COL52" nullValue="&nbsp;"> F_COL52 </rw:field></td>
    <td <rw:headers id="HFCOL5351" src="HBCOL5351"/> class="OraCellText"><rw:field id="FCOL5351" src="COL53" nullValue="&nbsp;"> F_COL53 </rw:field></td>
   </tr>
  </rw:foreach>
 </tbody>
</table>
</rw:dataArea> <!-- id="MG1GRPFR51" -->
<!-- End of Data Area Generated by Reports Developer -->

      </DIV>
    </TD>
  </TR>
</TABLE>

<P>
  <BR>
</P>
<P>&nbsp;</P>
<P>&nbsp;</P>
<P>&nbsp;</P>
<P>&nbsp;</P>
<P>&nbsp;</P>
<P>&nbsp;</P>
<P>&nbsp;</P>
<P>&nbsp;</P>
<P>&nbsp;</P>
<P>&nbsp;</P>
<table width="562" height="36" border="0" align="center" background="imagenes/base.jpg" style="background-repeat:no-repeat;">
  <tr>
    <th height="32" scope="row"> <script>
		today = new Date();
	    document.write("<div class='letraPiePagina'>Impreso el ",today.getDate()," de ",mes," de ",today.getYear(),       "</div>");
	    document.write("<div class='letraPiePagina'> Usuario: </div>      ");
	  </script>&nbsp;</th>
  </tr>
</table>
<P>&nbsp;</P>
</BODY>

</HTML>

<!--
</rw:report>
-->
