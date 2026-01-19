#include 'protheus.ch'
#include 'parmtype.ch'

#define _STAprov 	"APROVADO"
#define _STEstor 	"APROVAÇÃO ESTORNADA"
#define _STRejeita 	"REJEITADO"
#define _STBloq 	"BLOQUEADO"

#define _STReprov 	"REPROVADO"
#define _STElim 	"ELIMINADO" 

/*/{Protheus.doc} COMAZ004
Envia e-mails de pedidos de compra no formato de aprovação

@author 		Wanderson Torrezan
@since 			17/04/2019
@description 	Envia pedidos de compra aprovados/rejeitados paro usuário comprador

@obs			Atualização 2020.04.09. Eurai Rapelli - #53369 - E-mail de liberacao de pedido de compra
@obs			Atualização 2021.07.20. Eurai Rapelli - #71221 - wTMH Ambipar APROVACAO PEDIDO DE COMPRAS (No 20210707645357)
/*/
user function COMAZ004(lIsBlind)
Local 	cAliasP 		:= 	GetNextAlias()
Local 	cCRLF 			:= 	CRLF
Local 	aMailGer		:= {}
Local 	cPara			:= ""
Local 	nReg			:= 0
Local 	nCount 			:= 	0
Local 	cFrom			:=	""
Local 	cFromName		:=	""
Local 	cNomFor			:=	""
Local   aAreaSCR		:= SCR->(GetArea())
Local   aAreaSC7		:= SC7->(GetArea())
Local	aArea			:= GetArea()

Default lIsBlind		:=	.F.

// BeginSQL Alias cAliasP
// 	SELECT DISTINCT 
// 		CR_FILIAL,
// 		CR_NUM,
// 		CR_USER,
// 		CR_NIVEL,
// 		CR_STATUS,
// 		CR_USERLIB,
// 		CR_OBS, 
// 		C7_USER,
// 		C7_FORNECE,
// 		C7_LOJA,
// 		A2_NOME,
// 		SCR.R_E_C_N_O_ AS CR_RECNO
		
// 	FROM  
// 		%TABLE:SCR% SCR
// 		INNER JOIN %TABLE:SC7% SC7 ON SC7.%NOTDEL% AND SC7.C7_NUM = SCR.CR_NUM AND SC7.C7_FILIAL = SCR.CR_FILIAL 
// 		INNER JOIN %TABLE:SA2% SA2 ON SA2.%NOTDEL% AND SA2.A2_COD = SC7.C7_FORNECE AND SA2.A2_LOJA = SC7.C7_LOJA AND SA2.A2_FILIAL = SUBSTRING(SC7.C7_FILIAL,1,2)
// 	WHERE
// 		SCR.%NOTDEL% AND
// 		SCR.CR_TIPO = 'PC' AND 
// 		SCR.CR_ZENVMIL = ' ' AND
// 		(SCR.CR_STATUS = '03' OR SCR.CR_STATUS = '04' OR SCR.CR_STATUS = '06')
// 	ORDER BY
// 		CR_FILIAL,
// 		CR_NUM
// EndSQL



If Select(cAliasP) > 0
	(cAliasP)->( dbCloseArea() )
Endif


cQuery := cCRLF + "	SELECT  "
cQuery += cCRLF + "		DISTINCT "
cQuery += cCRLF + "		CR_FILIAL,CR_NUM,CR_USER,CR_NIVEL,CR_STATUS,CR_USERLIB,CR_OBS, C7_USER,C7_FORNECE,C7_LOJA,A2_NOME,SCR.R_E_C_N_O_ AS CR_RECNO "
cQuery += cCRLF + "	FROM "
cQuery += cCRLF + RetSqlName('SCR') + " SCR "
cQuery += cCRLF + "	INNER JOIN "
cQuery += cCRLF + RetSqlName('SC7') + " SC7 "
cQuery += cCRLF + "	ON "
cQuery += cCRLF + "		SC7.C7_FILIAL = SCR.CR_FILIAL "
cQuery += cCRLF + "		AND SC7.C7_NUM = SCR.CR_NUM "
cQuery += cCRLF + "		AND SC7.D_E_L_E_T_ = ' ' "
cQuery += cCRLF + "	INNER JOIN "
cQuery += cCRLF + RetSqlName('SA2') + " SA2 "
cQuery += cCRLF + "	ON "
cQuery += cCRLF + "		SA2.A2_FILIAL = SUBSTRING(SC7.C7_FILIAL,1,2) "
cQuery += cCRLF + "		AND SA2.A2_COD = SC7.C7_FORNECE "
cQuery += cCRLF + "		AND SA2.A2_LOJA = SC7.C7_LOJA "
cQuery += cCRLF + "		AND SA2.D_E_L_E_T_ = ' ' "
cQuery += cCRLF + "	WHERE "
cQuery += cCRLF + "		SCR.CR_TIPO = 'PC' "
cQuery += cCRLF + "		AND SCR.CR_ZENVMIL = ' ' "
cQuery += cCRLF + "		AND (SCR.CR_STATUS = '03' OR SCR.CR_STATUS = '04' OR SCR.CR_STATUS = '06') "
cQuery += cCRLF + "		AND SCR.D_E_L_E_T_ = ' ' "
cQuery += cCRLF + "	ORDER BY CR_FILIAL,CR_NUM "


DbUseArea(.T.,'TOPCONN',TcGenQry(,,ChangeQuery(cQuery)),cAliasP,.T.,.T.)

oAMGENC01 := AMGENC01():New(); oAMGENC01:ConoutLog( 'COMAZ004', cQuery )

Count To nCount
(cAliasP)->(DbGoTop())

If !lIsBlind
	ProcRegua(nCount)
EndIf

Do While (cAliasP)->( !EOF() )

	If !lIsBlind
		IncProc('Acumulando Dados...')
	EndIf  
	
	cPara 		:= UsrRetMail((cAliasP)->C7_USER)
	cFrom 		:= UsrRetMail(RetCodUsr()) 
	cFromName 	:= UsrFullName((cAliasP)->C7_USER)

	// PswOrder(1)
	// nReg   	:= PSWSeek((cAliasP)->C7_USER)
	// aMailGer := PswRet(1)
	// If Len(aMailGer) > 0
	// 	cPara 		:= Alltrim(aMailGer[1][14])
	// 	cFrom 		:= fGetInfoU(RetCodUsr(),14)
	// 	cFromName 	:= fGetInfoU(RetCodUsr(),04)
	// Else
	// 	(cAliasP)->(dbSkip())
	// 	Loop
	// Endif 
	cNomFor := AllTrim((cAliasP)->C7_FORNECE) + "/" + AllTrim((cAliasP)->C7_LOJA) + " - " + AllTrim((cAliasP)->A2_NOME)
	

	
	If (cAliasP)->CR_STATUS == '03'  
		cResAprv := _STAprov
	ElseIf (cAliasP)->CR_STATUS == '04'
		cResAprv := _STBloq
	ElseIf (cAliasP)->CR_STATUS == '06'  
		cResAprv := _STRejeita
	Endif
	

	If !Empty(cPara)
		// cPara += ';eurai.rapelli@logithink.it;viviane.tola@logithink.it'
		// conout('[COMAZ004]['+(cAliasP)->CR_FILIAL + AllTrim((cAliasP)->CR_NUM)+']Enviando: ' + cPara)
		If U_AmbEmail(cFrom,cPara,"",'',fGeraHtml((cAliasP)->CR_FILIAL,(cAliasP)->CR_NUM,cResAprv,cNomFor),"Pedido de compra Nro. " + (cAliasP)->CR_NUM + " " + cResAprv,Nil)
			// conout('[COMAZ004]['+(cAliasP)->CR_FILIAL + AllTrim((cAliasP)->CR_NUM)+']Enviado: ' + cPara)
			SCR->(dbgoto((cAliasP)->CR_RECNO))
			Reclock("SCR",.F.)
				SCR->CR_ZENVMIL := 'S'
			MsUnLock("SCR")
		Else
			// conout('[COMAZ004]['+(cAliasP)->CR_FILIAL + AllTrim((cAliasP)->CR_NUM)+']Enviado Erro: ' + cPara)
		Endif
	EndIf

	(cAliasP)->(dbSkip())
EndDo

(cAliasP)->(dbCloseArea())
RestArea(aAreaSCR)
RestArea(aAreaSC7)
RestArea(aArea)
Return( Nil )

//+-------------------------------------------
//|Função: fGetInfoU 
//+-------------------------------------------
STATIC FUNCTION fGetInfoU(cCodUser,nOP)   
Local aInfo 	:= {}
Local cRet		:= ""

PswOrder(1)
If PswSeek( cCodUser, .T. )  
	aInfo := PswRet(1)
EndIf

If Len(aInfo) > 0
	cRet := aInfo[01,nOP]
EndIf

Return(cRet)


//+-------------------------------------------
//|Função: fGeraHtml 
//+------------------------------------------- 
Static Function fGeraHtml(cFilDoc,cDocto,cResAprv,cNomFor)
	Local cHtmRet	:= 	""
	Local cAlias 	:=  GetNextAlias()                        
	Local aStatus 	:= 	{}
	Local cUsuario  :=  ""
	//Local aUsuario 	:=  {}
	Local cCor		:=	""
	                  
	aAdd(aStatus , {01,"Bloqueado (aguardando outros niveis)"})
	aAdd(aStatus , {02,"Aguardando Liberacao do usuario"})
	aAdd(aStatus , {03,"Documento Liberado pelo usuario"})
	aAdd(aStatus , {04,"Documento Bloqueado pelo usuario"})
	aAdd(aStatus , {05,"Documento Tratado por outro usuario"})
	aAdd(aStatus , {06,"Documento Rejeitado pelo usuário"})
	aAdd(aStatus , {07,"Documento Rejeitado ou Bloqueado por outro usuário"})
	
	cHtmRet :='<html>'
	cHtmRet += '<head>'
	cHtmRet += '<meta http-equiv="Content-Language" content="en-us">'
	cHtmRet += '<meta http-equiv="Content-Type"'
	cHtmRet += 'content="text/html; charset=iso-8859-1">'
	cHtmRet += '<meta name="ProgId" content="FrontPage.Editor.Document">'
	cHtmRet += '<meta name="GENERATOR" content="Microsoft FrontPage 12.0">'
	cHtmRet += '<title>Status Aprovação de Pedido</title>'
	cHtmRet	+=	'<style type="text/css">' 																																		 
	cHtmRet +=  '.auto-style1 {'
	cHtmRet +=  '	font-family: Arial;'
	cHtmRet +=  '	font-size: xx-small;'
	cHtmRet +=  '}'
	cHtmRet	+=	'.TarjaTopoCor {' 																															 
	cHtmRet	+=	'	text-decoration: none;height: 6px; background-color: #6699CC' 																 
	cHtmRet	+=	'}' 																																				 
	cHtmRet	+=	'.texto-layer {' 																																 
	cHtmRet	+=	'	font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 9px; color: #000000; text-decoration: none' 	 
	cHtmRet	+=	'}' 																																				 
	cHtmRet	+=	'.titulo {' 																																	 
	cHtmRet	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 16px; color: #FFFFFF; text-decoration: none; font-weight: bold;' 						 
	cHtmRet	+=	'}' 																																				 
	cHtmRet	+=	'.texto {' 																																		 
	cHtmRet	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 12px; color: #333333; text-decoration: none; font-weight: normal;' 					 
	cHtmRet	+=	'}' 																																				 
	cHtmRet	+=	'</style>' 	
	cHtmRet += '</head>'
	cHtmRet += '<!--<body '
	cHtmRet += 'bgcolor="#FFFFFF" bgproperties="fixed"> -->'
	cHtmRet += '<script>'
	cHtmRet += 'function trim(str) {'
	cHtmRet += '	return str.replace(/^\s+|\s+$/g,"");'
	cHtmRet += '}'
	cHtmRet += '</script>'

	cHtmRet	+=	'<table border="0" cellpadding="0" cellspacing="0" width="100%">' 															 
	cHtmRet	+=	'  <tbody>' 																																	 
	cHtmRet	+=	'    <tr>' 																																		 
	cHtmRet	+=	'      <td>'																																	 
	cHtmRet	+=	'      <img style="width: 130px; height: 84px;" src="http://www.grupoambipar.com.br/wp-content/uploads/2015/08/logo.jpg" border="0"></td>'					 
	cHtmRet	+=	'      </td>'																																	 
	cHtmRet	+=	'    </tr>' 																																	 
	cHtmRet	+=	'  </tbody>' 																																	 
	cHtmRet	+=	'</table>' 																																		 
	cHtmRet	+=	'<table width="100%" border="0" cellpadding="0" cellspacing="0" height="10">' 											 
	cHtmRet	+=	'  <tr>' 																																		 
	cHtmRet	+=	'    <td height="1" class="TarjaTopoCor" colspan="3">' 																			 
	cHtmRet	+=	'  </tr>' 																																		 
	cHtmRet	+=	'</table>' 		
	                   
	cHtmRet += '<form action="mailto:%WFMailTo%" method="POST" name="FrontPage_Form1">'
	cHtmRet += '    <input type="hidden" name="C1_USER" value="%C1_USER%"><p'
	cHtmRet += '    align="center"><font color="#FFFFFF" size="3" face="Arial"><strong><span style="text-transform: uppercase"></strong></font>'
	cHtmRet += '	<strong>'

	If cResAprv == _STAprov
		cCor := "#02860B" //verde
	ElseIf (cResAprv == _STReprov) .or. (cResAprv == _STEstor) .or. (cResAprv == _STRejeita) .or. (cResAprv == _STBloq)
		cCor :=	"#FF0000" //vermelho		
	ElseIf cResAprv == _STElim
		cCor := "#777777" //cinza
	EndIf
	cHtmRet += '<font color="' + cCor + '" size="3" face="Arial">Pedido de Compras ' + cResAprv + '</font>'

	SC7->(dbSetOrder(1))
	SC7->(dbSeek(cFilDoc+AllTrim(cDocto)))
		
	cHtmRet += '	</strong></span></p>'
	cHtmRet += '    <p align="right">&nbsp;</p>'
	cHtmRet += '    <table border="3" width="100%" bordercolor="#DFEFFF"'
	cHtmRet += '    bordercolordark="#DFEFFF" bordercolorlight="#DFEFFF">'
	cHtmRet += '        <tr>'
	cHtmRet += '            <td bgcolor="#DFEFFF" height="1" style="width: 251px"><p'
	cHtmRet += '            align="Left"><font size="3" face="Arial"><b>Pedido </b>: '+AllTrim(cDocto)+'</font> </p>'
	cHtmRet += '            </td>'
	cHtmRet += '            <td bgcolor="#DFEFFF" height="1" style="width: 251px"><p'
	cHtmRet += '            align="Left"><font size="3" face="Arial"><b>Fornecedor </b>: '+AllTrim(cNomFor)+'</font> </p>'
	cHtmRet += '            </td>'
	cHtmRet += '            <td width="126" bgcolor="#DFEFFF" style="height: 12px"><p'
	cHtmRet += '            align="Left"><font size="3" face="Arial"><b>Emissão'
	cHtmRet += '            </b>: '+Dtoc(SC7->C7_EMISSAO)+'</font> </p>'
	cHtmRet += '            </td>'
	cHtmRet += '        </tr>'
	cHtmRet += '    </table>'
	
	cHtmRet	+= '</br>'     
	cHtmRet += '	<table border="3" width="100%" bgcolor="#FFFFFF" bordercolor="#DFEFFF" bordercolordark="#DFEFFF" bordercolorlight="#DFEFFF">'
	cHtmRet += '        <tr>'
	cHtmRet += '            <td align="center" bgcolor="#DFEFFF" height="23"><font size="1" face="Arial">Aprovador</font></td>'
	cHtmRet += '            <td align="center" bgcolor="#DFEFFF" height="23"><font size="1" face="Arial">Nível</font></td>'
	cHtmRet += '            <td align="center" bgcolor="#DFEFFF" height="23"><font size="1" face="Arial">Status</font></td>'
	cHtmRet += '            <td align="center" bgcolor="#DFEFFF" height="23"><font size="1" face="Arial">Usuário Liberação</font></td>'
	cHtmRet += '            <td align="center" bgcolor="#DFEFFF" height="23"><font size="1" face="Arial">Data Liberação</font></td>' 
	cHtmRet += '            <td align="center" bgcolor="#DFEFFF" height="23"><font size="1" face="Arial">Observação</font></td>'
	cHtmRet += '        </tr>'
	
    BeginSQL Alias cAlias
    	SELECT 
			CR_USER,
			CR_NIVEL,
			CR_STATUS,
			CR_USERLIB,
			CR_DATALIB,
			IsNull(Cast(Cast(CR_OBS As VarBinary(500))as VarChar(500)),'') AS CR_OBS
		FROM 
			%TABLE:SCR% SCR
		WHERE
			%NOTDEL% AND
	  		CR_FILIAL = %Exp:cFilDoc% AND
	  		CR_NUM = %Exp:AllTrim(cDocto)%
    EndSQL
    
    (cAlias)->(DbGoTop())
	While (cAlias)->(!Eof())
		cUsuario := ""    
	
		PswOrder(1)
		nReg   := PSWSeek((cAlias)->CR_USER)
		aUuario := PswRet(1)
		If Len(aUuario) > 0
			cUsuario := Alltrim(aUuario[1][4])
		Else
			cUsuario := AllTrim(UsrRetName((cAlias)->CR_USER))
		EndIf 
		
		cHtmRet += '        <tr>'
		cHtmRet += '            <td align="left"><font size="1" face="Arial">'+AllTrim(cUsuario)+'</font></td>'
		cHtmRet += '            <td align="left"><font size="1" face="Arial">'+AllTrim((cAlias)->CR_NIVEL)+'</font></td>'
		If Val((cAlias)->CR_STATUS) <= Len( aStatus )
			cHtmRet += '            <td align="left"><font size="1" face="Arial">'+AllTrim(aStatus[Val((cAlias)->CR_STATUS),02])+'</font></td>'
		Else
			cHtmRet += '            <td align="left"><font size="1" face="Arial">'+(cAlias)->CR_STATUS+' - Status Desconhecido</font></td>'
		Endif
		
		cUsuario := "" 
		
		PswOrder(1)
		nReg   := PSWSeek((cAlias)->CR_USERLIB)
		aUuario := PswRet(1)
		If Len(aUuario) > 0
			cUsuario := Alltrim(aUuario[1][4])
		Else
			cUsuario := AllTrim(UsrRetName((cAlias)->CR_USERLIB))
		EndIf 
		
		cHtmRet += '            <td align="left"><font size="1" face="Arial">'+AllTrim(cUsuario)+'</font></td>'
		cHtmRet += '            <td align="left"><font size="1" face="Arial">'+AllTrim(DtoC(StoD((cAlias)->CR_DATALIB)))+'</font></td>'
		cHtmRet += '            <td align="left"><font size="1" face="Arial">'+AllTrim((cAlias)->CR_OBS)+'</font></td>'
		cHtmRet += '        </tr>'
		
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())      
	
	cHtmRet	+=	'</table>'
	
	cHtmRet	+=	'</br>'
	cHtmRet += '	<table border="3" width="100%" bgcolor="#FFFFFF"'
	cHtmRet += '    bordercolor="#DFEFFF" bordercolordark="#DFEFFF"'
	cHtmRet += '    bordercolorlight="#DFEFFF">'
	cHtmRet += '        <tr>'
	cHtmRet += '            <td align="center" bgcolor="#DFEFFF"'
	cHtmRet += '            height="23" style="width: 22px"><font size="1" face="Arial">Item </font></td>'
	cHtmRet += '            <td align="center" width="66" bgcolor="#DFEFFF"'
	cHtmRet += '            height="23"><font size="1" face="Arial">Código</font></td>'
	cHtmRet += '            <td align="center" bgcolor="#DFEFFF"'
	cHtmRet += '            height="23" style="width: 205px"><font size="1" face="Arial">Descrição'
	cHtmRet += '            da Mercadoria</font></td>'
	cHtmRet += '            <td align="center" width="55" bgcolor="#DFEFFF"'
	cHtmRet += '            height="23"><font size="1" face="Arial">Qtde </font></td>'
	cHtmRet += '            <td align="center" width="42" bgcolor="#DFEFFF"'
	cHtmRet += '            height="23"><font size="1" face="Arial">UN </font></td>'
	cHtmRet += '            <td align="center" width="90" bgcolor="#DFEFFF"'
	cHtmRet += '            height="23"><font size="1" face="Arial">Valor Unitário'
	cHtmRet += '            </font></td>'
	cHtmRet += '            <td align="center" width="90" bgcolor="#DFEFFF"'
	cHtmRet += '            height="23"><font size="1" face="Arial">Valor Total </font></td>'
	cHtmRet += '            <td align="center" width="90" bgcolor="#DFEFFF"'
	cHtmRet += '            height="23"><font size="1" face="Arial">Frete </font></td>'
	cHtmRet += '            <td align="center" width="90" bgcolor="#DFEFFF"'
	cHtmRet += '            height="23"><font size="1" face="Arial">Moeda </font></td>'
	cHtmRet += '            <td align="center" width="40" bgcolor="#DFEFFF"'
	cHtmRet += '            height="23"><font size="1" class="auto-style1">Data Necessid.</font></td>'
	cHtmRet += '            <td align="center" width="90" bgcolor="#DFEFFF"'
	cHtmRet += '            height="23"><font size="1" face="Arial">Centro Custo </font></td>            '
	cHtmRet += '            <td align="center" width="90" bgcolor="#DFEFFF"'
	cHtmRet += '            height="23"><font size="1" face="Arial">Classe Valor </font></td>            '
	cHtmRet += '            <td align="center" width="90" bgcolor="#DFEFFF"'
	cHtmRet += '            height="23"><font size="1" face="Arial">Descrição </font></td>'
	cHtmRet += '        </tr>'
	
	//Corpo da pagina
	//SC7->(dbSetOrder(1))
	//SC7->(dbSeek(cFilDoc+AllTrim(cDocto)))
	While !SC7->(Eof()) .AND. SC7->(C7_FILIAL+C7_NUM) == cFilDoc+AllTrim(cDocto)
		cHtmRet += '        <tr>'
		cHtmRet += '            <td align="center" height="21" style="width: 22px"><font'
		cHtmRet += '            size="1" face="Arial">'+SC7->C7_ITEM+'</font></td>'
		cHtmRet += '            <td width="66" height="21"><font size="1"'
		cHtmRet += '            face="Arial">'+SC7->C7_PRODUTO+'</font></td>'
		cHtmRet += '            <td align="left" height="21" style="width: 205px"><font'
		cHtmRet += '            size="1" face="Arial">'+AllTrim(SC7->C7_DESCRI)+'</font></td>'
		cHtmRet += '            <td align="center" width="55" height="21"><font'
		cHtmRet += '            size="1" face="Arial">'+TRANSFORM( SC7->C7_QUANT,PesqPict("SC7","C7_QUANT") )+'</font></td>'
		cHtmRet += '            <td align="center" width="42" height="21"><font'
		cHtmRet += '            size="1" face="Arial">'+SC7->C7_UM+'</font></td>'
		cHtmRet += '            <td align="center" width="90" height="21"><font'
		cHtmRet += '            size="1" face="Arial">'+TRANSFORM( SC7->C7_PRECO,PesqPict("SC7","C7_PRECO") )+'</font></td>'
		cHtmRet += '            <td align="center" width="90" height="21"><font'
		cHtmRet += '            size="1" face="Arial">'+TRANSFORM( SC7->C7_TOTAL,PesqPict("SC7","C7_TOTAL") )+'</font></td>'
		cHtmRet += '            <td align="center" width="90" height="21"><font'
		cHtmRet += '            size="1" face="Arial">'+TRANSFORM( SC7->C7_VALFRE,PesqPict("SC7","C7_VALFRE") )+'</font></td>'
		cHtmRet += '            <td align="center" width="90" height="21"><font'
		cHtmRet += '            size="1" face="Arial">'+AllTrim(Str(SC7->C7_MOEDA))+'</font></td>'
		cHtmRet += '            <td align="center" width="40" height="21"><font'
		cHtmRet += '            size="1" face="Arial">'+Dtoc(SC7->C7_DATPRF)+'</font></td> '
		cHtmRet += '			<td align="center" width="90" height="21"><font'
		cHtmRet += '            size="1" face="Arial">'+SC7->C7_CC+'</font></td>'
		cHtmRet += '			<td align="center" width="90" height="21"><font'
		cHtmRet += '            size="1" face="Arial">'+SC7->C7_CLVL+'</font></td>'
		cHtmRet += '            <td align="left" width="90" height="21"><font'
		cHtmRet += '            size="1" face="Arial">'+Posicione("CTH",1,xFilial("CTH")+SC7->C7_CLVL,"CTH_DESC01")+'</font></td>'
		cHtmRet += '        </tr>'
		
		SC7->(dbSkip())
	EndDo
	
	cHtmRet	+=	'</table>'
	
	cHtmRet	+=	'</br>'
	cHtmRet	+=	'<table width="100%" border="1" align="center" cellpadding="0" cellspacing="0" bordercolor="#E5E5E5" bgcolor="#F7F7F7" >' 	 
	cHtmRet	+=	'  <tr>' 																																		 
	cHtmRet	+=	'    <td width="100%" bordercolor="#FFFFFF"><div align="right" class="texto-layer">WorkFlow @ Grupo Ambipar</div></td>' 	 
	cHtmRet	+=	'  </tr>' 																																		 
	cHtmRet	+=	'</table>' 																																		 
	cHtmRet	+=	'</body>' 																																		 
	cHtmRet	+=	'</html>'
			
Return(cHtmRet)

	