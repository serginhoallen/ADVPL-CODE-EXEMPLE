#INCLUDE "FIVEWIN.CH"
#Include "TbiConn.ch"
#Include "rwmake.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"

/*
Ponto de Entrada : MSDOCOK
Objetivo         : Ponto de entrada para inclusใo de banco de conhecimento.
Retorno          : Null
Autor            : Henrique Martins
Data             : 28/02/2023 
Empresa          : Comfica
*/

User Function MSDOCOK()

	Local _cCodEnt := Substr(alltrim(AC9->AC9_CODENT),1,8)
	Local _cQuery  := ""
	Local _lParcial:= .F.
	Local cEmail   := GetMv("ZZ_BCCOEML",,"financeiro@ondacom.com;contabil@ondacom.com")//"contabil@comfica.com.br;clarice.kun@triyo.com.br" //UsrRetMail(RetCodUsr())
	Local _cHtml   := ""
	Local _cNumPc  := ""
	Local wQuant   :=0
	Local wReceb   :=0
	
 
	PRIVATE lAuth      := GetMv("MV_RELAUTH",,.T.)
    PRIVATE cMailConta := GetMv("MV_RELACNT",,"")
    PRIVATE cMailServer:= GetMv("MV_RELSERV",,"")
    PRIVATE cMailSenha := GetMv("MV_RELPSW",,"")
    PRIVATE cMailAut   := Left(cMailConta, At("@", cMailConta)-1)
    Private lConect    := .T.

	if select("QRYSC7") > 0
		QRYSC7->(Dbclosearea())
	Endif

	_cQuery := " SELECT * FROM "
	_cQuery += retSqlName("SC7") + " SC7 "
	_cQuery += " WHERE C7_FILIAL+C7_NUM = '"+_cCodEnt+"' AND SC7.D_E_L_E_T_ <> '*' ORDER BY C7_NUM,C7_ITEM "

	TCQUERY _cQuery NEW ALIAS "QRYSC7"

	/*
 

	While QRYSC7->(!Eof()) .and. _lParcial == .F.

		If EMPTY(QRYSC7->C7_ENCER) .AND. QRYSC7->C7_QUJE > 0 .AND. (QRYSC7->C7_QUJE < QRYSC7->C7_QUANT)

			_lParcial := .T.
			_cNumPc   := QRYSC7->C7_NUM

		EndIf

		QRYSC7->(Dbskip())

	Enddo


	*/
	
	wQuant:=0
	wReceb:=0

		While QRYSC7->(!Eof())  /////.and. _lParcial == .F.

             if Empty(C7_RESIDUO)
		        wQuant:=wQuant+QRYSC7->C7_QUANT
	            wReceb:=wReceb+QRYSC7->C7_QUJE
			 Endif	

			_cNumPc   := QRYSC7->C7_NUM

 
		QRYSC7->(Dbskip())

	Enddo


	IF wQuant>wreceb  .and. wreceb>0
        _lParcial := .T. 
	Endif  

	  	

	If _lParcial   	   
	    

        IF ConectMail()
				
			_cHtml := '<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"> '
			_cHtml += '<html xmlns="http://www.w3.org/1999/xhtml"> '
			_cHtml += '<head> '
			_cHtml += '<meta http-equiv="Content-Type" content="text/html; charset=utf-8" /> '
			_cHtml += '</head> '
			_cHtml += '<body>  '
			_cHtml += '<div id="div_principal" style="background-color:#FFF; border-style:solid; border-color:#CCC;"> '
			_cHtml += '<table width="100%" border="0"> '
			_cHtml += '<tr> '
			_cHtml += '<td><table width="100%" border="0"> '
			_cHtml += '<tr> '
			_cHtml += '<td><table width="100%" border="0"> '
			_cHtml += '<tr> '
			//_cHtml += '<td width="24%"><img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTpZ3XaNkBMAL4KW7X5RoILXKQV_a4oOA8L5HF7081Y94XS6nUWEYlNJYgKzFWkHvxAvtQ&usqp=CAU" width="260" height="88" /></td> '
			_cHtml += '<td width="24%"><img src="https://www.sinttel.com.br/wp-content/uploads/2024/05/ONDACOM-%E2%80%93-PROPOSTA-PATRONAL-EMPURRA-REAJUSTE-PARA-SEGUNDO-SEMESTRE.-SINTTEL-REJEITA.png" width="260" height="88" /></td> '
			_cHtml += '<td width="76%"><P style="text-align:center; font-size:18px; font-weight:bold; font-family:Verdana, Geneva, sans-serif;">AVISO ANEXO PEDIDO DE COMPRA PARCIAL</P></td> '
			_cHtml += '</tr> '
			_cHtml += '</table> '
			_cHtml += '</td> '
			_cHtml += '</tr> '
			_cHtml += '<tr> '
			_cHtml += '<td><table width="100%" border="0"> '
			_cHtml += '<tr> '
			_cHtml += '<td width="20%" style="font-weight:bold;">PEDIDO DE COMPRA:</td> '
			_cHtml += '<td width="80%" style="font-weight:bold;">'+_cNumPc+'</td> '
			_cHtml += '</tr> '
			_cHtml += '<tr> '
			_cHtml += '<td style="font-weight:bold;"></td> '
			_cHtml += '<td style="font-weight:bold;"></td> '
			_cHtml += '</tr> '
			_cHtml += '</table> '
			_cHtml += '<p style="text-align:center;">&nbsp;</p> '
			_cHtml += '<p style="text-align:center; font-weight:bold; color:#111;" >Prezados, novo anexo no pedido de compra parcial.</p> '
			_cHtml += '<p style="text-align:center;">&nbsp;</p> '
			_cHtml += '</td> '
			_cHtml += '</tr> '
			_cHtml += '</table> '
			_cHtml += '</td> '
			_cHtml += '</tr> '
			_cHtml += '</table> '
			_cHtml += '</div> '
			_cHtml += '</body> '
			_cHtml += '</html> '

			Processa({||SyEnvMail(_cHtml,cEmail)},OemToAnsi("Enviando e-mail para o Usuario Fiscal/Contabil......"))   	 // envia para o solicitante			
			
		Endif
        */
	EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณConectMailบAutor  ณJuliana Carvalho    บ Data ณ  18/07/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao responsavel por conectar no servidor de e-mail       บฑฑ
ฑฑบ          ณautenticar conta                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function ConectMail()

	Processa({||ConectServer()},OemToAnsi("Enviando E-mail......"))

Return lConect


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณConectServerบAutor ณJuliana Carvalho   บ Data ณ  18/07/12   บฑฑ
ฑฑฬออออออออออุออออออออออออสออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao responsavel por conectar no servidor de e-mail       บฑฑ
ฑฑบ          ณautenticar conta                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function ConectServer()

	If !Empty(cMailServer) .And. !Empty(cMailConta) .And. !Empty(cMailSenha)
		CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lConect
		// Autenticacao da conta de e-mail
		If lConect
			If lAuth
				lConect := MailAuth(cMailConta,cMailSenha)
			EndIf

			If !lConect
				lConect := MailAuth(cMailAut,cMailSenha)
			EndIf
		Endif
	Else
		//Erro na autenticacao da conta
		GET MAIL ERROR cError
		ConOut(cError)

	Endif

Return



/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
	ฑฑณPrograma  ณSyEnvMail ณ Autor ณ  Rodrigo T. da Silva  ณ Data ณ 31/10/06 ณฑฑ
	ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
	ฑฑณDescri…o ณ Envia por e-mail o relatorio                               ณฑฑ
	ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
	ฑฑณUso       ณ Especifico                                                 ณฑฑ
	ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
	ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
	฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function SyEnvMail(_cHtml,cEmail)

	Local lResult    := .T.
	Local cError     := ""
	Local cTo        := ""
	Local cSubject   := "Pedido de Compra Parcial"

	cTo:= RTrim(cEmail) //+ ";henrique.martins@conectaerp.com.br"

	SEND MAIL  				;
		FROM       cMailConta	;
		TO		   cTo			;
		SUBJECT	   cSubject		;
		BODY	   _cHtml		;
		RESULT	   lResult


	If !lResult
		//Erro no Envio do E-Mail.
		GET MAIL ERROR cError
		ConOut(cError)
	EndIf

Return

