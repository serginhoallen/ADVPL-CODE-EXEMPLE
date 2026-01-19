#include "protheus.ch"
#include "rwmake.ch"
#include "topconn.ch"
#include "ap5mail.ch"  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSPURGSE   บAutor  ณJosue Valente       บ Data ณ 14/08/2015  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Geracao de Seriais para Produtos por OP                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SCHALTER LTDA.                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function SPURGSE()

	SetPrvt("_COP,_NQTD,_COBS,_LRET,CTEXTO,_CGRPSER,_CSEQINI,_CSEQFIM,CQUERY,_CULTSER,_CPROXINI,_CPROXFIM")

	Private cServer		:= Alltrim(GetMV("MV_RELSERV" ))
	Private cAccount	:= Alltrim(GetMV("MV_RELFROM" ))
	Private cPassword	:= Alltrim(GetMV("MV_RELPSW"))
	
	Private _cProd		:= Criavar("B1_COD")

    cTexto				:= OemToAnsi("Selecione a Opcao Desejada")
	
	ZeraVar()

    @ 150,001 TO 410,620 DIALOG oDlg TITLE OemToAnsi("PCP - Geracao de Numeros de Serie por OP's")
    @ 002,005 TO 110,305

    @ 010,010 Say "Produto"
	@ 010,055 Get _cProd		F3 "SB1"						VALID 	ExistCpo("SB1")		Size 50,30		Object _oProd

	@ 030,010 Say "Quantidade"
	@ 030,055 Get _nQtd	Picture"@E 999,999.99"					VALID	PesqNum()			Size 50,30		Object _oQtd
	ObjectMethod(_nQtd,"Disable()")

	@ 050,010 Say "Numero Inicial"
	@ 050,055 Get _cProxIni										VALID	MontaSeq()			Size 60,30		Object _oProxIni
 	ObjectMethod(_oProxIni	,"Disable()")	

	@ 050,125 Say "Numero Final"
	@ 050,165 Get _cProxFim																	Size 60,30		Object _oProxFim
 	ObjectMethod(_oProxFim	,"Disable()")	

    @ 070,010 Say "Ord. Producao"
	@ 070,055 Get _cOP	Picture"@!"				F3 "SC2"		VALID	PesqOP()			Size 50,30		Object _oOP

//	@ 090,010 Say "Observacoes"
//	@ 090,055 Get _cObs Picture"@!"															Size 150,030	Object _oObs

    @ 120,010 Say cTexto                                													Object oTexto

	@ 115,228 BUTTON "_Gerar"			  					Size 35,12		ACTION GeraSer()  				Object _oButton1
 	ObjectMethod(_oButton1	,"Disable()")

    @ 115,268 BUTTON "_Sair"								Size 35,12		ACTION close(oDlg)
    Activate Dialog oDlg Centered

Return(nil)

Static Function PesqOP()

// Verifica Existencia de OP
// Verifica se OP ja tem Numeros de Serie gerados
// Verifica se Produto esta associado a linha de produtos
// Obtem ultimo sequencial conforme a linha e estabelece composicao do serial e faixa para OP em questao
// Cria registros na AA3 - Base de Atendimento
// Atualiza campos da OP com seriais criados
// Atualiza tabela ZS1 com ultimo serial da OP
// Envia mail informando faixa de seriais por OP criada

	lRet	:= .F.
	
	If ExistCpo("SC2")
		
		lRet	:= .T.

		cQuery	:= ""

		cQuery	+= "SELECT ZS1.ZS1_OP "
		cQuery	+= "FROM " + RetSQLName("ZS1") + " ZS1 "

		cQuery	+= "WHERE	ZS1.ZS1_FILIAL = '" + xFilial("ZS1") + "' "
		cQuery	+= "AND		ZS1.ZS1_OP = '" + _cOP + "' "
		cQuery	+= "AND		ZS1.ZS1_TPSER = ' ' "
		cQuery	+= "AND		ZS1.D_E_L_E_T_ <> '*' "

    	cQuery	+= "ORDER BY ZS1.ZS1_OP "
			
		TCQuery cQuery ALIAS "WS1" NEW

		DbSelectArea("WS1")
		dbGotop()
			
		If !Eof()

			If	MsgBox ("Ja foram gerados Numeros de Serie para essa OP. Continuar?","Escolha","YESNO")
				lRet := .T.
			Else
				lRet := .F.
			Endif

        Endif

		WS1->(DbCloseArea())
		dbSelectArea("ZS1")

	Endif	

Return(lRet)

Static Function PesqNum()

	_lRet	:= .F.

	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek( xFilial("SB1") + _cProd )

	If SB1->B1_TKCTRSE <> "S" .or. _nQtd <= 0
	
		MsgAlert("Produto sem Controle de Serial ou Quantidade Invalida","ATENCAO")

	Else

		If !Empty(SB1->B1_TKGRPSE)
		
			_cGrpSer	:= SB1->B1_TKGRPSE

			//Select para descobrir o ultimo numero do Grupo

			cQuery	:= ""

			cQuery	+= "SELECT "
	
			cQuery	+= "ZS1.ZS1_COD, ZS1.ZS1_SEQINI, ZS1.ZS1_SEQFIM, ZS1.ZS1_TPSER, SB1.B1_COD, SB1.B1_TKGRPSE "

			cQuery	+= "FROM " + RetSQLName("ZS1") + " ZS1 INNER JOIN " + RetSQLName("SB1") + " SB1 ON SB1.B1_COD = ZS1.ZS1_COD "

			cQuery	+= "WHERE	ZS1.ZS1_FILIAL = '" + xFilial("ZS1") + "' "
			cQuery	+= "AND		SB1.B1_TKGRPSE = '" + SB1->B1_TKGRPSE + "' "		
			cQuery	+= "AND		ZS1.ZS1_TPSER = ' ' "					
			cQuery	+= "AND		ZS1.D_E_L_E_T_ <> '*' "
			cQuery	+= "AND		SB1.D_E_L_E_T_ <> '*' "

		    cQuery	+= "ORDER BY ZS1.ZS1_SEQFIM "
			
//            cQuery	+= "GROUP BY SB1.B1_TKGRPSE "

			TCQuery cQuery ALIAS "WS1" NEW

			DbSelectArea("WS1")
			dbGotop()
			
			If !Eof()

				While !Eof()
					
					_cUltSer	:= WS1->ZS1_SEQFIM
					dbSkip()
				
				EndDo

				MsgAlert(_cUltSer,"Ultimo")
				
				_cProxIni	:= StrZero( Val(_cUltSer) + 1 , Len(AllTrim(_cUltSer)) )

				MontaSeq()

    		Else
                 
				// Pergunta Serial Inicial			
				MsgInfo("Controle Novo. Informe o Numero Inicial Desejado","ATENCAO")

			Endif

			WS1->(DbCloseArea())
			dbSelectArea("ZS1")

		Else		

			_cGrpSer	:= Space(6)

			// Pesquisa induvidual o ultimo numero do produto
			
			dbSelectArea("ZS1")
			dbSetOrder(7)
			If dbSeek( xFilial("ZS1") + _cProd + " " )
			     
				While !Eof() .and. xFilial("ZS1") == ZS1->ZS1_FILIAL .and. ZS1->ZS1_COD == _cProd .and. ZS1->ZS1_TPSER == " "
					
					_cUltSer	:= ZS1->ZS1_SEQFIM
					dbSkip()
				
				EndDo
			
				MsgAlert(_cUltSer,"Ultimo")
				
				_cProxIni	:= StrZero( Val(_cUltSer) + 1 , Len(AllTrim(_cUltSer)) )

				MontaSeq()

			Else

				// Pergunta Serial Inicial			
				MsgInfo("Controle Novo. Informe o Numero Inicial Desejado","ATENCAO")

			Endif

			dbSelectArea(1)

		Endif
		
    	_lRet	:= .T.
    	
	Endif

Return(_lRet)

Static Function MontaSeq()

	_lRet	:= .F.
	
	If !Empty(_cProxIni)

		_cProxFim	:=  StrZero( (Val(_cProxIni) ) + _nQtd - 1 , Len(AllTrim(_cProxIni)) )	// <===== Buscar tamanho no ZS2

	    ObjectMethod(_oProxIni		,"Refresh()")
	    ObjectMethod(_oProxFim		,"Refresh()")
		ObjectMethod(_oProxIni		,"Disable()")	
		ObjectMethod(_oProxFim		,"Disable()")
	    
 		ObjectMethod(_oButton1	,"Enable()")
 		
 		_lRet	:= .T.
 	
	Else
	
		MsgAlert("Inicial Invalido","ATENCAO")

	Endif

Return(_lRet)

Static Function GeraSer()

	dbSelectArea("ZS1")
	dbSetOrder(1)
	Begin Transaction
		RecLock("ZS1",.T.)
		ZS1->ZS1_FILIAL		:= xFilial("ZS1")
		ZS1->ZS1_COD		:= _cProd
		ZS1->ZS1_DESCR		:= SB1->B1_DESC
		ZS1->ZS1_SEQINI		:= _cProxIni
		ZS1->ZS1_SEQFIM		:= _cProxFim
		ZS1->ZS1_DTGER		:= dDatabase
		ZS1->ZS1_OP			:= _cOP
		ZS1->ZS1_OBS		:= _cObs
		MsUnlock()
	End Transaction
	
	ApMsgInfo("Gera็ใo Realizada!","Informa็ใo")

	MandaMail()
	
	Zeravar()
	Atudial()

Return

Static Function ZERAVAR()

    _cUltSer	:= Space(20)
	_cProxIni	:= Space(20)
	_cProxFim	:= Space(20)

	_cObs		:= Space(60)

	_cOP		:= Space(11)
	_cProd		:= Space(15)
	_nQtd		:= 0

Return()

Static Function ATUDIAL()

//	ObjectMethod(_oUltSer		,"Refresh()")
    ObjectMethod(_oProxIni		,"Refresh()")
    ObjectMethod(_oProxFim		,"Refresh()")

    ObjectMethod(_oObs			,"Refresh()")
    
	ObjectMethod(_oOP			,"Refresh()")
    ObjectMethod(_oProd			,"Refresh()")
	ObjectMethod(_oQtd			,"Refresh()")

   	ObjectMethod(_oButton1	,"Disable()")

Return()

Static Function MandaMail()                                  

Local _cSMTP  := GetMV("TK_SMTPWKF")
Local _cConta := GetMV("MV_EORUSER")
Local _cPaswd := GetMV("MV_EORPASS")

CONNECT SMTP SERVER _cSMTP ACCOUNT _cConta PASSWORD _cPaswd

    SEND MAIL FROM "gerador.serial@schalter.com.br" TO "gerador.serial@schalter.com.br" BCC "josuev@proupper.com.br" ;
    SUBJECT "SOLICITACAO - Geracao de Serial - " + dToc(ZS1->ZS1_DTGER) ;
	BODY	"OP: " + ZS1->ZS1_OP + "<BR>" + ;
	"Produto: " + AllTrim(ZS1->ZS1_COD) + " - " + AllTrim(ZS1->ZS1_DESCR) + "<BR>" + "<BR>" + ;
	"Numero Inicial: <B> " + AllTrim(ZS1->ZS1_SEQINI) + "</B> - " + "Numero Final: <B>" + AllTrim(ZS1->ZS1_SEQFIM) + " </B> <BR>" + "<BR>" + ;
	"Obs.: " + ZS1->ZS1_OBS + "<BR>" + ;
   	"Usuario: " + SubStr(cUsuario,7,15) + " - Empresa: " + AllTrim(SM0->M0_FILIAL)

DISCONNECT SMTP SERVER

Return()
