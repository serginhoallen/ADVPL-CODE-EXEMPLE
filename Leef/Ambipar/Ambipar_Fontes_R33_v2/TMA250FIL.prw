#include "protheus.ch"
#include "topconn.ch"

/*
* Funcao			: TMA250FIL 
* Autor				: DANIEL TORNISIELO
* Data				: 18/08/2016
* Observacoes		: PE que valida se será gerado o Contrato Carreteiro oo não.
*/   
User Function TMA250FIL() 
	Local cFilOri   := PARAMIXB[1]
	Local cViagem   := PARAMIXB[2]
	Local nOpcx     := PARAMIXB[3]
	Local lRetorno  := .F.
	Local cEmailS 	 := AllTrim(GetMv('ZZ_MAILLCF')) //juliano.bariceli@grupoambipar.com.br;cristhianne@grupoambipar.com.br
	Local cMsg		 := ""
	Local cSen		 := ""

	Private VlFreRec := 0                                   

	//VERIFICA SE TEM DOCUMENTO CARREGADO NA VIAGEM
	lRetorno := !Empty(AllTrim(U_AMBNumFt(cFilOri,cViagem,'DT6_DOC')))

	If !lRetorno
		lRetorno := SuperGetMV('ZZ_LIBECCB',.f.,.F.) // VERIFICA SE PERMITE VIAGEM SEM DOCUMENTO PARA CONTRATO CARRETEIRO
	EndIf    

	If !lRetorno .And. AllTrim(Posicione("DTQ",2,xFilial("DTQ")+DTR->DTR_FILORI+DTR->DTR_VIAGEM,"DTQ_ZZTPVI")) $ "V"
		lRetorno := .T.
	EndIf

	If !lRetorno
		If __cUserID $ SuperGetMv("ZZ_USERLCC",.f.,'000000') //CONFIG. PARA O JULIANO PODER EMITIR CONTRATO CARRETEIRO SEM DOCUMENTO
			lRetorno := .T.
		Else
			Alert('Viagem sem documento do cliente vinculado. Favor emitir o Documento de Cobrança.')
		EndIf
	EndIf

	If lRetorno                                                                                                                          	          
		VlFreRec := fGetValF(DTR->DTR_FILORI,DTR->DTR_VIAGEM)

		If DTR->DTR_VALFRE > 0 .And. VlFreRec > 0 .And. ((DTR->DTR_VALFRE * 100) / VlFreRec) > SuperGetMv("ZZ_PERADIA",.f.,70)  
			//Cria Senha para liberação
			cSen := SubStr(AllTrim(str(Randomize(10,399) * val(DTR->DTR_VIAGEM))),1,8)                          

			RecLock('DTR',.F.)
			DTR->DTR_ZZUSRF := RetCodUsr()
			DTR->DTR_ZZSENH := cSen
			DTR->DTR_ZZLIBE := 'B' 
			MsUnLock()

			//Envia o Email
			U_fEnvMail(cEmailS,"","Bloqueio de Valor de Frete de Carreteiro",U_fHtmlLCF(),NIL)
		Else
			RecLock('DTR',.F.)
			DTR->DTR_ZZUSRF := RetCodUsr()
			DTR->DTR_ZZLIBE := 'L' 
			MsUnLock()
		EndIf

		DTR->(dbSetOrder(1))
		If DTR->(dbSeek(xFilial('DTR')+cFilOri+cViagem)) 
			If DTR->DTR_ZZLIBE == 'B'
				If fSenha()             
					RecLock('DTR',.F.)
					DTR->DTR_ZZLIBE := 'L'
					MsUnLock()
				Else
					lRetorno := .F.
				EndIf
			EndIf
		EndIf
	EndIf	 	
	Return(lRetorno)

	***************************************************************
//+-------------------------------------------
//|Função: fChamado 
//+-------------------------------------------
STATIC FUNCTION fSenha()
	Local oSay1     := NIL
	Local oTGet1    := NIL
	Local oDlgCha   := NIL
	Local oTButton1 := NIL
	Local oFont		 := NIL
	Local cValor 	 := Space(8)
	Local nOp		 := 0
	Local lRet		 := .F.
	Local cEmailS 	:= AllTrim(GetMv('ZZ_MAILLCF'))  	  

	Define Dialog oDlgCha Title "Senha" From 000,000 To 080,360 Pixel
	oSay1			:= 	TSay():Create(oDlgCha,{ || "Senha Liberação :" },08,05,,oFont,,,,.t.,Nil,)
	oTGet1 		:= 	TGet():New(05,60,bSetGet(cValor),oDlgCha,115,009,"@!",,0,,,.f.,,.t.,,.f.,,.f.,.f.,,.f.,.f.,,,,,,)
	oTButton1	:= 	TButton():New(25,135,"Ok",oDlgCha,{ || nOp := 1 , iif(Empty(cValor),nOp:=0,oDlgCha:End()) },40,10,,,.f.,.t.,.f.,,.f.,,,.f.)
	Activate Dialog oDlgCha Centered

	If nOp == 1
		If AllTrim(cValor) == AllTrim(DTR->DTR_ZZSENH)
			lRet := .T.
		Else
			If MsgYesNo("Senha incorreta! Deseja enviar um novo e-mail com a senha para " + cEmailS + "?")
				U_fEnvMail(cEmailS,"","Bloqueio de Valor de Frete de Carreteiro",U_fHtmlLCF(),NIL)
			EndIf	 	  
		EndIf
	EndIf         
	RETURN(lRet)   

	***************************************************************
//+-------------------------------------------
//|Função: fHtmlLCF - Monta HTML para envio por e-mail
//+-------------------------------------------
User function fHtmlLCF()
	Local cHtmRet	:= ""
	Local cUsuario := ""
	Local aUsuario := {}
	Local nRet		:= 0

	cHtmRet :='<html>'
	cHtmRet += '<head>'
	cHtmRet += '<meta http-equiv="Content-Language" content="en-us">'
	cHtmRet += '<meta http-equiv="Content-Type"'
	cHtmRet += 'content="text/html; charset=iso-8859-1">'
	cHtmRet += '<meta name="ProgId" content="FrontPage.Editor.Document">'
	cHtmRet += '<meta name="GENERATOR" content="Microsoft FrontPage 12.0">'
	cHtmRet += '<title>Getel</title>'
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

	cHtmRet	+=	'</br>'
	cHtmRet	+=	'<table width="100%" align="center" cellpadding="0" cellspacing="0" >' 
	cHtmRet	+=	'  <tr>' 																																		 
	cHtmRet	+=	'    <td align="left">&nbsp;</td>' 	 
	cHtmRet	+=	'  </tr>' 
	cHtmRet	+=	'  <tr>' 																																		 
	cHtmRet	+=	'    <td align="left"><strong>Filial:</strong> ' + DTR->DTR_FILORI + '</td>' 	 
	cHtmRet	+=	'  </tr>' 
	cHtmRet	+=	'  <tr>' 																																		 
	cHtmRet	+=	'    <td align="left"><strong>Viagem:</strong> ' + DTR->DTR_VIAGEM + '</td>' 	 
	cHtmRet	+=	'  </tr>'

	PswOrder(1)
	nReg   := PSWSeek(DTR->DTR_ZZUSRF)
	aUuario := PswRet(1)
	If Len(aUuario) > 0
		cUsuario := Alltrim(aUuario[1][4])
	Else
		cUsuario := AllTrim(UsrRetName(DTR->DTR_ZZUSRF))
	EndIf

	cHtmRet	+=	'  <tr>' 																																		 
	cHtmRet	+=	'    <td align="left"><strong>Usuário de Inclusão:</strong> ' + cUsuario + '</td>' 	 
	cHtmRet	+=	'  </tr>' 
	cHtmRet	+=	'  <tr>' 																																		 
	cHtmRet	+=	'    <td align="left">&nbsp;</td>' 	 
	cHtmRet	+=	'  </tr>' 	 				 				
	cHtmRet	+=	'  <tr>' 																																		 
	cHtmRet	+=	'    <td align="left"><strong>Valor do Frete Recebido:</strong> R$ ' + TRANSFORM(fGetValF(DTR->DTR_FILORI,DTR->DTR_VIAGEM), "@E 999,999,999.99") + '</td>' 	 
	cHtmRet	+=	'  </tr>'
	cHtmRet	+=	'  <tr>' 																																		 
	cHtmRet	+=	'    <td align="left">&nbsp;</td>' 	 
	cHtmRet	+=	'  </tr>' 			
	cHtmRet	+=	'  <tr>' 																																		 
	cHtmRet	+=	'    <td align="left"><strong>Valor do Frete Negociado:</strong> R$ ' + TRANSFORM(DTR->DTR_VALFRE, "@E 999,999,999.99") + '</td>' 	 
	cHtmRet	+=	'  </tr>'
	cHtmRet	+=	'  <tr>' 																																		 
	cHtmRet	+=	'    <td align="left">&nbsp;</td>' 	 
	cHtmRet	+=	'  </tr>' 			
	cHtmRet	+=	'  <tr>' 																																		 
	cHtmRet	+=	'    <td align="left">&nbsp;</td>' 	 
	cHtmRet	+=	'  </tr>'

	If !Empty(DTR->DTR_ZZSENH)
		cHtmRet	+=	'  <tr>' 																																		 
		cHtmRet	+=	'    <td align="left"><strong>Senha para liberação:</strong> ' + DTR->DTR_ZZSENH + '</td>' 	 
		cHtmRet	+=	'  </tr>' 		 																																           
	EndIf

	cHtmRet	+=	'  <tr>' 																																		 
	cHtmRet	+=	'    <td align="left">&nbsp;</td>' 	 
	cHtmRet	+=	'  </tr>'
	cHtmRet	+=	'</table>'

	cHtmRet	+=	'<table width="100%" border="1" align="center" cellpadding="0" cellspacing="0" bordercolor="#E5E5E5" bgcolor="#F7F7F7" >' 	 
	cHtmRet	+=	'  <tr>' 																																		 
	cHtmRet	+=	'    <td width="100%" bordercolor="#FFFFFF"><div align="right" class="texto-layer">WorkFlow @ Getel</div></td>' 	 
	cHtmRet	+=	'  </tr>' 																																		 
	cHtmRet	+=	'</table>' 																																		 
	cHtmRet	+=	'</body>' 																																		 
	cHtmRet	+=	'</html>'
	Return(cHtmRet)

	***************************************************************
//+-------------------------------------------
//|Função: fGetValF - Retorna o Valor do Frete da DTA
//+-------------------------------------------
Static Function fGetValF(cFil,cVia) 
	Local cAlias 	:=  GetNextAlias()            
	Local nRet		:=  0   

	BeginSQL Alias cAlias
	SELECT 
	SUM(DTA_VALFRE) AS VALOR
	FROM 
	%TABLE:DTA% DTA
	WHERE
	DTA.%NOTDEL% AND
	DTA_FILIAL = %xFilial:DTA% AND
	DTA_FILORI = %Exp:cFil% AND
	DTA_VIAGEM = %Exp:cVia%
	EndSQL

	(cAlias)->(DbGoTop())
	While (cAlias)->(!Eof())

		nRet := (cAlias)->VALOR

		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())  
Return(nRet) 