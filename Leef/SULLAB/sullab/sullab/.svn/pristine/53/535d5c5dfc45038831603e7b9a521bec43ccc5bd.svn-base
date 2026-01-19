#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | RetResourceObj  | Autor: Samuel Schneider | Data |01/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | Retorna Objetos para TwBrowse							   |||
|||-----------+------------------------------------------------------------|||
||| Parametros|   														   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 							 			   				   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/

User Function RetResourceObj(cObj)
	Local aRet as Array

	aRet := {}
	xRet  := ""

	aAdd(aRet,{"BR_VERDE",LoadBitmap(GetResources(),"BR_VERDE")})
	aAdd(aRet,{"BR_VERMELHO",LoadBitmap(GetResources(),"BR_VERMELHO")})
	aAdd(aRet,{"BR_AZUL",LoadBitmap(GetResources(),"BR_AZUL")})
	aAdd(aRet,{"BR_AMARELO",LoadBitmap(GetResources(),"BR_AMARELO")})
	aAdd(aRet,{"OK",LoadBitmap(GetResources(),"LBOK")})
	aAdd(aRet,{"LBNO",LoadBitmap(GetResources(),"LBOK")})

	aScan(aRet,{|x| IIF(x[1] == cObj,xRet := x[2] ,"")})

	Return  xRet


	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | RetCodGrupo | Autor | Samuel Schneider| Data 16/02/2018     ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Retorna Codigo Grupo Aprovação conforme nivel   		   ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_RetCodGrupo()                                             ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
User Function RetCodGrupo(nMargem)

	Local aGrupos as array
	Local cQry    as character
	Local cAZP6   as character

	cQry    := ""
	aGrupos := {}
	cAZP6    := GetNextAlias()

	cQry := " SELECT ZP6.ZP6_GRPAPR AS GRUPO "
	cQry += " FROM "+ RETSQLNAME("ZP6") +" ZP6 "
	cQry += " WHERE ZP6_MARGDE <= "+cValToChar(nMargem)+" "
	cQry += " AND D_E_L_E_T_ <> '*' "

	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQry),cAZP6, .T., .T. )

	dbSelectArea(cAZP6)
	dbGoTop()
	do While (cAZP6)->(!Eof())
		aadd(aGrupos,(cAZP6)->GRUPO)
		(cAZP6)->(dbSkip())
	EndDo
	(cAZP6)->(dbCloseArea())

	Return aGrupos

	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | getCodProdEqp | Autor | Samuel Schneider| Data 16/02/2018   ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Retorna codigo do equipamento      						   ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | getCodProdEqp()                                             ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
User Function getCodProdEqp(cEqp)

	Local cRet as character
	cRet := ""

	dbSelectArea('SZA')
	SZA->(dbSetOrder(1))
	If SZA->(dbSeek(xFilial("SZA")+cEqp))
		cRet := SZA->ZA_CODEQP
	EndIf

	RETURN cRet
	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | CreateTrigger | Autor | Samuel Schneider| Data 16/02/2018   ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Rotina para criar Gatilhos        						   ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_CreateTrigger()                                           ||
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
User Function CreateTrigger(aTrigger)

	Local aAux      :=  {}
	Local a         := 0

	default aTrigger  := {}

	If Len(aTrigger) > 0

		For a := 1 To Len(aTrigger)
			aadd(aAux,{FwStruTrigger(aTrigger[a,1],;
				aTrigger[a,2],;
				aTrigger[a,3],;
				aTrigger[a,4],;
				aTrigger[a,5],;
				aTrigger[a,6],;
				aTrigger[a,7],;
				aTrigger[a,8],;
				aTrigger[a,9]),;
				aTrigger[a,10]})
		Next a

		If Len(aAux) > 0
			aEval(aAux,{|x| x[2]:AddTrigger(x[1,1],x[1,2],x[1,3],x[1,4])})
		EndIf

	EndIf

	Return

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | PrecStd  | Autor: Samuel Schneider |      | Data |01/03/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | Retorna o valor liquido da tabela AIB					   |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|   														   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 							 			   				   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/
User Function PrecStd(cProd)

	Local nVlr as numeric
	Local cQry as character
	Local cAB2 as character

	default cProd := ""

	cQry := ""
	cAB2 := GetNextAlias()
	nVlr := 0

	If !Empty(cProd)

		cQry := "SELECT AIB_PRCLIQ FROM "+RETSQLNAME('AIB')+" "
		cQry += "WHERE AIB_FILIAL = '"+xFilial('AIB')+"' "
		cQry += "AND AIB_CODPRO = '"+PADR(cProd,TAMSX3("B1_COD")[1], ' ')+"' "
		cQry += "AND D_E_L_E_T_ <> '*' "

		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQry),cAB2, .T., .T. )

		dbSelectArea(cAB2)
		dbGoTop()
		do While (cAB2)->(!Eof())
			nVlr := (cAB2)->AIB_PRCLIQ
			(cAB2)->(dbSkip())
		EndDo
		(cAB2)->(dbCloseArea())

	EndIf

	Return nVlr

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | ProdCurva  | Autor: Samuel Schneider |    | Data |01/03/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | Retorna os dados da Curva do Produto 					   |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|   														   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 							 			   				   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/
User function ProdCurva(cProd)

	Local aRet as Array
	aRet := {}

	dbSelectArea("SB1")
	dbSetOrder(1)
	If dbSeek(xFilial("SB1")+PADR(cProd,TAMSX3("B1_COD")[1], ' '))

		dbSelectArea("ZE2")
		dbSetOrder(2)
		If dbSeek(xFilial("ZE2")+SB1->B1_FAMMAT)

			dbSelectArea('SZ3')
			dbSetOrder(1)
			If dbSeek(xFilial("SZ3")+ZE2->ZE2_CODFAM)

				dbSelectArea("ZA1")
				ZA1->(dbSetOrder(1))
				If dbSeek(xFilial("ZA1")+SZ3->Z3_CURVA)

					dbSelectArea("ZA2")
					ZA2->(dbSetOrder(1))
					If dbSeek(xFilial("ZA2")+ZA1->ZA1_CURVA)
						do While ZA2->(!Eof()) .AND. ZA2->ZA2_FILIAL+ZA2->ZA2_CURVA == xFilial("ZA1")+ZA1->ZA1_CURVA
							If !ZA2->ZA2_TIPO $ 'P/C/'
								aAdd(aRet,{IIF(ZA2->ZA2_PADRAO == '1',.T.,.F.),;
									ZA1->ZA1_CURVA,;
									ZA1->ZA1_DESCR,;
									Posicione("SX5",1,xFilial("SX5")+'ZZ'+UPPER(ZA2->ZA2_TIPO),"X5_DESCRI"),;
									ZA2->ZA2_MARGEM})
							EndIf
							ZA2->(dbSkip())
						endDo
					EndIf
				EndIf
			EndIf

		EndIf

	EndIf

	Return aRet

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | MarcaUm  | Autor: Samuel Schneider |      | Data |01/03/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | Marca apenas um registro do grid     					   |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|   														   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 							 			   				   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/
User Function MarcaUm(aArray,oObj,nPos)

	Local a as numeric

	Local oRed	    := U_RetResourceObj("BR_VERMELHO")
	Local oGreen	:= U_RetResourceObj("BR_VERDE")


	a := 0

	For a := 1 To Len(aArray)
		If oObj:nAT == a
			oObj:AARRAY[oObj:nAt,1] := .T.
			oObj:AARRAY[oObj:nAt,2] := oRed
		Else
			oObj:AARRAY[a,1] := .F.
			oObj:AARRAY[a,2] := oGreen
		EndIf
	Next a

	Return

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | ExcluirCalc  | Autor: Samuel Schneider |  | Data |01/03/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | ExcluirCalc - Ao cancelar a Proposta excluir vinculo       |||
	|||			  |	da revisao quando inclusao.   		   				       |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|   														   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 							 			   				   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/
User Function ExcluirCalc(cProposta,cPrevis,nOper)

	Local lRet  as Logical
	Local aADY  as Array

	default cProposta := ""
	default cPrevis   := ""

	lRet := .T.
	aADY := ADY->(GetArea())


	If !Empty(cProposta) .and. !Empty(cPrevis)

		If nOper == 4 //CASO ALTERACAO E CANCELAR, VALIDO SE JA NOA FOI GERADO UM CALCULO, CASO SIM EXCLUO
			cPrevis := Soma1(cPrevis)
		EndIf

		dbSelectArea("ZP1")
		ZP1->(dbSetOrder(1))//ZP1_FILIAL+ZP1_PROPOS+ZP1_PREVIS+ZP1_STATUS
		If dbSeek(xFilial("ZP1")+cProposta+cPrevis)
			//If MsgYesNo('Confirma Sistema excluir revisao gerada','Atenção')

			ZP1->(RecLock('ZP1',.F.))
			ZP1->(DbDelete())
			ZP1->(MsUnLock())

			dbSelectArea("ZP2")
			ZP2->(dbSetOrder(1))//ZP2_FILIAL+ZP2_PROPOS+ZP2_PREVIS+ZP2_CODMOD+ZP2_CODEXA+ZP2_CODEQP+ZP2_CODCON
			If dbSeek(xFilial("ZP2")+cProposta+cPrevis)
				while ZP2->(!Eof()) .AND. ZP2->ZP2_PROPOS == cProposta .AND. ZP2->ZP2_PREVIS == cPrevis
					ZP2->(RecLock('ZP2',.F.))
					ZP2->(DbDelete())
					ZP2->(MsUnLock())
					ZP2->(dbSkip())
				endDo
			EndIf

			dbSelectArea('ZP3')
			ZP3->(dbSetOrder(1))//ZP3_FILIAL+ZP3_PROPOS+ZP3_PREVIS+ZP3_CODEQP
			If dbSeek(xFilial("ZP3")+cProposta+cPrevis)
				while ZP3->(!Eof()) .AND. ZP3->ZP3_PROPOS == cProposta .AND. ZP3->ZP3_PREVIS == cPrevis
					ZP3->(RecLock('ZP3',.F.))
					ZP3->(DbDelete())
					ZP3->(MsUnLock())
					ZP3->(dbSkip())
				endDo
			EndIf

			dbSelectArea('ZP4')
			ZP4->(dbSetOrder(1))//ZP4_FILIAL+ZP4_PROPOS+ZP4_PREVIS
			If dbSeek(xFilial("ZP4")+cProposta+cPrevis)
				while ZP4->(!Eof()) .AND. ZP4->ZP4_PROPOS == cProposta .AND. ZP4->ZP4_PREVIS == cPrevis
					ZP4->(RecLock('ZP4',.F.))
					ZP4->(DbDelete())
					ZP4->(MsUnLock())
					ZP4->(dbSkip())
				endDo
			EndIf

			dbSelectArea('ZP5')
			ZP5->(dbSetOrder(1))
			If dbSeek(xFilial("ZP5")+cProposta+cPrevis)
				while ZP5->(!Eof()) .AND. ZP5->ZP5_PROPOS == cProposta .AND. ZP5->ZP5_PREVIS == cPrevis
					ZP5->(RecLock('ZP5',.F.))
					ZP5->(DbDelete())
					ZP5->(MsUnLock())
					ZP5->(dbSkip())
				endDo
			EndIf

			dbSelectArea('ZP7')
			ZP7->(dbSetOrder(1))
			If dbSeek(xFilial("ZP7")+cProposta+cPrevis)
				while ZP7->(!Eof()) .AND. ZP7->ZP7_PROPOS == cProposta .AND. ZP7->ZP7_PREVIS == cPrevis
					ZP7->(RecLock('ZP7',.F.))
					ZP7->(DbDelete())
					ZP7->(MsUnLock())
					ZP7->(dbSkip())
				endDo
			EndIf

		EndIf
	EndIf

	RestArea(aADY)

	Return lRet

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | ExistCalc  | Autor: Samuel Schneider |    | Data |01/03/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | ExistCalc - Valid se exist proposta para criar nova        |||
	|||			  |						   					   				   |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|   														   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 							 			   				   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/
User Function ExistCalc(cProposta,cPrevis,nUpd)

	Local lRet   as Logical
	Local oPrice as Object

	default cProposta := ""
	default cPrevis   := ""

	lRet := .F.

	oPrice := PRICING():New()

	If !Empty(cProposta) .and. !Empty(cPrevis)
		dbSelectArea("ZP1")
		ZP1->(dbSetOrder(1))//ZP1_FILIAL+ZP1_PROPOS+ZP1_PREVIS+ZP1_STATUS
		If !dbSeek(xFilial("ZP1")+cProposta+cPrevis)
			oPrice:cProposta := cProposta
			oPrice:cRevisao  := cValToChar(IIF(val(cPrevis) -1 < 10,strzero((val(cPrevis) - 1),2),val(cPrevis)-1))
			If oPrice:Calculo()
				oPrice:carregaCalc(nUpd == 4)
				oPrice:cRevisao := cPrevis //ALTERA PARA A NOVA REVISAO
				oPrice:salvar(Nil,Nil,"",.F.)
				lRet := .T.
			EndIf
		EndIf
	EndIf

	FreeObj(oPrice)

	Return lRet


	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | selQtdEqp  | Autor: Samuel Schneider |    | Data |01/03/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | selQtdEqp - Informa a quantidade de equipamento            |||
	|||			  |						   					   				   |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|   														   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 							 			   				   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/
User Function selQtdEqp()

	Local nQtde as Numeric
	Local oDlg  as Object

	nQtde := 0
	oDlg := Nil

	oDlg := MSDialog():New(0,0,80,155,"Qtde.Equipameto",,,,,,,,oMainWnd,.T.)
	TGet():Create(oDlg,{|u| If(PCount()>0,nQtde:= u,nQtde)},5,5,70,10,PesqPict("SC6","C6_QTDLIB"),{||},,,,,,.T.,,,,,,,,,,"nQtde")
	TButton():Create(oDlg,20,5,"OK",{|| oDlg:End()},70,10,,,,.T.)
	oDlg:Activate(,,,.T.)

	Return nQtde

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | RetPercVar  | Autor: Samuel Schneider |    | Data |01/03/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | RetPercVar - Retorna a variacao percentual dos totais      |||
	|||			  |						   					   				   |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|   														   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 							 			   				   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/

User Function RetPercVar(nQtdBruta,nQtdLiq)

	Local nPer as Numeric
	nPer := 0

	If nQtdBruta > nQtdLiq
		nPer := ((nQtdBruta-nQtdLiq)*100)/nQtdBruta
	ElseIf nQtdBruta < nQtdLiq
		nPer := ((nQtdLiq-nQtdBruta)*100)/nQtdLiq
	EndIf


	Return nPer


	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | GetValTarget  | Autor: Samuel Schneider | | Data |01/03/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | GetValTarget -Retorna o valor da proposta sem desc./acres. |||
	|||			  |						   					   				   |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|   														   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 							 			   				   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/
User Function GetValTarget(_oModel)

	Local oMaster   as Object
	Local cProposta as character
	Local cRevisao  as character
	Local nTarget   as numeric

	oMaster   := Nil
	cProposta := ""
	cRevisao  := ""
	nTarget   := 0

	oMaster := _oModel:GetModel("ADYMASTER")

	cProposta := oMaster:GetValue("ADY_PROPOS")
	cRevisao  := oMaster:GetValue("ADY_PREVIS")

	dbSelectArea("ZP4")
	dbSetOrder(1)
	If dbSeek(xFilial("ZP4")+cProposta+Soma1(cRevisao))
		nTarget	:= ZP4->ZP4_TOTAL
	ElseIf dbSeek(xFilial("ZP4")+cProposta+cRevisao)
		nTarget	:= ZP4->ZP4_TOTAL
	EndIf

	Return nTarget

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | GetValTarget  | Autor: Samuel Schneider | | Data |01/03/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | GetValTarget -Retorna o valor da proposta sem desc./acres. |||
	|||			  |						   					   				   |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|   														   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 							 			   				   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/
User Function GetValImp(oModel, nTotal, xValor, lSum, cSubModel,cTotalType)

	Local oModelADZ 	:= oModel:GetModel(cSubModel)
	Local oMdlCalPrd  	:= oModel:GetModel("CALC")
	Local nMoeda		:= Val( oModelADZ:GetValue('ADZ_MOEDA') )
	Local nTotAtu	 	:= 0

	Default nTotal	   	:= 0
	Default xValor		:= 0
	Default lSum		:= .T.
	Default cSubModel	:= 'ADZPRODUTO'
	Default cTotalType	:= 'ADZ__TOTIMP'

	If  nMoeda > 1
		nTotAtu := xMoeda( oModelADZ:GetValue('ADZ_TOTIMP'),  nMoeda, 1 ,dDatabase , GetSX3Cache("ADZ_TOTAL","X3_DECIMAL") )
	Else
		nTotAtu := oModelADZ:GetValue('ADZ_TOTIMP')
	EndIf

	If lSum
		nTotal := oMdlCalPrd:GetValue(cTotalType) + nTotAtu
	Else
		nTotal := oMdlCalPrd:GetValue(cTotalType) - nTotAtu
	EndIf

	Return nTotal


	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | GetTotImp  | Autor: Samuel Schneider | | Data |01/03/19    |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | GetTotImp -Retorna o valor Total com impostos			   |||
	|||			  |						   					   				   |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|   														   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 							 			   				   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/
User Function GetTotImp()

	Local aArea		 := GetArea()
	Local aAreaSA1	 := SA1->(GetArea())
	Local aAreaADZ   := ADZ->(GetArea())
	Local aTitles    := {"Impostos"}
	Local nX         := 0
	Local nPrcLista  := 0
	Local nValMerc   := 0
	Local nDesconto  := 0
	Local nAcresFin  := 0
	Local nQtdPeso   := 0
	Local nItem      := 0
	Local oDlg			:= NIL
	Local oFolder		:= NIL
	Local nZ         := 0
	Local aCols		 := {}
	Local oModel	 := FWModelActive()
	Local nOperation := oModel:GetOperation()
	Local oMdlADZ1    := oModel:GetModel("ADZPRODUTO")
	Local oStructADZ1 := oMdlADZ1:GetStruct()
	Local aCamposADZ := oStructADZ1:GetFields()
	Local oMdlADZ2    := oModel:GetModel("ADZACESSOR")
	Local cF600Cla	  := ""
	Local nBkp		  := IIf (Type("N")<>"U", N, Nil)

	Local nCodPro    := aScan(aCamposADZ,{|x| AllTrim(x[3])=="ADZ_PRODUT"})	//Posicao do campo ADZ_PRODUT
	Local nQtdVen    := aScan(aCamposADZ,{|x| AllTrim(x[3])=="ADZ_QTDVEN"})	//Posicao do campo ADZ_QTDVEN
	Local nTes       := aScan(aCamposADZ,{|x| AllTrim(x[3])=="ADZ_TES"})	//Posicao do campo ADZ_TES
	Local nValor     := aScan(aCamposADZ,{|x| AllTrim(x[3])=="ADZ_TOTAL"})  //Posicao do campo ADZ_VALOR
	Local nPrUnit    := aScan(aCamposADZ,{|x| AllTrim(x[3])=="ADZ_PRCTAB"}) //Posicao do campo ADZ_PRCTAB
	Local nPrcVen    := aScan(aCamposADZ,{|x| AllTrim(x[3])=="ADZ_PRCVEN"}) //Posicao do campo ADZ_PRCVEN
	Local nValDes    := aScan(aCamposADZ,{|x| AllTrim(x[3])=="ADZ_VALDES"}) //Posicao do campo ADZ_VALDES
	Local nValImp    := aScan(aCamposADZ,{|x| AllTrim(x[3])=="ADZ_VLRIMP"}) //Posicao do campo ADZ_VLRIMP
	Local nTotImp    := aScan(aCamposADZ,{|x| AllTrim(x[3])=="ADZ_TOTIMP"}) //Posicao do campo ADZ_TOTIMP
	Local cFilSB1		:= xFilial("SB1")
	Local cFilSB2		:= xFilial("SB2")
	Local cFilSF4		:= xFilial("SF4")
	Local lDescSai	:= Iif(GetNewPar('MV_DESCSAI','1') == "2",.T.,.F.)
	Local nVlrTotal  := 0

	//Posiciona Registros
	DbSelectArea("SA1")
	DbSetOrder(1)

	MsSeek(xFilial("SA1")+If(!Empty(M->ADY_CLIENT),M->ADY_CLIENT,M->ADY_CLIENT)+M->ADY_LOJENT)
	//Inicializa a funcao fiscal
	MaFisSave()
	MaFisEnd()

	MaFisIni(Iif(Empty(M->ADY_CLIENT),M->ADY_CODIGO,M->ADY_CLIENT),; // 1-Codigo Cliente/Fornecedor
	Iif(!Empty(M->ADY_LOJENT),M->ADY_LOJENT,M->ADY_LOJA),; 	 // 2-Loja do Cliente/Fornecedor
	"C",; 													 // 3-C:Cliente , F:Fornecedor
	"N",; 													 // 4-Tipo da NF
	Nil,;
		Nil,;
		Nil,;
		Nil,;
		Nil,;
		"MATA461",; 											 // 10-Nome da rotina que esta utilizando a funcao
	Nil,;
		Nil,;
		If(SubsTr(M->ADY_ENTIDA,1,1)<> "1" .AND. Empty(M->ADY_CLIENT),M->ADY_CODIGO + M->ADY_LOJA,"")) // 13- Codigo e Loja do Prospect

		//Na argentina o calculo de impostos depende da serie.
		If cPaisLoc == 'ARG'
			MaFisAlt('NF_SERIENF',LocXTipSer('SA1',MVNOTAFIS))
		Endif

		//Agrega os itens para a funcao fiscal
		DbSelectArea("ADZ")
		DbGotop()

		For nZ := 1 TO 2
			If nZ == 1
				aCols := oMdlADZ1:ACOLS
			Else
				aCols := oMdlADZ2:ACOLS
			EndIf

			For nX := 1 to Len(aCols)
				//Verifica se a linha foi deletada
				If ( !oMdlADZ1:IsDeleted() .And. !Empty(aCols[nX][nCodPro]))
					//Posiciona Registros
					SB1->(dbSetOrder(1))
					If SB1->(MsSeek(cFilSB1+aCols[nX][nCodPro]))
						nQtdPeso := aCols[nX][nQtdVen]*SB1->B1_PESO
					EndIf
					SB2->(dbSetOrder(1))
					SB2->(MsSeek(cFilSB2+aCols[nX][nCodPro]+SB1->B1_LOCPAD))
					SF4->(dbSetOrder(1))
					SF4->(MsSeek(cFilSF4+aCols[nX][nTes]))

					//Calcula o preco de lista
					nValMerc  := aCols[nX][nValor]
					nPrcLista := aCols[nX][nPrUnit]
					nQtdPeso  := 0
					nItem++
					If ( nPrcLista == 0 )
						nPrcLista := A410Arred(nValMerc/aCols[nX][nQtdVen],"ADZ_PRCVEN")
					EndIf
					nAcresFin := A410Arred(aCols[nX][nPrcVen]*SE4->E4_ACRSFIN/100,"D2_PRCVEN")
					nValMerc  += A410Arred(nAcresFin*aCols[nX][nQtdVen],"D2_TOTAL")
					nDesconto := A410Arred(nPrcLista*aCols[nX][nQtdVen],"D2_DESCON")-nValMerc
					nDesconto := IIf(nDesconto==0,aCols[nX][nValDes],nDesconto)
					nDesconto := Max(0,nDesconto)
					nPrcLista += nAcresFin

					//Para os outros paises, este tratamento e feito no programas que calculam os impostos.
					If cPaisLoc=="BRA" .or. lDescSai
						nValMerc  += nDesconto
					Endif

					//Agrega os itens para a funcao fiscal
					MaFisAdd((aCols[nX][nCodPro]),;   	// 1-Codigo do Produto ( Obrigatorio )
					(aCols[nX][nTes]),;	   			// 2-Codigo do TES ( Opcional )
					(aCols[nX][nQtdVen]),;    			// 3-Quantidade ( Obrigatorio )
					nPrcLista,;		   					// 4-Preco Unitario ( Obrigatorio )
					nDesconto,;    						// 5-Valor do Desconto ( Opcional )
					"",;	   		   					// 6-Numero da NF Original ( Devolucao/Benef )
					"",;								// 7-Serie da NF Original ( Devolucao/Benef )
					0,;				   					// 8-RecNo da NF Original no arq SD1/SD2
					0,;				   					// 9-Valor do Frete do Item ( Opcional )
					0,;									// 10-Valor da Despesa do item ( Opcional )
					0,;				   					// 11-Valor do Seguro do item ( Opcional )
					0,;				   					// 12-Valor do Frete Autonomo ( Opcional )
					nValMerc,;							// 13-Valor da Mercadoria ( Obrigatorio )
					0)				   					// 14-Valor da Embalagem ( Opiconal )

					SB1->(dbSetOrder(1))
					If SB1->(MsSeek(cFilSB1+aCols[nX][nCodPro]))
						nQtdPeso := aCols[nX][nQtdVen]*SB1->B1_PESO
					Endif
					//Atribui impostos
					nAliqs := (MafisRet(nX,"IT_ALIQICM")/100) + (MafisRet(nX,"IT_ALIQCOF")/100) + (MafisRet(nX,"IT_ALIQPIS")/100)
					aCols[nX][nValImp] := aCols[nX][nPrcVen] / (1-nAliqs)
					aCols[nX][nTotImp] := aCols[nX][nValImp] * aCols[nX][nQtdVen]
					//oMdlADZ1:GoLine( nX )
					//oMdlADZ1:SetValue('ADZ_VLRIMP',aCols[nX][nValImp])
					oMdlADZ1:SetValue('ADZ_TOTIMP',aCols[nX][nTotImp])

					//
					/*
					//Altera peso para calcular frete
					MaFisAlt("IT_PESO",nQtdPeso,nItem)
					MaFisAlt("IT_PRCUNI",nPrcLista,nItem)
					MaFisAlt("IT_VALMERC",nValMerc,nItem)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tratamento efetuado para atender ao calculo  ³
					//³do FCI.									    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					N := nX		//Incialização manual da variável N para verificar o aCols
					cF600Cla := CodSitTri()
					MaFisAlt("IT_CLASFIS", cF600Cla,nX)	*/
					N := nX
				EndIf

				dbSelectArea("ADZ")
				dbSkip()
			Next nX

		Next nY

		oMdlADZ1:GoLine( 1 )
		/*
		//Monta a tela de exibicao dos valores fiscais
		DEFINE MSDIALOG oDlg TITLE OemToAnsi("Planilha Financeira") FROM 09,00 TO 28,80 //"Planilha Financeira"
		oFolder := TFolder():New(001,001,aTitles,{"HEADER"},oDlg,,,, .T., .F.,315,140)

		//Folder 1
		MaFisRodape(1,oFolder:aDialogs[1],,{005,001,310,60},Nil,.T.)

		@ 070,005 SAY RetTitle("F2_FRETE")		SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
		@ 070,105 SAY RetTitle("F2_SEGURO")		SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
		@ 070,205 SAY RetTitle("F2_DESCONT")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
		@ 085,005 SAY RetTitle("F2_FRETAUT")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
		@ 085,105 SAY RetTitle("F2_DESPESA")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
		@ 085,205 SAY RetTitle("F2_VALFAT")		SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
		@ 070,050 MSGET MaFisRet(,"NF_FRETE")		PICTURE PesqPict("SF2","F2_FRETE",16,2)		SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
		@ 070,150 MSGET MaFisRet(,"NF_SEGURO")  	PICTURE PesqPict("SF2","F2_SEGURO",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
		@ 070,250 MSGET MaFisRet(,"NF_DESCONTO")	PICTURE PesqPict("SF2","F2_DESCONTO",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
		@ 085,050 MSGET MaFisRet(,"NF_AUTONOMO")	PICTURE PesqPict("SF2","F2_FRETAUT",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
		@ 085,150 MSGET MaFisRet(,"NF_DESPESA")		PICTURE PesqPict("SF2","F2_DESPESA",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
		@ 085,250 MSGET MaFisRet(,"NF_BASEDUP")		PICTURE PesqPict("SF2","F2_VALFAT",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
		@ 105,005 TO 106,310 PIXEL OF oFolder:aDialogs[1]
		@ 110,005 SAY OemToAnsi("Total da Nota")   SIZE 40,10 PIXEL OF oFolder:aDialogs[1] //"Total da Nota"
		@ 110,050 MSGET MaFisRet(,"NF_TOTAL")      PICTURE PesqPict("SF2","F2_VALBRUT",16,2) 	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
		@ 110,270 BUTTON OemToAnsi('Sair')			SIZE 040,11 FONT oFolder:aDialogs[1]:oFont ACTION oDlg:End() OF oFolder:aDialogs[1] PIXEL	//"Sair"

		ACTIVATE MSDIALOG oDlg CENTERED
		nVlrTotal :=  MaFisRet(,"NF_TOTAL")
		MaFisEnd()
		MaFisRestore()

		N := nBkp

		RestArea(aAreaADZ)
		RestArea(aAreaSA1)
		RestArea(aArea)

		Return nVlrTotal*/
		Return

		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | RetGrpUsr  | Autor: Samuel Schneider | | Data |01/03/19    |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | RetGrpUsr - Retorna grupo de aprovadores			 	   |||
		|||			  |						   					   				   |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|   														   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 							 			   				   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	User Function RetGrpUsr(_cUser)
		Local aGrp as Array
		aGrp := {}

		cASAL    := GetNextAlias()

		cQry := " SELECT SAL.AL_COD AS GRUPO "
		cQry += " FROM "+ RETSQLNAME("SAL") +" SAL "
		cQry += " WHERE SAL.AL_USER ="+PADR(_cUser,TAMSX3("AL_USER")[1],'')+" "
		cQry += " AND D_E_L_E_T_ <> '*' "

		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQry),cASAL, .T., .T. )

		dbSelectArea(cASAL)
		dbGoTop()
		do While (cASAL)->(!Eof())
			aadd(aGrp,{(cASAL)->GRUPO})
			(cASAL)->(dbSkip())
		EndDo
		(cASAL)->(dbCloseArea())


		Return aGrp

		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | VLDGRUPOPROD  | Autor: Samuel Schneider | | Data |01/03/19 |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | VLDGRUPOPROD - Valida se produto esta na familia material  |||
		|||			  |	vinculada ao exema   					   				   |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|   														   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 							 			   				   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	User Function VLDGRUPOPROD(cCod,cMdlForm)

		Local cGrupo  as character
		Local lRet    as Logical
		Local cMsg1   as character
		Local cMsg2   as character
		Local cMsg3   as character
		Local cExame  as character
		Local aArea   as Array
		Local oModel  as Object
		Local oMdlAtu as Object

		default cCod     := ""
		default cMdlForm := ""

		oModel := FwModelActive()
		aArea  := GetArea()
		cGrupo := Posicione('SB1',1,xFilial('SB1')+cCod,'B1_FAMMAT')
		lRet   := .F.
		cMsg1  := "Familia Material não vinculada a esse produto."
		cMsg2  := "Familia Material do produto não vinculada ao exame informado."
		cMsg3  := "VAZIO - Erro ao validar Grupo do Produto"


		If !Empty(cMdlForm)
			oMdlAtu := oModel:GetModel(cMdlForm)
			cExame := oMdlAtu:GetValue("ZE3_CODEXA")
		EndIf

		If !Empty(cExame) .and. !Empty(cCod)

			if !Empty(cGrupo)
				dbSelectArea("ZE2")
				dbSetOrder(1)
				if dbSeek(xFilial('ZE2')+PADR(cExame,TAMSX3('ZE2_CODIGO')[1],'')+PADR(cGrupo,TAMSX3('ZE2_CODFAM')[1],''))
					lRet := .T.
				Else
					Help(NIL ,NIL, 'FAM.MATERIAL',NIL , cMsg2, 1, 0, NIL, NIL, NIL, NIL, NIL, {"Avalie o cadastro de exames"})
				EndIf
			Else
				Help(NIL ,NIL, 'FAM.MATERIAL',NIL , cMsg1, 1, 0, NIL, NIL, NIL, NIL, NIL, {"Avalie o cadastro do Produto"})
			EndIf
		Else
			Help(NIL ,NIL,'VAZIO',NIL , cMsg3, 1, 0, NIL, NIL, NIL, NIL, NIL, {"Erro de validação"})
		EndIf

		RestArea(aArea)

		Return lRet
		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | RetValCrv  | Autor: Samuel Schneider | | Data |01/03/19    |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | RetValCrv - Retorna vetor com infos da curva de produto    |||
		|||			  |						  					   				   |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|   														   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 							 			   				   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	User Function RetValCrv(cCod,nPerCrv,cCurva,nCusto,nCrvCli,aCurva)

		Local nPos   as Numeric

		default  cCod    := ""
		default  nPerCrv := 0
		default  cCurva  := 0
		default  nCusto  := 0
		default  aCurva  := {}

		aCurva := U_ProdCurva(cCod)
		nPos   :=  aScan(aCurva,{|x| x[1]})

		If nPos > 0
			nPerCrv := aCurva[nPos,5]
			cCurva  := aCurva[nPos,2]
		EndIf

		nCusto :=  U_PrecStd(cCod)
		nCusto :=  nCusto/(1-nCrvCli)   //DIVIDIR POR 100
		nCusto :=  nCusto / (1-nPerCrv) //DIVIDIR POR 100

		//FALTA IMPOSTOS

		Return

		//-------------------------------------------------------------------
		/*/{Protheus.doc} UltimaCompra()
		description
		@author  Samuel Schneider
		@since   09/05/19
		@version 1.0
		/*/
		//-------------------------------------------------------------------

	User Function UltimaCompra(cProd)

		Local cQry  as character
		Local aRet  as Array
		Local cASD1 as character

		default cProd := ""
		cQry  := ""
		cASD1 := GetNextAlias()
		aRet  := {}

		If !Empty(cProd)
			cQry := " SELECT TOP 1 D1_TES,D1_CUSTO,D1_DTDIGIT FROM "+RETSQLNAME("SD1")+" SD1 "
			cQry += " WHERE SD1.D_E_L_E_T_ <> '*' "
			cQry += " AND SD1.D1_FILIAL ='"+xFilial("SD1")+"' "
			cQry += " AND SD1.D1_COD = '"+PADR(cProd,TAMSX3('D1_COD')[1],'')+"' "
			cQry += " AND SD1.D1_DTDIGIT = (SELECT "
			cQry += "                       	MAX(D1_DTDIGIT) "
			cQry += "                       FROM "
			cQry += " 						    "+RETSQLNAME("SD1")+" SD1S "
			cQry += " 						WHERE "
			cQry += " 						    SD1S.D_E_L_E_T_ <> '*' "
			cQry += " 						    AND SD1S.D1_FILIAL = '"+xFilial("SD1")+"' "
			cQry += " 						    AND SD1S.D1_COD = SD1.D1_COD) "

			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQry),cASD1, .T., .T. )

			dbSelectArea(cASD1)
			dbGoTop()
			//do While (cASD1)->(!Eof())
			If (cASD1)->(!Eof())
				aadd(aRet,(cASD1)->D1_TES)
				aadd(aRet,(cASD1)->D1_CUSTO)
				aadd(aRet,STOD((cASD1)->D1_DTDIGIT))
				//(cASD1)->(dbSkip())
				//EndDo
			EndIf
			(cASD1)->(dbCloseArea())

		EndIf

		If empty(aRet)
			aRet  := {'',0,''}
		EndIf

		Return aRet


		//-------------------------------------------------------------------
		/*/{Protheus.doc} UltimaVenda()
		description
		@author  Samuel Schneider
		@since   09/05/19
		@version 1.0
		/*/
		//-------------------------------------------------------------------

	User Function UltimaVenda(cProd)

		Local cQry  as character
		Local aRet  as Array
		Local cASD2 as character

		default cProd := ""
		cQry  := ""
		cASD2 := GetNextAlias()
		aRet  := {}

		If !Empty(cProd)
			cQry := " SELECT TOP 1 D2_TES FROM "+RETSQLNAME("SD2")+" SD2 "
			cQry += " WHERE SD2.D_E_L_E_T_ <> '*' "
			cQry += " AND SD2.D2_FILIAL ='"+xFilial("SD2")+"' "
			cQry += " AND SD2.D2_COD = '"+PADR(cProd,TAMSX3('D2_COD')[1],'')+"' "
			cQry += " AND SD2.D2_EMISSAO = (SELECT "
			cQry += "                       	MAX(D2_EMISSAO) "
			cQry += "                       FROM "
			cQry += " 						    "+RETSQLNAME("SD2")+" SD2S "
			cQry += " 						WHERE "
			cQry += " 						    SD2S.D_E_L_E_T_ <> '*' "
			cQry += " 						    AND SD2S.D2_FILIAL = '"+xFilial("SD2")+"' "
			cQry += " 						    AND SD2S.D2_COD = SD2.D2_COD) "
			cQry += " ORDER BY R_E_C_N_O_ DESC "

			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQry),cASD2, .T., .T. )

			dbSelectArea(cASD2)
			dbGoTop()
			do While (cASD2)->(!Eof())
				aadd(aRet,(cASD2)->D2_TES)
				(cASD2)->(dbSkip())
			EndDo
			(cASD2)->(dbCloseArea())

		EndIf

		Return aRet

		//-------------------------------------------------------------------
		/*/{Protheus.doc} function
		description
		@author  author
		@since   date
		@version version
		/*/
		//-------------------------------------------------------------------

	User Function RetImps(cCodFor,cLojFor,cCodProd,nPrecCom,lCliFor)

		Local aRet    as Array
		Local aRetUlt as Array
		Local aTitles as Array
		Local oDlg    as Object
		Local nAliqIcms   as numeric
		Local nAliqPis    as numeric
		Local nAliqCof as numeric
		Local nAliqIpi    as numeric
		Local nVlrLiq     as Numeric

		default lCliFor := .F.
		aAreaSA1	 := SA1->(GetArea())
		aAreaADZ     := ADZ->(GetArea())
		aArea		 := GetArea()
		nAliqIcms   := 0
		nAliqPis    := 0
		nAliqCof    := 0
		nAliqIpi    := 0
		nVlrLiq     := 0

		oDlg := Nil
		aTitles := {'Impostos'}
		aRet    := {}
		aRetUlt := {}

		If lCliFor

			dbSelectArea("SA1")
			dbSetOrder(1)

			MsSeek(xFilial("SA1")+cCodFor+cLojFor)

			aRetUlt := u_UltimaVenda(cCodProd)

		Else

			dbSelectArea("SA2")
			dbSetOrder(1)

			MsSeek(xFilial("SA2")+cCodFor+cLojFor)

			aRetUlt := u_UltimaCompra(cCodProd)

		EndIf

		If !Empty(aRetUlt)
			cTes := aRetUlt[1] //TES USADA NA ULTIMA COMPRA DO PRODUTO.
			//Inicializa a funcao fiscal
			MaFisSave()
			MaFisEnd()

			MaFisIni(cCodFor,; 				// 1-Codigo Fornecedor
			cLojFor,; 				// 2-Loja Fornecedor
			IIF(!lCliFor,"F","C"),; // 3-F:Fornecedor
			"N",; 					// 4-Tipo da NF
			Nil,;
				Nil,;
				Nil,;
				Nil,;
				Nil,;
				IIF(!lCliFor,"MATA120","MATA410"),; // 10-Nome da rotina que esta utilizando a funcao
			Nil,;
				Nil,;
				'')

			SB1->(dbSetOrder(1))
			If SB1->(MsSeek(xFilial("SB1")+cCodProd))
				nQtdPeso := 1 * SB1->B1_PESO
			EndIf

			SB2->(dbSetOrder(1))
			SB2->(MsSeek(xFilial("SB2")+SB1->B1_COD+SB1->B1_LOCPAD))
			SF4->(dbSetOrder(1))
			SF4->(MsSeek(xFilial("SF4")+SB1->B1_TE))

			//Calcula o preco de lista
			nPrcLista := nPrecCom
			nValMerc  := nPrecCom * 1
			nQtdPeso  := 0

			If ( nPrcLista == 0 )
				nPrcLista := A410Arred(nValMerc/1,"AIA_PRCCOM")
			EndIf

			nAcresFin := A410Arred(nPrcLista*SE4->E4_ACRSFIN/100,"D2_PRCVEN")
			nValMerc  += A410Arred(nAcresFin*1,"D2_TOTAL")
			nDesconto := A410Arred(nPrcLista*1,"D2_DESCON")-nValMerc
			nDesconto := IIf(nDesconto==0,0,nDesconto)
			nDesconto := Max(0,nDesconto)
			nPrcLista += nAcresFin

			//Para os outros paises, este tratamento e feito no programas que calculam os impostos.
			//Agrega os itens para a funcao fiscal
			MaFisAdd(SB1->B1_COD,;   	                    // 1-Codigo do Produto ( Obrigatorio )
			cTes,;	   	// 2-Codigo do TES ( Opcional )
			1,;    			                        // 3-Quantidade ( Obrigatorio )
			nPrcLista,;		                        // 4-Preco Unitario ( Obrigatorio )
			nDesconto,;    	                        // 5-Valor do Desconto ( Opcional )
			"",;	   		   	                    // 6-Numero da NF Original ( Devolucao/Benef )
			"",;				                    // 7-Serie da NF Original ( Devolucao/Benef )
			0,;				                        // 8-RecNo da NF Original no arq SD1/SD2
			0,;				// 9-Valor do Frete do Item ( Opcional )
			0,;				// 10-Valor da Despesa do item ( Opcional )
			0,;				// 11-Valor do Seguro do item ( Opcional )
			0,;				// 12-Valor do Frete Autonomo ( Opcional )
			nValMerc,;			// 13-Valor da Mercadoria ( Obrigatorio )
			0)					// 14-Valor da Embalagem ( Opiconal )

			nQtdPeso := 1 * SB1->B1_PESO


			If !lCliFor
				DEFINE MSDIALOG oDlg TITLE OemToAnsi('Planilha Financeira') FROM 09,00 TO 28,80 //"Planilha Financeira"
				oFolder := TFolder():New(001,001,aTitles,{"HEADER"},oDlg,,,, .T., .F.,315,140)

				oImpos := MaFisRodape(1,oFolder:aDialogs[1],,{005,001,310,60},Nil,.F.)

				If Len(oImpos:aArray) > 0

					For a := 1 To Len(oImpos:aArray)
						If oImpos:aArray[a][4] > 0
							If  oImpos:aArray[a][1] $ 'ICM/IPI/PS2/CF2'
								aadd(aRet,{oImpos:aArray[a][1],oImpos:aArray[a][4]})
							EndIf
						EndIf
					Next a

				EndIf
			Else
				aadd(aRet,MafisRet(,"IT_ALIQICM"))
				aadd(aRet,MafisRet(,"IT_ALIQPIS"))
				aadd(aRet,MafisRet(,"IT_ALIQCOF"))
			EndIf

			MaFisEnd()
			MaFisRestore()


			If Len(aRet) > 0 .and. !lCliFor

				aEval(aRet,{|x| IF(x[1] == 'ICM', nAliqIcms := x[2], .F.)})
				aEval(aRet,{|x| IF(x[1] == 'PS2', nAliqPis  := x[2], .F.)})
				aEval(aRet,{|x| IF(x[1] == 'CF2', nAliqCof  := x[2], .F.)})
				aEval(aRet,{|x| IF(x[1] == 'IPI', nAliqIpi  := x[2], .F.)})

				nVlrLiq := CalcLiq(nAliqIcms,nAliqPis,nAliqCof,nAliqIpi,nPrecCom)
			EndIf

		EndIf

		If empty(aRet)
			aRet := {}

			aadd(aRet,nAliqIcms)
			aadd(aRet,nAliqPis)
			aadd(aRet,nAliqCof)
			aadd(aRet,nAliqIpi)
			aadd(aRet,nVlrLiq)
		EndIf

		RestArea(aAreaADZ)
		RestArea(aAreaSA1)
		RestArea(aArea)


		Return aRet
		//-------------------------------------------------------------------
		/*/{Protheus.doc} function
		description
		@author  author
		@since   date
		@version version
		/*/
		//-------------------------------------------------------------------
	Static Function CalcLiq(nAliqIcms,nAliqPis,nAliqCof,nAliqIpi,nPrecCom)
		Local nVlrLiq    := 0
		Local nVlrSemIpi := 0
		Local nVlrAlt    := 0

		Local nVlrIcms   := nAliqIcms/100
		Local nPercPis   := nAliqPis/100
		Local nPercCof   := nAliqCof/100
		Local nPerIpi    := nAliqIpi/100

		//CALCULO MANUAL
		If nPerIpi > 0
			nVlrSemIpi := nPrecCom * (1-nPerIpi)
			nVlrAlt    := nVlrSemIpi * (1-nVlrIcms-nPercPis-nPercCof)
			nVlrLiq :=  nVlrAlt+(nPrecCom-nVlrSemIpi)
		Else
			nVlrLiq :=  nPrecCom * (1-nVlrIcms-nPercPis-nPercCof)
		EndIf

		Return(nVlrLiq)

		//-------------------------------------------------------------------
		/*/{Protheus.doc} AttrImp
		Atribui impostos ao valor do produto passado por parametro
		@author  Samuel Schneider
		@since   05/06/19
		@version 1.0
		/*/
		//-------------------------------------------------------------------

	User Function AttrImp(nCusto,aImps)

		Local nAliqIcms   as Numeric
		Local nAliqPis    as Numeric
		Local nAliqCofins as Numeric
		Local nAliqIpi    as Numeric


		nAliqIcms   := 0
		nAliqPis    := 0
		nAliqCofins := 0
		nAliqIpi    := 0

		If !Empty(aImps)
			nAliqIcms   := aImps[1]/100
			nAliqPis    := aImps[2]/100
			nAliqCofins := aImps[3]/100
			nAliqIpi    := aImps[4]/100
		EndIf

		nCusto := nCusto / (1-nAliqIcms)
		nCusto := nCusto / (1-nAliqPis)
		nCusto := nCusto / (1-nAliqCofins)
		nCusto := nCusto / (1-nAliqIpi)

		Return nCusto

		//-------------------------------------------------------------------
		/*/{Protheus.doc} ValidOport(oModel)
		Valida de oportunidade contem propostas bloqueadas aguardando liber.
		@author  Samuel Schneider
		@since   24/05/19
		@version 1.0
		/*/
		//-------------------------------------------------------------------
	User Function ValidOport(oModel,lDel)

		Local lRet    as Logical
		Local nOport  as Character
		Local nRevisa as Character
		Local cFilAD1 as Character
		Local aAD1    as Array

		default oModel  := Nil
		default lDel    := .F.

		aAD1     := AD1->(GetArea())
		lRet     := .T.

		If !lDel
			cFilAD1  := oModel:GetModel("AD1MASTER"):GetValue("AD1_FILIAL")
			nOport   := oModel:GetModel("AD1MASTER"):GetValue("AD1_NROPOR")
			nRevisa  := oModel:GetModel("AD1MASTER"):GetValue("AD1_REVISA")
		Else
			cFilAD1  := AD1->AD1_FILIAL
			nOport   := AD1->AD1_NROPOR
			nRevisa  := AD1->AD1_REVISA
		EndIf


		dbSelectArea('ADY')
		dbSetOrder(2)
		If dbSeek(xFilial('ADY')+nOport+nRevisa)
			do While ADY->(!Eof()) .and. cFilAD1+nOport+nRevisa == xFilial('ADY')+ADY->ADY_OPORTU+ADY->ADY_REVISA
				If ADY->ADY_BLOPRI == 'B'

					lRet := .F.
					cMsg := 'Proposta bloqueada.' + CRLF
					cMsg += 'Oportunidade não pode ser alterada ou excluida existem propostas não liberadas' + CRLF
					Help(NIL ,NIL, 'B L O Q U E I O',NIL , cMsg, 1, 0, NIL, NIL, NIL, NIL, NIL, {"Contate o setor Responsavel ou aguarde a liberação da Proposta"})

					Exit

				EndIf

				ADY->(dbSkip())
			EndDo
		EndIf

		RestArea(aAD1)

		Return lRet

		//-------------------------------------------------------------------
		/*/{Protheus.doc} VALIDKM
		apartir do estodo e municipio do cliente rerotna qtd km
		@author  Samuel Schneider
		@since   04/06/19
		@version 1.0
		/*/
		//-------------------------------------------------------------------
	User Function ValidKM(cEST,cCodMun)

		Local aRet as Array
		aRet  := {}

		dbSelectArea('ZE7')
		dbSetOrder(1)
		if dbSeek(xFilial('ZE7')+PADR(cEST,TAMSX3('A1_EST')[1],'')+PADR(cCodMun,TAMSX3('A1_COD_MUN')[1],''))
			aadd(aRet,ZE7->ZE7_QTDAKM)
		endIf

		iF Empty(aRet)
			aRet := {0}
		endIf


		Return aRet

User Function xViewPropst(oModel)

	local aArea := GetArea('ZP1')

	
	cProspota := oModel:GetModel("ADYMASTER"):GetValue("ADY_PROPOS")
	cRevisao  := oModel:GetModel("ADYMASTER"):GetValue("ADY_PREVIS")
	cModali   := oModel:GetModel("ADYMASTER"):GetValue("ADY_MODALI")

	dbSelectArea('ZP1')
	dbSetOrder(3)
	
	If  dbSeek(xFilial('ZP1')+cProspota+cRevisao+cModali)	
		LjMsgRun('Carregando Interface','Aguarde',{|| FwExecView('', "VIEWDEF.SULA022", MODEL_OPERATION_VIEW) })
	endIf

	RestArea(aArea)
	aSize( aArea, 0 )

Return (.T.)