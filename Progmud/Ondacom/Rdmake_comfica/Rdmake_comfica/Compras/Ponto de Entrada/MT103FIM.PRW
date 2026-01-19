#INCLUDE "FIVEWIN.CH"
#Include "TbiConn.ch"
#Include "rwmake.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"

/*������������������������������������������������������������������������������
��������������������������������������������������������������������������������
����������������������������������������������������������������������������Ŀ��
���Fun��o    � MT103FIM  � Autor � Henrique Martins        � Data � 03.10.22 ���
�� Altera��o: 																  ��
����������������������������������������������������������������������������Ĵ��
���Descri��o � Apos a entrada da pre-nota. Envia e-mail para a area de       ���
���classifica��o de nota                                                     ���
�����������������������������������������������������������������������������ٱ�
��������������������������������������������������������������������������������
������������������������������������������������������������������������������*/

User Function MT103FIM()

//��������������������������������������������������������������Ŀ
//� Define Variaveis                                             �
//����������������������������������������������������������������

Local nOpcao := PARAMIXB[1]   // Op��o Escolhida pelo usuario no aRotina 
Local nConfirma := PARAMIXB[2]   // Se o usuario confirmou a opera��o de grava��o da NFECODIGO DE APLICA��O DO USUARIO
//Local cEmail   := "contabil@comfica.com.br" //UsrRetMail(RetCodUsr())
//Local _cHtml   := ""
//Local _cFornece := Alltrim(CA100FOR) + ' - ' + Alltrim(CLOJA)
//Local _cTipoCli := POSICIONE("SA2", 1, xFilial("SA2")+CA100FOR+CLOJA,"A2_TIPO")
Local _Prefixo  := Alltrim(CSERIE)
Local _Nfiscal  := Alltrim(CNFISCAL)
//Local _TipoNf   := Alltrim(CESPECIE)
//Local _Emissao  := DTOC(DDEMISSAO)
//Local _cCGC     := POSICIONE("SA2", 1, xFilial("SA2")+CA100FOR+CLOJA,"A2_CGC")

//PRIVATE lAuth      := GetMv("MV_RELAUTH",,.T.)
//PRIVATE cMailConta := GetMv("MV_RELACNT",,"")
//PRIVATE cMailServer:= GetMv("MV_RELSERV",,"")
//PRIVATE cMailSenha := GetMv("MV_RELPSW",,"")
//PRIVATE cMailAut   := Left(cMailConta, At("@", cMailConta)-1)
//Private lConect    := .T.

IF nConfirma == 1 .and. nOpcao == 3

	DbSelectArea("SF1")
	DbSetOrder(1)
	If(DbSeek(XFilial("SF1")+_Nfiscal+_Prefixo+CA100FOR+CLOJA+CTIPO))

		While !RecLock("SF1",.f.)
        Enddo
        SF1->F1_XDTINCL := DATE()
        MsUnLock()

	EndIf


	/* Retirado Henrique Martins
	IF ConectMail()
				
			_cHtml += '<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"> '
			_cHtml += '<html xmlns="http://www.w3.org/1999/xhtml">'
			_cHtml += '<head>'
			_cHtml += '<meta http-equiv="Content-Type" content="text/html; charset=utf-8" /> '
			_cHtml += '</head> '
			_cHtml += '<body> ' 
			_cHtml += '<div id="div_principal" style="background-color:#FFF; border-style:solid; border-color:#CCC;"> '
			_cHtml += '<table width="100%" border="0"> '
			_cHtml += '<tr> '
			_cHtml += '<td><table width="100%" border="0"> '
			_cHtml += '<tr> '
			_cHtml += '<td><table width="100%" border="0"> '
			_cHtml += '<tr> '
			_cHtml += '<td width="24%"><img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTpZ3XaNkBMAL4KW7X5RoILXKQV_a4oOA8L5HF7081Y94XS6nUWEYlNJYgKzFWkHvxAvtQ&usqp=CAU" width="260" height="88" /></td> '
			_cHtml += '<td width="76%"><P style="text-align:center; font-size:18px; font-weight:bold; font-family:Verdana, Geneva, sans-serif;">AVISO DOCUMENTO ENTRADA BLOQUEADO FINANCEIRO</P></td> '
			_cHtml += '</tr> '
			_cHtml += '</table> '
			_cHtml += '</td> '
			_cHtml += '</tr> '
			_cHtml += '<tr> '
			_cHtml += '<td><table width="100%" border="0"> '
			_cHtml += '<tr> '
			_cHtml += '<td width="7%" style="font-weight:bold;">FORNECEDOR:</td> '
			_cHtml += '<td width="93%" style="font-weight:bold;">'+_cFornece+'</td> '
			_cHtml += '</tr> '
			_cHtml += '<tr> '
			_cHtml += '<td style="font-weight:bold;">'+IIF(_cTipoCli=="F","CPF:","CNPJ:")+'</td>'
			_cHtml += '<td style="font-weight:bold;">'+transform(_cCGC,IIF(_cTipoCli=="F","@R 999.999.999-99","@R 99.999.999/9999-99"))+'</td>'
			_cHtml += '</tr> '
			_cHtml += '</table> '
			_cHtml += '<p style="text-align:center;">&nbsp;</p>'
			_cHtml += '<p style="text-align:center; font-weight:bold; color:#111;" >Prezado, o Documento do Prefixo: '+_Prefixo+' T�tulo: '+_Nfiscal+' Tipo: '+_TipoNf+' Emiss�o: '+_Emissao+', aguarda sua libera��o para pagamento.</p> '
			_cHtml += '<p style="text-align:center;">&nbsp;</p>'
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

Return


/*
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
�������������������������������������������������������������������������ͻ��
���Programa  �ConectMail�Autor  �Juliana Carvalho    � Data �  18/07/12   ���
�������������������������������������������������������������������������͹��
���Desc.     �Funcao responsavel por conectar no servidor de e-mail       ���
���          �autenticar conta                                            ���
�������������������������������������������������������������������������͹��
���Uso       � AP                                                         ���
�������������������������������������������������������������������������ͼ��
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
*/

Static function ConectMail()

	Processa({||ConectServer()},OemToAnsi("Enviando E-mail......"))

Return lConect

/*
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
�������������������������������������������������������������������������ͻ��
���Programa  �ConectServer�Autor �Juliana Carvalho   � Data �  18/07/12   ���
�������������������������������������������������������������������������͹��
���Desc.     �Funcao responsavel por conectar no servidor de e-mail       ���
���          �autenticar conta                                            ���
�������������������������������������������������������������������������͹��
���Uso       � AP                                                         ���
�������������������������������������������������������������������������ͼ��
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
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
	�����������������������������������������������������������������������������
	�����������������������������������������������������������������������������
	�������������������������������������������������������������������������Ŀ��
	���Programa  �SyEnvMail � Autor �  Rodrigo T. da Silva  � Data � 31/10/06 ���
	�������������������������������������������������������������������������Ĵ��
	���Descri��o � Envia por e-mail o relatorio                               ���
	�������������������������������������������������������������������������Ĵ��
	���Uso       � Especifico                                                 ���
	��������������������������������������������������������������������������ٱ�
	�����������������������������������������������������������������������������
	�����������������������������������������������������������������������������
/*/
Static Function SyEnvMail(_cHtml,cEmail)

	Local lResult    := .T.
	Local cError     := ""
	Local cTo        := ""
	Local cSubject   := "Documento de Entrada - " + cNfiscal

	cTo:= RTrim(cEmail) + ";henrique.martins@conectaerp.com.br"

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
