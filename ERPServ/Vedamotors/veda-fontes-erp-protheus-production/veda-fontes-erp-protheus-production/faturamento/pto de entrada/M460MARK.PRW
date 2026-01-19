#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun+"o    ³m460mark ³ Autor ³Carlos Eduardo                 ³08/09/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ PARAMIXB[1] contém o caracter que corresponde ao "X"        ³±±
±±³PARAMIXB[2] indica se a operação deve ser para os iguais ou invertidos ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function M460MARK
**********************
Local _lRet    := .T.

Local _cMarca := ParamIxb[1]
Local _lInvert := ParamIxb[2]
Local _cSerie := ParamIxb[3]
Local _cPedido := Space(6)
Local _cPedant := ""
Local _aArea   := GetArea()
Local _cAreaSC5:= SC5->(GetArea())
Local _cAreaSC6:= SC6->(GetArea())
Local _cAreaSC9:= SC9->(GetArea())
Local _nQtdSC6 := 0
Local _nQtdSC9 := 0
Local _nQtdSUB := 0
Local _lMarcado := .F.
Local cIndexKey := ""
Local cIndexName := ""
Local cFilter := ""
Local cQuery := ""
local _cAlias := getNextAlias()

Local aSave:=SaveArea1({"SA1"})

Local aPedMarc:={}

Public __VD_cMarc:=_cMarca
Public __VD_lInve:=_lInvert

//Return(_lRet)
Conout("------ M460MARK --------")
SC5->( Dbsetorder(1) )
SC6->( Dbsetorder(1) )
SUA->( Dbsetorder(8) )//NUMSC5
SC9->( Dbsetorder(1) )

Pergunte("MT461A",.F.)

cQuery := "SELECT C9.C9_FILIAL,C9.C9_PEDIDO,C9.C9_ITEM,C9.C9_SEQUEN,C9.C9_OK,C9.R_E_C_N_O_ AS RECNOSC9 "
cQuery += " FROM " + RetSqlName("SC9") + " C9 (NOLOCK) "
cQuery += " WHERE C9.C9_FILIAL='" + xFilial("SC9") + "' "
cQuery +=   " AND C9.C9_PEDIDO BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' "
cQuery +=   " AND C9.C9_CLIENTE BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' "
cQuery +=   " AND C9.C9_LOJA BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "' "
cQuery +=   " AND C9.C9_DATALIB BETWEEN '" + dTos(MV_PAR11) + "' AND '" + dTos(MV_PAR12) + "' "
If _lInvert
	cQuery +=   " AND NOT C9.C9_OK='" + _cMarca + "' "
Else
	cQuery +=   " AND C9.C9_OK='" + _cMarca + "' "
Endif
cQuery +=   " AND C9.C9_NFISCAL='" + Space(TamSX3("C9_NFISCAL")[1]) + "' "
cQuery +=   " AND C9.C9_BLEST='" + Space(TamSX3("C9_BLEST")[1]) + "' "
cQuery +=   " AND C9.C9_BLCRED='" + Space(TamSX3("C9_BLCRED")[1]) + "' "
cQuery +=   " AND NOT C9.D_E_L_E_T_='*' AND C9_VDLIBES='S'"
cQuery := changeQuery(cQuery)

TCQuery cQuery NEW ALIAS &(_cAlias)
TCSETFIELD(_cAlias,"RECNOSC9"  ,"N",9,0)

dbSelectArea(_cAlias)
(_cAlias)->(dbGotop())       //Vai para o Inicio do Arquivo

Do While !(_cAlias)->(Eof())
	
	dbSelectArea("SC9")
	dbGoTo((_cAlias)->RECNOSC9)
	_lMarcado := .F.
	
	
	/// Complemento incluso por Fabricio Cargnin  em 22/08 como complemento do PE M460MKB quando parâmetro traz itens selecionados = SIM pois o sistema seleciona o item mesmo
	/// sendo inválido para seleção
	
	If (SC9->C9_OK != _cMarca .And. _lInvert .AND. A460AVALIA()) .Or.(SC9->C9_OK == _cMarca .And. !_lInvert .and. A460AVALIA())
		RecLock("SC9",.F.)
		SC9->C9_OK := If(_lInvert,_cMarca," ")
		SC9->(MsUnlock())
		_lMarcado:=.F.
	Endif
	
	//// Final tratativa.
	
	
	//Verifica se o Item está marcado
	///	If !((SC9->C9_OK != PARAMIXB[1] .And. PARAMIXB[2] .AND. !A460AVALIA()) .Or.(SC9->C9_OK == PARAMIXB[1] .And. !PARAMIXB[2]))
	If ((SC9->C9_OK != PARAMIXB[1] .And. PARAMIXB[2] .AND. !A460AVALIA()) .Or.(SC9->C9_OK == PARAMIXB[1] .And. !PARAMIXB[2]))
		/*
		//Se não esta marcado avanca para o proximo registro
		dbSelectArea("SC9")
		dbskip()
		Loop
		Else
		*/
		//Seta a Varivavel como marcado
		_lMarcado := .T.
		aadd(aPedMarc, cValToChar(SC9->C9_PEDIDO))
	Endif
	
	
	If _lMarcado .and. _cPedido <> SC9->C9_PEDIDO
		
		If SC5->( Dbseek(xFilial("SC5") + SC9->C9_PEDIDO) )
			
			_cPedido := SC9->C9_PEDIDO
			
			If !u_VDVldNF("1  ",SC5->C5_CLIENTE, SC5->C5_LOJACLI)
				_lRet:=.F.
			Endif
			
			If _lRet
				
				if _cPedido <> _cPedAnt
					Conout(" M460MARK - CHAMANDO VED133 ")
					_lRet := U_VED133(SC5->C5_CLIENTE, SC5->C5_LOJACLI)
					_cPedAnt := _cPedido
				endIf
				
				IIf(_lRet, _cOK := ".T.", _cOK := ".F.")
				
				// Grava parametro temporario de verificação de pedido
				PutMv("VED_VLDFAT", _cPedido+_cOK+Time())
				
				If _lRet
					_nQtdSC6 := 0
					If SC6->( Dbseek(xFilial("SC6") + _cPedido ) )
						Do While ! SC6->( EOF() ) .And. SC6->C6_NUM == _cPedido
							_nQtdSC6 += SC6->C6_QTDVEN
							SC6->( Dbskip() )
						Enddo
					Endif
					_nQtdSC9 := 0
					If SC9->( Dbseek(xFilial("SC9") + _cPedido ) )
						Do While ! SC9->( EOF() ) .And. SC9->C9_PEDIDO == _cPedido
							If _lMarcado
								_nQtdSC9 += SC9->C9_QTDLIB
							Endif
							SC9->( Dbskip() )
						Enddo
					Endif
					If _nQtdSC9 <> _nQtdSC6
						If !MsgYesNo( "Quantidades do Pedido "+_cPedido+" nao confere com as Quantidades Liberada. Confirma geração de Nota Fiscal parcial?")
							If SC9->( Dbseek(xFilial("SC9") + _cPedido ) )
								Do While ! SC9->( EOF() ) .And. SC9->C9_PEDIDO == _cPedido
									RecLock("SC9",.F.)
									SC9->C9_OK := PARAMIXB[1]
									MsUnlock()
									SC9->( Dbskip() )
								Enddo
							Endif
						Endif
					EndIf
				Endif
			Endif
		Endif
	EndIf
	dbSelectArea(_cAlias)
	dbskip()
	
Enddo

If (Select(_cAlias) <> 0)
	dbSelectArea(_cAlias)
	dbCloseArea()
Endif

If(SuperGetMV("VDVDCATIVO",.F.,"/C/D/")) //Ativar validação
	If _lRet .And. fvlrAbeCli(aPedMarc) // se não deu erro ainda e cliente em débito.
		_lRet:=.F.
	EndIf
EndIf

If(SuperGetMV("VDVDIATIVO",.F.,"/C/D/")) //Ativar validação
	If _lRet .And. fAnaInadim(aPedMarc) // se não deu erro ainda e inadimplente.

		_lRet:=.F.

	EndIf
EndIf

If _lRet
	
	cQuery:= " SELECT C9_CLIENTE, C9_LOJA,C9_AGREG, COUNT(*) CONTADOR FROM ( "
	cQuery +=   " SELECT DISTINCT C9_PEDIDO, C9_CLIENTE, C9_LOJA, C9_AGREG FROM "+RetSqlTab("SC9")
	cQuery +=   " WHERE "
	
	cQuery +=   " "+RetSqlFil("SC9")+" AND "
	
	cQuery +=   " C9_PEDIDO BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND "
	cQuery +=   " C9_CLIENTE BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' AND "
	cQuery +=   " C9_LOJA BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "' AND "
	cQuery +=   " C9_DATALIB BETWEEN '" + dTos(MV_PAR11) + "' AND '" + dTos(MV_PAR12) + "' AND "
	cQuery +=   " C9_NFISCAL='" + Space(TamSX3("C9_NFISCAL")[1]) + "' AND "
	cQuery +=   " C9_BLEST='" + Space(TamSX3("C9_BLEST")[1]) + "' AND "
	cQuery +=   " C9_BLCRED='" + Space(TamSX3("C9_BLCRED")[1]) + "' AND "
	
	If _lInvert
		cQuery +=   "  NOT C9_OK='" + _cMarca + "' AND "
	Else
		cQuery +=   "  C9_OK='" + _cMarca + "' AND "
	Endif
	
	cQuery +=   "  C9_AGREG<>' '  AND "
	cQuery += RetSqlDel("SC9")
	
	cQuery +=   "  ) AS TABSC9 "
	cQuery +=   " GROUP BY C9_CLIENTE, C9_LOJA,C9_AGREG "
	cQuery +=   " HAVING COUNT(*)> 1 "
	
	_cAlias := getNextAlias()
	
	If (Select(_cAlias) <> 0)
		dbSelectArea(_cAlias)
		dbCloseArea()
	Endif
	
	TCQuery cQuery NEW ALIAS &(_cAlias)
	
	If !(_cAlias)->(Eof())
		
		
		SA1->(DBSetOrder(1))
		SA1->(DBSeek(xFilial("SA1")+(_cAlias)->C9_CLIENTE+(_cAlias)->C9_LOJA))
		
		While !(_cAlias)->(Eof()).and.	_lRet
			If (_cAlias)->C9_AGREG<>"0001" .or. SA1->A1_VDMAXVL<>0
				_lRet:=.F.
			Endif
			(_cAlias)->(DbSkip())
		End
		
		If !_lRet
			If Aviso("Seleção Inválida","Existem pedidos selecionados com mais de uma sequência de separação e que precisam ser faturados individualmente. Deseja realmente aglutinar este faturamento?.",{"Sim", "Não"})==2
				_lRet:=.F.
			Endif
		Endif
		
		
	Endif
Endif
Pergunte("MT460A",.F.)

RestArea1(aSave)

SC5->(RestArea(_cAreaSC5))
SC6->(RestArea(_cAreaSC6))
SC9->(RestArea(_cAreaSC9))

RestArea(_aArea)


Return(_lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M460NUM   ºAutor  ³Willian Wamser Rosa    º Data ³ 08/11/19 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta os pedidos entre cPedIni e cPedFim e chama a 	  º±±
±±º          ³Function fConInad.				                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fAnaInadim (aPedidos)
	Local cQuery:=""
	Local cMensagem:=""
	Local aPedInadi:={}
	Local aPedAnali:={}
	Local lRetorno:=.F.
	Local i
	
	For i:=1 to len(aPedidos)
	
		If(aScan(aPedAnali , aPedidos[i]))=0

			cQuery+=" Select "
			cQuery+="	C5_NUM, "
			cQuery+=" 	C5_CLIENTE, "
			cQuery+=" 	C5_LOJACLI "
			cQuery+=" from "
			cQuery+=" 	"+RetSqlName("SC5")+" C5 "
			cQuery+=" where "
			cQuery+=" 	C5_FILIAL = '"+xFilial("SC5")+"' "
			cQuery+=" 	and "
			cQuery+=" 	C5_NUM = '"+aPedidos[i]+"' "
			
			If Select("QRY") > 0
				dbSelectARea("QRY")
				dbCloseArea()
			Endif

			cQuery := ChangeQuery(cQuery)
			TCQUERY cQuery NEW ALIAS "QRY"

			if(U_fConInad(QRY->C5_CLIENTE,QRY->C5_LOJACLI))
				cMensagem:=cMensagem+"Pedido: "+QRY->C5_NUM+" - Cliente: "+(replace(QRY->C5_CLIENTE,' ','')+" "+QRY->C5_LOJACLI)+Chr(13)+Chr(10)
				aadd(aPedInadi,{QRY->C5_NUM,QRY->C5_CLIENTE,QRY->C5_LOJACLI})
			EndIf
			aadd(aPedAnali , aPedidos[i] )
			cQuery:=""		
			EndIf
	Next i

	If (!Empty(cMensagem)).and.(cMensagem<>'')
		alert("Por favor, verifique os cadastros dos clientes inadimplentes dos pedidos que você selecionou e entre em contato sobre esta situação com o responsável do setor financeiro, os pedidos não serão faturados, esta operação será encerrada."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+cMensagem )
		U_VED312(aPedInadi,"Informamos que tentaram faturar alguns pedidos com clientes marcados como inadimplente. Por favor, verifique estes cadastros.","Tentativa de Faturamento com cliente inadimplente",.T.)
	EndIf

	lRetorno:= len(aPedInadi)>0

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M460NUM   ºAutor  ³Willian Wamser Rosa    º Data ³ 20/09/21 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta os pedidos entre cPedIni e cPedFim e chama a 	  º±±
±±º          ³Function ConValDv.				                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fvlrAbeCli (aPedidos)
	Local cQuery:=""
	Local cMensagem:=""
	Local aPedInadi:={}
	Local aPedAnali:={}
	Local lRetorno:=.F.
	Local i
	
	For i:=1 to len(aPedidos)
	
		If(aScan(aPedAnali , aPedidos[i]))=0

			cQuery+=" Select "
			cQuery+="	C5_NUM, "
			cQuery+=" 	C5_CLIENTE, "
			cQuery+=" 	C5_LOJACLI "
			cQuery+=" from "
			cQuery+=" 	"+RetSqlName("SC5")+" C5 "
			cQuery+=" where "
			cQuery+=" 	C5_FILIAL = '"+xFilial("SC5")+"' "
			cQuery+=" 	and "
			cQuery+=" 	C5_NUM = '"+aPedidos[i]+"' "
			
			If Select("QRY") > 0
				dbSelectARea("QRY")
				dbCloseArea()
			Endif

			cQuery := ChangeQuery(cQuery)
			TCQUERY cQuery NEW ALIAS "QRY"

			if(U_ConValDv(QRY->C5_CLIENTE,QRY->C5_LOJACLI))
				cMensagem:=cMensagem+"Pedido: "+QRY->C5_NUM+" - Cliente: "+(replace(QRY->C5_CLIENTE,' ','')+" "+QRY->C5_LOJACLI)+Chr(13)+Chr(10)
				aadd(aPedInadi,{QRY->C5_NUM,QRY->C5_CLIENTE,QRY->C5_LOJACLI})
			EndIf
			aadd(aPedAnali , aPedidos[i] )
			cQuery:=""		
			EndIf
	Next i
	
	If (!Empty(cMensagem)).and.(cMensagem<>'')
		alert("Por favor, verifique os contas a receber em aberto com atraso dos clientes destes pedidos e entre em contato sobre esta situação com o responsável do setor financeiro, os pedidos não serão faturados, esta operação será encerrada."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+cMensagem )
		U_VED436(aPedInadi,"Informamos que tentaram faturar o(s) pedido(s) abaixo com cliente em débito com a Vedamotors. Por favor, verifique os contas a receber.","Tentativa de Faturamento com cliente em debito",.T.)
	EndIf

	lRetorno:= len(aPedInadi)>0

Return lRetorno
