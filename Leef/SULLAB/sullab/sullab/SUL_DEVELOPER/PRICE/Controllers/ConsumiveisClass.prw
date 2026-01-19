#INCLUDE "TOTVS.CH"
#INCLUDE "MSOBJECT.CH"
#INCLUDE "PRICING.CH"

#DEFINE POS_ARRAY_CONSUMIVEL 10

CLASS CONSUMIVEIS FROM DAO

	DATA cTable    AS STRING
	DATA aCampos   AS ARRAY
	DATA cAliasCon AS STRING
	DATA aConsumi  AS ARRAY
	DATA aCrvCli   AS ARRAY
	DATA aItens    AS ARRAY

	DATA cSelect  AS STRING
	DATA cFrom	  AS STRING
	DATA cJoin	  AS STRING
	DATA cWhere   AS STRING
	DATA cOrder   AS STRING

	METHOD new() CONSTRUCTOR
	METHOD getConsumiveis()
	METHOD retFormatCons()

ENDCLASS

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | new  | Autor: Samuel Schneider ||Data |12/03/19    		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | new - Construtor da classe 						   		   |||
|||			  | 												   		   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/
METHOD new(cCliente) CLASS CONSUMIVEIS

	::cSelect  := ""
	::cFrom	   := ""
	::cJoin	   := ""
	::cWhere   := ""
	::cOrder   := ""
	::cTable    := " "+ RetSqlName("ZE3") +" ZE3 "
	::aCampos   := {"ZE3_CODEQP","ZE3_DESEQP","ZE3_CODEXA"}
	::aCrvCli   := {}
	::aItens    := {}
	::cAliasCon := ""
	::aConsumi  := {}


	If !Empty(cCliente)
		dbSelectArea("SA1")
		dbSetOrder(1)
		If dbSeek(xFilial("SA1")+cCliente)
			::aCrvCli :=  U_RetCliCurva(cCliente)
		EndIf
	EndIf


	RETURN
	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | new  | Autor: Samuel Schneider ||Data |12/03/19    		   |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | new - Construtor da classe 						   		   |||
	|||			  | 												   		   |||
	|||-----------+------------------------------------------------------------|||
	||| Sintaxe   |                                                            |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|															   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 											 			   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/
METHOD getConsumiveis(aExames,cEqp) CLASS CONSUMIVEIS

	Local oGreen 	as Object
	Local nX 		as Numeric
	Local nY 		as Numeric
	Local nZ        as Numeric
	Local cEqp 		as Character
	Local nRotMes 	as Numeric
	Local  nPerCrv 	as Numeric
	Local  nCusto  	as Numeric
	Local nCrvCli   as Numeric
	Local nCustImp  as Numeric
	Local cCurva   	as Character
	Local cTipo     as Character
	Local aDados    as Array
	Local cExames   as Character
	Local aCurva    as Array


	default cEqp := ""

	::cSelect  := ""
	::aConsumi := {}

	nX := 0
	nY := 0
	nZ := 0
	nRotMes  := 0
	nCusto   := 0
	nPerCrv  := 0
	nCrvCli  := 0
	cTipo    := ""
	cCurva   := ""
	oGreen   := U_RetResourceObj("BR_VERDE")
	aDados   := {}
	cExames  := ""
	aCurva   := {}
	nCustImp := 0

	//Formata array de exames selecionados em FORMATIN para a Query
	//Pego apenas os selecionados

	aEval(aExames,{|x| IIF(x[1],aAdd(aDados,{x[3]}),0 )})

	If Len(aDados) > 0
		For nZ := 1 To Len(aDados)

			cExames += ArrTokStr(aDados[nZ])+"|"

		Next nZ

		cExames  := FormatIN(SubStr(cExames,1,Len(cExames)-1),'|')

		If !Empty(::aCrvCli)
			aEval(::aCrvCli,{|x| IIF(x[1],nCrvCli := x[5],0)})
		EndIf

		For nX := 1 To Len(::aCampos)
			::cSelect   += "ZE3."+::aCampos[nX]+','
		Next nX

		::cSelect :=  SubStr(::cSelect,1,Len(::cSelect)-1)
		::cFrom   := ::cTable
		::cJoin   := ""
		::cWhere  := " ZE3.ZE3_FILIAL = '"+xFilial("ZE3")+"' "

		::cWhere  += " AND ZE3.ZE3_CODEXA IN "+ cExames + " "
		If !Empty(cEqp)
			::cWhere  += " AND ZE3.ZE3_CODEQP = '"+ cEqp +"' "
		EndIf
		::cWhere  += " AND ZE3.D_E_L_E_T_ <> '*' "
		::cOrder  := " ZE3.ZE3_CODEQP"

		::cAliasCon := GetNextAlias()
		_Super:Setters(::cAliasCon,::cSelect,::cFrom,::cJoin,::cWhere,::cOrder)
		_Super:SelectData()

		dbSelectArea(::cAliasCon )
		dbGoTop()
		do While (::cAliasCon )->(!Eof())

			cEqp:= Posicione("SZA",1,xFilial("SZA")+(::cAliasCon)->ZE3_CODEQP,"ZA_CODEQP")
			aEval(aExames,{|x| IIF(x[3] == (::cAliasCon)->ZE3_CODEXA,nRotMes := x[5],0)})


			u_RetValCrv((::cAliasCon)->ZE3_CODEQP,@nPerCrv,@cCurva,@nCusto,nCrvCli,@aCurva)

			aAdd(::aConsumi,{(::cAliasCon)->ZE3_CODEQP,;
				ALLTRIM((::cAliasCon)->ZE3_DESEQP),;
				(::cAliasCon)->ZE3_CODEXA,;
				U_PrecStd(cEqp),;
				1,;
				nRotMes,;
				nPerCrv,;
				cCurva,;
				nCusto})

			(::cAliasCon )->(dbSkip())

		EndDo

		(::cAliasCon)->(dbCloseArea())

		dbSelectArea("SB1")
		dbSetOrder(1)

		dbSelectArea("ZE4")
		dbSetOrder(1)

		For    nY := 1 To Len(::aConsumi)
			If ZE4->(dbSeek(xFilial("ZE4")+::aConsumi[nY,1]+::aConsumi[nY,3]))
				aadd(::aConsumi[nY],{}) //Adiciono a Posicao 10 sera o array com os consumiveis do Equipamento
				do While ZE4->(!Eof()) .AND. ZE4->ZE4_CODEQP+ZE4->ZE4_CODEXA == ::aConsumi[nY,1]+::aConsumi[nY,3]

					//RETORNA [CURVA | PERCE | E VALOR DO PRODOUTO COM MARGEM]
					nPerCrv := nCusto:= 0
					cCurva  := ""
					aCurva  := {}
					lFaz    := .T. 

					//If ZE4->ZE4_TIPO = '1'
						u_RetValCrv(ZE4->ZE4_CONSUM,@nPerCrv,@cCurva,@nCusto,nCrvCli,@aCurva)
					//Else
					//	nCusto := U_PrecStd(ZE4->ZE4_CONSUM)
					//EndIf

					do Case
					case ZE4->ZE4_TIPO == "1"
						cTipo := "REAJENTE"
					case ZE4->ZE4_TIPO == "2"
						cTipo := "CALIBRADOR"
					case ZE4->ZE4_TIPO == "3"
						cTipo := "CONTROLE"
					case ZE4->ZE4_TIPO == "4"
						cTipo := "OUTROS"
					endCase

					//APLICA IMPOSTO NO PRODUTO
					//nCustImp :=	U_AttrImp(nCusto,U_RetImps(M->ADY_CODIGO,M->ADY_LOJA,ZE4->ZE4_CONSUM,nCusto,.T.))


					If  ALLTRIM(cTipo) $ 'CALIBRADOR|CONTROLE|OUTROS'
						nQuant := IIF(ZE4->ZE4_RENDIM > 0,ZE4->ZE4_RENDIM,1)
					else
						nQuant := IIF(ZE4->ZE4_RENDIM > 0,(::aConsumi[nY,6]/ZE4->ZE4_RENDIM),::aConsumi[nY,6]/1)	
					endIf

					If cTipo $ 'CALIBRADOR|CONTROLE|OUTROS'
						If Len(::aConsumi) > 1
							for a := 1 To len(::aConsumi)
								if Len(::aConsumi[a]) > 9 
									if aScan(::aConsumi[a,POS_ARRAY_CONSUMIVEL],{|x| x[1] == ZE4->ZE4_CONSUM }) > 0
										lFaz := .F.
										Exit
									endif
								endIf
							next a
						EndIf
					EndIf

					if lFaz

						aAdd(::aConsumi[nY,POS_ARRAY_CONSUMIVEL],{  ZE4->ZE4_CONSUM,;
																	ALLTRIM(ZE4->ZE4_DESCON),;
																	cTipo,;
																	nQuant,;
																	ZE4->ZE4_CODEQP,;
																	ZE4->ZE4_CODEXA,;
																	IIF(nCusto > 0, nCusto,1),;
																	nPerCrv,;
																	cCurva,;
																	U_PrecStd(ZE4->ZE4_CONSUM),;
																	IIF(ZE4->ZE4_RENDIM > 0 ,ZE4->ZE4_RENDIM,1),;
																	aCurva,;
																	'',;
																	nCustImp})

					endIf

					ZE4->(dbSkip())
				endDo
			EndIf
			dbSelectArea("ZE4")
			dbCloseArea()
		Next nY
	EndIf

	RETURN ::aConsumi

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | new  | Autor: Samuel Schneider ||Data |12/03/19    		   |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | new - Construtor da classe 						   		   |||
	|||			  | 												   		   |||
	|||-----------+------------------------------------------------------------|||
	||| Sintaxe   |                                                            |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|															   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 											 			   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/
METHOD retFormatCons(aConsumiveis) CLASS CONSUMIVEIS

	Local nX as Numeric
	Local nY as Numeric

	nY 		 := 0
	nX 		 := 0
	::aItens :={}
	aProds   := {}

	If !Empty(aConsumiveis)
		For nX := 1 To Len(aConsumiveis)
			If Valtype(aConsumiveis[nX,POS_ARRAY_CONSUMIVEL]) ==  'A'
				For nY := 1 To Len(aConsumiveis[nX,POS_ARRAY_CONSUMIVEL])
					aAdd(::aItens,{aConsumiveis[nX,1],; 	 	//[1]
						aConsumiveis[nX,2],;	   					//[2]
						aConsumiveis[nX,10,nY,3],;					//[3]
						aConsumiveis[nX,10,nY,1],;  				//[4]
						aConsumiveis[nX,10,nY,2],; 					//[5]
						aConsumiveis[nX,10,nY,6],;					//[6]
						aConsumiveis[nX,10,nY,4],;					//[7]
						aConsumiveis[nX,10,nY,7],;					//[8]
						0,; 										//[9]
						aConsumiveis[nX,10,nY,4] * aConsumiveis[nX,10,nY,7],;//[10]
						0,;							//[11]
						aConsumiveis[nX,10,nY,11],;	//[12]
						aConsumiveis[nX,6],;		//[13]
						aConsumiveis[nX,10,nY,8],;	//[14]
						aConsumiveis[nX,10,nY,9],;	//[15]
						aConsumiveis[nX,10,nY,10],;	//[16]
						0,;							//[17]
						0,;							//[18]
						0,;							//[19]
						0,;							//[20]
						aConsumiveis[nX,10,nY,7],;  //[21]
						aConsumiveis[nX,10,nY,4] * aConsumiveis[nX,10,nY,7],;//[22]
						aConsumiveis[nX,7],; //[23]
						aConsumiveis[nX,8],; //[24]
						aConsumiveis[nX,9],; //[25]
						aConsumiveis[nX,4],; //[26]
						aConsumiveis[nX,10,nY,12],;  //[27]
						aConsumiveis[nX,10,nY,13],;  //[28]
						aConsumiveis[nX,10,nY,14],;  //[29]
						0})  					     //[30]
				Next nY
			EndIf
		Next nX
	EndIf

	RETURN ::aItens




