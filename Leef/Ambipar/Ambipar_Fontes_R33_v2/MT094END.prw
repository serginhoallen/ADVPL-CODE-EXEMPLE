#include "protheus.ch"
#include "topconn.ch"

#define _STAprov 	"APROVADO"
#define _STEstor 	"APROVAÇÃO ESTORNADA"
#define _STRejeita 	"REJEITADO"
#define _STBloq 	"BLOQUEADO"

#define _STReprov 	"REPROVADO"
#define _STElim 	"ELIMINADO" 

/*
* Funcao			: MT094END 
* Autor				: WANDERSON TORREZAN
* Data				: 24/12/2018
* Descrição 		: O ponto de entrada MT094END trás as seguintes informações: Número do Documento, 
*					  Tipo do Documento, Operação que está sendo executada (Aprovação, Transferência e/ou 
*					  Superior) e filial do documento com controle de alçadas, para serem usadas conforme 
*					  necessidade do usuário. O mesmo não possui retorno e tem por finalidade somente mostrar 
*					  as informações.
* Eventos			: Este Ponto de Entrada é executado antes da conclusão do tipo de operação que está em 
*					  andamento (Liberar o Documento, Transferência do Documento, Transferência para Superior)
* Programa Fonte	: MATA094.PRW
* Função			: A094Commit
* Parâmetro			: PARAMIXB[1]	Caracter	Número do Documento	- (todos os parâmetros são obrigatórios) 
* 					  PARAMIXB[2]	Caracter	Tipo do documento (PC, NF, SA, IP, AE)
* 					  PARAMIXB[3]	Numérico	Operação a ser executada 
*					  (1-Aprovar, 2-Estornar, 3-Aprovar pelo Superior, 4-Transferir para Superior, 
*					   5-Rejeitar, 6-Bloquear)
* 					  PARAMIXB[4]	Caracter	Filial do documento	
* Retorno			: NÃ£o possui retorno.
* Observação		: Para a versão 11 já existe o ponto de entrada MT097END. 
*					  Entre os dois Pontos de Entrada existe uma diferença da variável nOpc, 
					  que terá opções diferentes conforme documentação do parâmetro PARAMIXB[3].
					  

					  CR_STATUS usando a MATA094

					  01 - Aguardando níveis anteriores
					  02 - Pendente
					  03 - Aprovado
					  04 - Bloqueado
					  05 - Aprovado/rejeitado pelo nível anterior
					  06 - Rejeitado					  
*/   
User Function MT094END() 
	
		Local cDocto    	:= PARAMIXB[1] 	//numero
		Local cTipoDoc  	:= PARAMIXB[2] 	// Tipo do documento (PC, NF, SA, IP, AE)
		Local nOpcao    	:= PARAMIXB[3] 	// (1-Aprovar, 2-Estornar, 3-Aprovar pelo Superior, 4-Transferir para Superior, 
				 				   			//  5-Rejeitar, 6-Bloquear)
				  					   		// NO MT097END ERA 1=aprova , 2=cancela, 3=bloqueia/rejeita
		Local cFilDoc   	:= PARAMIXB[4] 	//filial
//		Local aMailGer		:= {}
//		Local cPara			:= ""
//		Local nReg			:= 0
		Local a1Area 		:= GetArea()
//		Local cNomFor		:= ""
//		Local cResAprv		:= ""
//		Local lElimRes		:= .F.
//		Local cFrom			:=	""
//		Local cFromName		:=	""
//		Local cPedNum       := SC7->C7_NUM 
		
		If AllTrim(cTipoDoc) == 'PC' 

		/*	PswOrder(1)
			nReg   := PSWSeek(SC7->C7_USER)
			aMailGer := PswRet(1)
			If Len(aMailGer) > 0
				cPara 		:= Alltrim(aMailGer[1][14])
				cFrom 		:= fGetInfoU(RetCodUsr(),14)
				cFromName 	:= fGetInfoU(RetCodUsr(),04)
			Endif   */ 
			if nOpcao == 1 .or. nOpcao == 3
				Reclock("SCR",.F.)
					SCR->CR_ZHRAPR := SUBSTR(TIME(), 1, 2) + SUBSTR(TIME(), 4, 2) + SUBSTR(TIME(), 7, 2)
				MsUnLock("SCR")				
			endif
			
			If nOpcao == 2 .Or. nOpcao == 5 .Or. nOpcao == 6  // trata Estorno, Rejeição ou Bloqueio
				//cNomFor := AllTrim(SC7->C7_FORNECE) + "/" + AllTrim(SC7->C7_LOJA) + " - " + Posicione("SA2",1,xFilial("SA2")+SC7->C7_FORNECE + SC7->C7_LOJA,"A2_NOME")
				
				// Se Bloquear o Pedido, dar a opção ao aprovador de não permitir que o pedido volte a aprovação, eliminando o residuo
				If (nOpcao == 5 .or. nOpcao == 6) .and. cTipoDoc == "PC"
					If MsgYesNo("Você deseja também eliminar resíduo deste Pedido de Compra?")
						lElimRes := .T.
						pergunte("MTA235",.F.)
						MA235PC( 	100 ,; //nPerc
						 			1,; //cTipo
						 			StoD('20000101'),; //dEmisDe
						 			StoD('20501231'),; //dEmisAte
						 			cDocto,; //cCodigoDe
						 			cDocto,; //cCodigoAte
						 			"",; //cProdDe
						 			REPLICATE("Z",TamSX3('C7_PRODUTO')[1]),; //cProdAte
						 			SC7->C7_FORNECE,; //cFornDe
						 			SC7->C7_FORNECE,; //cFornAte
						 			StoD('20000101'),; //dDatprfde
						 			StoD('20501231'),; //dDatPrfAte						 			
						 			"",; //cItemDe
						 			REPLICATE("Z",TamSX3('C7_ITEM')[1]),; //cItemAte
						 			.F.) //lConsEIC
					EndIf
				EndIf
			endif

				
		/*	If nOpcao == 1 
				cResAprv := _STAprov
			ElseIf nOpcao == 2 
				cResAprv := _STEstor
			ElseIf nOpcao == 5
				cResAprv := _STRejeita
			ELSEIF nOpcao == 6  
				cResAprv := _STBloq
			endif	
					
			If  lElimRes
				cResAprv := _STElim
			EndIf	
			
			If !Empty(cPara)	
				U_AmbEmail(cFrom,cPara,"",'',fGeraHtml(cFilDoc,cDocto,cResAprv,cNomFor),"Pedido de compra Nro. " + cPedNum + " " + cResAprv,Nil)
			EndIf	*/
		EndIf
		RestArea(a1Area)	
Return() 

***************************************************************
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
		cHtmRet += '            <td align="left"><font size="1" face="Arial">'+AllTrim(aStatus[Val((cAlias)->CR_STATUS),02])+'</font></td>'
		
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
	SC7->(dbSetOrder(1))
	SC7->(dbSeek(cFilDoc+AllTrim(cDocto)))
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
	***************************************************************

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

	***************************************************************