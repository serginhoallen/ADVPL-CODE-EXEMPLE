#include "tbiconn.ch"
#include 'protheus.ch'
#include 'parmtype.ch'

user function GPEMZ001()
	Local	cQuery		:=	""
	Local	lRet		:=	.T.
	Local	cHoje  		:=	"" 

	Prepare Environment Empresa "00" Filial "02048"
	SetModulo("SIGAGPE","GPE")
	
	cHoje := DtoS(Date())

	cQuery := "UPDATE " + RetSqlName("SRA") + " SET RA_SITFOLH = '' WHERE RA_SITFOLH <> 'D' AND D_E_L_E_T_ = ' '  "
	If TCSqlExec( cQuery ) <> 0
		lRet := .F.
	EndIf

	cQuery := "UPDATE " + RetSqlName("SRA") + " SET RA_SITFOLH = 'D' WHERE RA_SITFOLH <> 'D' AND RA_DEMISSA <> '' AND D_E_L_E_T_ = ' '  "
	If TCSqlExec( cQuery ) <> 0
		lRet := .F.
	EndIf

	cQuery := " UPDATE " + RetSqlName("SRA")
	cQuery += " SET RA_SITFOLH = SITUACAO "
	cQuery += " FROM ( "
	cQuery += " SELECT "
	cQuery += " 	RA_FILIAL AS FILIAL, "
	cQuery += " 	RA_MAT AS MATRICULA, "
	cQuery += " 	RA_NOME AS NOME, "
	cQuery += " 	RA_SITFOLH AS SITATUAL, "
	cQuery += " 	CASE WHEN R8_TIPO = 'F' THEN 'F' "
	cQuery += " 	WHEN R8_TIPO = 'D' THEN 'D' "
	cQuery += " 	WHEN R8_TIPO NOT IN ('F','D') THEN 'A' "
	cQuery += " 	ELSE ' ' END AS SITUACAO, "
	cQuery += " 	SRA.R_E_C_N_O_ AS SRAREC "
	cQuery += " FROM "
	cQuery +=   RetSqlName("SRA") + " SRA"
	cQuery += " 	LEFT JOIN " + RetSqlName("SR8") + " SR8 ON SR8.D_E_L_E_T_= ' ' AND R8_FILIAL=RA_FILIAL AND R8_MAT=RA_MAT "
	cQuery += " WHERE "
	cQuery += " 	(R8_DATAINI <= '" + cHoje + "' AND R8_DATAFIM >= '" + cHoje + "' ) OR (R8_DATAFIM <= '" + cHoje + "' AND R8_DATAFIM = ' ') "
	cQuery += " 	AND SRA.D_E_L_E_T_ = ' ' AND RA_SITFOLH <> 'D' "
	cQuery += " ) AS TMP "
	cQuery += " WHERE R_E_C_N_O_ = SRAREC "
	If TCSqlExec( cQuery ) <> 0
		lRet := .F.
	EndIf
	
	If lRet
		fRelMail()
	EndIf
	
	Reset Environment
return

static function fRelMail()
	Local	cAliasQ		:=	""
	Local	cCorpo		:=	""
	Local	oHtml		:= 	AmbHtml():New()
	Local	cEmail		:=	"suporte.ambipar@grupoambipar.com.br"//"fabio.assarice@grupoambipar.com.br"//
	Local	cCopia		:=	""
	Local	cAssunto	:=	"Bloqueios de usuários temporário"
	Local	cFrom		:=	""
	Local	cCss		:=	"" 

	cCSS += " table.paleBlueRows {"
	cCSS += "   border: 1px solid #FFFFFF;"
	cCSS += "   background-color: #EEEEEE;"
	cCSS += "   width: 100%;"	
	cCSS += " }"
	cCSS += " table.paleBlueRows td, table.paleBlueRows th {"
	cCSS += "   border: 1px solid #FFFFFF;"
	cCSS += "   padding: 3px 2px;"
	cCSS += " }"
	cCSS += " table.paleBlueRows tr:nth-child(even) {"
	cCSS += "   background: #D0E4F5;"
	cCSS += " }"
	cCSS += " table.paleBlueRows thead {"
	cCSS += "   background: #0B6FA4;"
	cCSS += "   background: -moz-linear-gradient(top, #4893bb 0%, #237dad 66%, #0B6FA4 100%);"
	cCSS += "   background: -webkit-linear-gradient(top, #4893bb 0%, #237dad 66%, #0B6FA4 100%);"
	cCSS += "   background: linear-gradient(to bottom, #4893bb 0%, #237dad 66%, #0B6FA4 100%);"
	cCSS += "   border-bottom: 5px solid #FFFFFF;"
	cCSS += " }"
	cCSS += " table.paleBlueRows thead th {"
	cCSS += "   font-size: 17px;"
	cCSS += "   font-weight: normal;"
	cCSS += "   color: #FFFFFF;"
	cCSS += "   text-align: center;"
	cCSS += "   border-left: 2px solid #FFFFFF;"
	cCSS += " }"
	cCSS += " table.paleBlueRows thead th:first-child {"
	cCSS += "   border-left: none;"
	cCSS += " }"
	cCSS += " table.paleBlueRows tfoot td {"
	cCSS += "   font-size: 14px;"
	cCSS += " }"

	oHtml:cCss := cCSS
		
	cAliasQ := GetNextAlias()
	
	BeginSQL Alias cAliasQ
		SELECT RA_FILIAL AS FILIAL , RA_MAT AS MAT, RA_NOME AS NOME, RA_SITFOLH AS SITFOLH, max(R8_DATAFIM) AS DATA_FIM 
		FROM %TABLE:SRA% SRA 
		LEFT JOIN %TABLE:SR8% SR8 ON SR8.%NOTDEL% AND R8_FILIAL=RA_FILIAL AND R8_MAT=RA_MAT
		WHERE RA_SITFOLH NOT IN (' ','D') AND SRA.%NOTDEL% 
		GROUP BY RA_FILIAL, RA_MAT, RA_NOME, RA_SITFOLH
		ORDER BY RA_NOME
	EndSQL
	
	cCorpo += "</br>"
	cCorpo += "<p></p>"
	cCorpo += "<p></p>"
	cCorpo += "<table class='paleBlueRows'>"
	cCorpo += "<thead>"
	cCorpo += "<tr>"
	cCorpo += "<th>Filial</th>"
	cCorpo += "<th>Matrícula</th>"
	cCorpo += "<th>Nome</th>"
	cCorpo += "<th>Sit. Folha</th>"
	cCorpo += "<th>Data Fim</th>"
	cCorpo += "</tr>"
	cCorpo += "</thead>"
	cCorpo += "<tbody>"
		
	while ( (cAliasQ)->(!Eof()) )
		cCorpo += "<tr>"
		cCorpo += "<td>" + (cAliasQ)->FILIAL + "</td>"
		cCorpo += "<td>" + (cAliasQ)->MAT + "</td>"
		cCorpo += "<td>" + (cAliasQ)->NOME + "</td>"
		cCorpo += "<td>" + (cAliasQ)->SITFOLH + "</td>"
		cCorpo += "<td>" + DtoC(StoD((cAliasQ)->DATA_FIM)) + "</td>"
		cCorpo += "</tr>"
		(cAliasQ)->(dbSkip())
	EndDo

	cCorpo += "</tbody>"
	cCorpo += "</table>"	
	(cAliasQ)->(dbCloseArea())

	oHtml:SetHeader()
	oHtml:SetFooter()
	oHtml:cBody := cCorpo
	
	U_AmbEmail(cFrom,cEmail,cCopia,/*cCCO*/,oHtml:GetHTML(),cAssunto,NIL)
return