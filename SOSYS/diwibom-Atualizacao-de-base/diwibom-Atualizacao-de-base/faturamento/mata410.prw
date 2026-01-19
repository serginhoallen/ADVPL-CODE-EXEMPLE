#include "rwmake.ch"
#Include "Fileio.ch"
#Include "Topconn.ch"
#Include "tbiconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MATA410  ³ Autor ³ Eleandro Casagrande   ³ Data ³ 06.06.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de entrada na confirmacao do pedido de venda         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Mata410()


	Local _aArea    := U_SalvaAmb()
	Local _cPedido  := M->C5_NUM         // Numero do pedido de venda
	Local _nDesCli  := M->C5_DESC1       // Desconto concedido ao cliente SA1
	Local _nDesInd  := M->C5_DESCONT     // Desconto de indenizacao


	If ALLTRIM(SC6->C6_CF) $ "5949/5908"
		M->C5_DESC1   := 0
		M->C5_DESCONT := 0
		M->C5_NUMINDE := ""


		If SC5->C5_NUM == _cPedido
			Reclock("SC5",.F.)        
			SC5->C5_DESC1   := 0
			SC5->C5_DESCONT := 0
			SC5->C5_NUMINDE := ""
			Msunlock()
		Endif     
	EndIf


	
	_nItens  := 0
	_lBonif  := .T.
	_lTemVenda := .F. // Para limpar o campo de despesas , deve constar apenas quando é uma venda de produtos (CFOP )
	
	dbselectarea("SC6")
	dbsetorder(1)
	dbseek(xFilial("SC6")+_cPedido)
	do while !EOF() .and. SC6->C6_FILIAL+SC6->C6_NUM == xFilial("SC6")+_cPedido
		If ALLTRIM(SC6->C6_CF) != "5910"
			_nItens := _nItens + 1
			_lBonif := .F. //não são todos de bonificação
		EndIf

		If ALLTRIM(SC6->C6_CF) $ "5202/5405/5102/5551/5922" 
			_lTemVenda := .T.
		Endif
		
		dbselectarea("SC6")
		dbskip()

	enddo  

	//20130815 - zera desconto indenização, se tiver apenas bonificação
	If _lBonif
		M->C5_DESC1   := 0
		M->C5_DESCONT := 0
		M->C5_NUMINDE := ""

		If SC5->C5_NUM == _cPedido	 
			Reclock("SC5",.F.)        
			SC5->C5_DESC1   := 0
			SC5->C5_DESCONT := 0
			SC5->C5_NUMINDE := ""
			Msunlock()

		Endif
		_nDesInd  := 0
	Endif

	
	//20170501 - se não tem venda, deve remove campo de Despesa
	if !_lTemVenda
		Reclock("SC5",.F.)        
		SC5->C5_DESPESA   := 0
		Msunlock()
	Endif
	
	
	dbselectarea("SC6")
	dbsetorder(1)
	dbseek(xFilial("SC6")+_cPedido)
	do while ! eof() .and. SC6->C6_FILIAL+SC6->C6_NUM == xFilial("SC6")+_cPedido 

		//NAO APLICA OS DESCONTOS AOS ITENS BONIFICADOS
		If !ALLTRIM(SC6->C6_CF) $ "5910/5949/5908"

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Desconto concedido ao CLIENTE³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if _nDesCli > 0
				_nVDesCli := Round((SC6->C6_PRUNIT - SC6->C6_PRCVEN), 2)    
				dbselectarea("SC6")
				reclock("SC6",.F.)
				SC6->C6_DESCLI := _nVDesCli
				msunlock("SC6")   
			endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Desconto PROMOCIONAL concedido ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			if SC6->C6_DESCONT > 0
				dbselectarea("SC6")
				reclock("SC6",.F.)
				SC6->C6_DESPRM := SC6->C6_VALDESC
				msunlock("SC6")   
			endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Desconto de INDENIZACAO concedido  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			if _nDesInd > 0
				dbselectarea("SC6")
				reclock("SC6",.F.)
				SC6->C6_DESIND := Round(_nDesInd / _nItens, 4)
				msunlock("SC6")
			endif
		Else

			reclock("SC6",.F.)
				SC6->C6_DESCLI  := 0
				SC6->C6_DESIND  := 0
				SC6->C6_DESCONT := 0 
				SC6->C6_DESPRM  := 0
				SC6->C6_VALDESC := 0
				SC6->C6_CODPROMO := ""
				SC6->C6_PRUNIT := SC6->C6_PRUNIT
				SC6->C6_VALOR := Round(SC6->C6_PRUNIT*SC6->C6_QTDVEN, 2)
			msunlock("SC6")

		EndIf

		dbselectarea("SC6")
		dbskip()


	enddo


	//20130513
	If Empty(u_GetRota(M->C5_CLIENTE, M->C5_LOJACLI, M->C5_DDTVISI)) //aviso para quem importa as notas
		//   U__AvisaFat(M->C5_CLIENTE, M->C5_LOJACLI, M->C5_DDTVISI,_cPedido)            
		//   msgalert("email enviado")
	else
		//   msgalert("rota: " + u_GetRota(M->C5_CLIENTE, M->C5_LOJACLI, M->C5_DDTVISI))
	EndIf

	U_SalvaAmb(_aArea)

return



//20130513
User Function GetRota(cCli, cLoj, dData)
	Local cRota:= ""
	Local aArea:= GetArea()
	Local cQuery:= ""
	Local cAli:= GetNextAlias()

	cQuery:= " SELECT * "
	cQuery+= " FROM "+RetSqlName("DA7")+" DA7 "
	cQuery+= " WHERE DA7_CLIENT = '"+cCli+"' AND "
	cQuery+= "       DA7_LOJA = '"+cLoj+"' AND "
	cQuery+= "       SUBSTRING(DA7_PERCUR, 4, 1) = '"+cValToChar(u_GetDiaSemana(dData))+"' AND "
	cQuery+= "      "+RetSqlCond("DA7")
	TCQuery ChangeQuery(cQuery) New Alias &(cAli)
	cRota:= Alltrim(&(cAli)->(DA7_PERCUR))+Alltrim(&(cAli)->(DA7_SEQUEN))
	If !Empty(cRota)
		cRota+= DtoS(dData)
	EndIf
	&(cAli)->(dbCloseArea())
	RestArea(aArea)
Return cRota

//20130513
user Function GetDiaSemana(dData)
	Local nRet:= 0

	If u_GetSemana(dData) == 0
		nRet:= Dow(dData)-2
	Else
		nRet:= Dow(dData)+3
	EndIf

Return nRet

//20130513
user Function GetSemana(dData)
	Local nRet:= 0
	
	/*nRet:= Val(Left(RetSem(dData),2))-IIF(DOW(StoD(Left(DtoS(dData), 4)+'0101'))==1, 0, 1)
	nRet:= IIF((nRet%2 == 0),1,0)*/
	
	cSem := retSem(dData)
	nSem:= Val(substring(cSem,At(":",cSem)+1,2)) - IIF(DOW(StoD(Left(DtoS(dData), 4)+'0101'))==1, 1, 0)
	//nRet := IIF((nSem%2 == 0),1,0)
	
	//20180105 - Alterado porque na primeira semana do ano estava saindo como 0 ao invés de 1.
	nRet := nSem%2

Return nRet