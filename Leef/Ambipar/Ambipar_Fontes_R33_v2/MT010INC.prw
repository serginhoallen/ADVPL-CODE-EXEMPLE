#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT010INC
Ponto de Entrada para gravar informações adicionais durante a inclusão / copia de um produto
@author Fabio S. Assarice	
@since 15/05/2017
@version P11.8
@return N/A
@description - Possibilitar a cópia do produto, bloqueando o produto e alteração de alguns campos solicitados pela Controladoria  
/*/

user function MT010INC()

	Local	cEmailPara	:=	SuperGetMV("ZZ_WFCADPG",,'wanderson.torrezan@ambipar.com')
	Local	cHtmlEmail	:=	""
	Local	cFrom 		:=  fGetInfoU(RetCodUsr(),14)
	Local	lDuasEtapas	:=	SuperGetMV("ZZ_DECADPR",,.T.) 
							// Parametro criado para atendimento chamado 20190920398455
							// T = Cadastro em duas etapas    F = Cadastro em etapa unica
	
	//PT*C (Produto Transportado Classificado), PT*N (Produto Transportado Não Classificado) e PT*D (Produto Transportado Diversos)
	//PT*D (Produto Transportado Perigoso)
	If lDuasEtapas
		If Left(SB1->B1_GRUPO,2) == "PT" .and. Right(SB1->B1_GRUPO,1) $ "C|D|N|P|"
			Reclock("SB1",.F.)
				B1_MSBLQL := "2"	
			MSUnlock()
		Else
			Reclock("SB1",.F.)
				B1_ZZGRUCT := " "
				B1_CONTA := " "
				B1_MSBLQL := "1"	
			MSUnlock()
		EndIf
	Endif
	
	//Tratamento para WF de alerta para cadastramento de novos produtos GETEL, enviando e-mail para ajuste de CC/ItemCta/CLVL
	//Solicitante		: Maria Flavia Marcelino
	//Chamado	 		: 20190227337260
	//Implmentado por	: Wanderson Torrezan
	//Data				: 23/07/2019
	
	
	cHtmlEmail := '<html>'
	cHtmlEmail += '<head>'
	cHtmlEmail += '<meta http-equiv="Content-Language" content="en-us">'
	cHtmlEmail += '<meta http-equiv="Content-Type"'
	cHtmlEmail += 'content="text/html; charset=iso-8859-1">'
	cHtmlEmail += '<meta name="ProgId" content="FrontPage.Editor.Document">'
	cHtmlEmail += '<meta name="GENERATOR" content="Microsoft FrontPage 12.0">'
	cHtmlEmail += '<title>Status Aprovação de Pedido</title>'
	cHtmlEmail	+=	'<style type="text/css">' 																																		 
	cHtmlEmail +=  '.auto-style1 {'
	cHtmlEmail +=  '	font-family: Arial;'
	cHtmlEmail +=  '	font-size: xx-small;'
	cHtmlEmail +=  '}'
	cHtmlEmail	+=	'.TarjaTopoCor {' 																															 
	cHtmlEmail	+=	'	text-decoration: none;height: 6px; background-color: #6699CC' 																 
	cHtmlEmail	+=	'}' 																																				 
	cHtmlEmail	+=	'.texto-layer {' 																																 
	cHtmlEmail	+=	'	font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 9px; color: #000000; text-decoration: none' 	 
	cHtmlEmail	+=	'}' 																																				 
	cHtmlEmail	+=	'.titulo {' 																																	 
	cHtmlEmail	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 16px; color: #FFFFFF; text-decoration: none; font-weight: bold;' 						 
	cHtmlEmail	+=	'}' 																																				 
	cHtmlEmail	+=	'.texto {' 																																		 
	cHtmlEmail	+=	'	font-family: Arial, Helvetica, sans-serif; font-size: 12px; color: #333333; text-decoration: none; font-weight: normal;' 					 
	cHtmlEmail	+=	'}' 																																				 
	cHtmlEmail	+=	'</style>' 	
	cHtmlEmail += '</head>'
	cHtmlEmail += '<!--<body '
	cHtmlEmail += 'bgcolor="#FFFFFF" bgproperties="fixed"> -->'
	cHtmlEmail += '<font color="#000000" size="3" face="Arial">Atenção, foi cadastrado novo produto para a GETEL.</font><br><br>'
	cHtmlEmail += '<font color="#000000" size="3" face="Arial">Produto: ' + AllTrim(SB1->B1_COD) + ' - ' + AllTrim(SB1->B1_DESC) + '</font><br><br>'
	cHtmlEmail += '<font color="#000000" size="3" face="Arial">Verifique Centro de Custo, Item Contábil e Classe de Valor.</font><br>'
	cHtmlEmail += '<font color="#000000" size="3" face="Arial">Para isso, utilize a rotina "Produto X Cliente" (MATA370).</font><br>'
	cHtmlEmail	+=	'</body>' 																																		 
	cHtmlEmail	+=	'</html>'
	
	
	If AllTrim(SB1->B1_Filial) == '14'
		U_AmbEmail(cFrom,cEmailPara,"",'',cHtmlEmail,"*** Novo Produto Cadatrado para GETEL - Protheus ***  [MT010INC]",Nil)
//		U_fEnvMail(cEmailPara,"","*** Novo Produto Cadatrado para GETEL - Protheus ***","Atenção, foi cadastrado novo produto para a GETEL com código " + AllTrim(SB1->B1_COD) + Chr(10)+ Chr(13) + "Favor verificar cadastro de Centro de Custo, Item Contábil e Class. Valor na Rotina Produto X Cliente (MATA370). [MT010INC]",NIL)
	EndIf

return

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

