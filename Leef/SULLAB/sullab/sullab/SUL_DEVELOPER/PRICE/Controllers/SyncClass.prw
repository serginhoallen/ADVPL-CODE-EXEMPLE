#INCLUDE "TOTVS.CH"
#INCLUDE "MSOBJECT.CH"
#INCLUDE "PRICING.CH"
#INCLUDE "FWMVCDEF.CH"

CLASS Sync

	DATA aRetFamilia     AS ARRAY
	DATA aRetExames      AS ARRAY
	DATA aRetConsumiveis AS ARRAY
	DATA aRetTotais 	 AS ARRAY
	DATA aRetAcessorios  AS ARRAY
	DATA aRetEqps        AS ARRAY
	DATA aSetFamilia 	 AS ARRAY
	DATA aEquipamento    AS ARRAY
	DATA aTotal          AS ARRAY
	DATA aCposObrig      AS ARRAY
	DATA cModalidade     AS STRING

	DATA oSetInstExa    AS OBJECT
	DATA oSetInstCon    AS OBJECT
	DATA oSetInstTot    AS OBJECT
	DATA oSetInstEqp    AS OBJECT
	DATA oMdlPrd        AS OBJECT
	DATA oMdlAce        AS OBJECT

	DATA cEqpSave       AS STRING


	METHOD new()
	METHOD Setters()
	METHOD atuGridFT600()
	METHOD SalvarCalculo()
	METHOD jaCadastrado()
	METHOD LoadCalc()
	METHOD GetFamilias()
	METHOD GetExames()
	METHOD GetConsumiveis()
	METHOD GetTotais()
	METHOD GetEquipamentos()
	METHOD GetAcessorios()

	METHOD SetFamilias()
	METHOD SetExames()
	METHOD SetConsumiveis()
	METHOD SetTotais()
	METHOD SetEquipamentos()
	METHOD SetModali()

	METHOD PrepArray()
	METHOD GravaZP1()
	METHOD GravaZP2()
	METHOD ValidBloq()


EndClass
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | new  | Autor: Samuel Schneider |   | Data |12/03/19   	   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | new -Contrutor da classe Sync						       |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/
METHOD new() CLASS Sync

	::aRetFamilia     := {}
	::aRetExames      := {}
	::aRetConsumiveis := {}
	::aRetTotais      := {}
	::aRetAcessorios  := {}
	::aRetEqps        := {}
	::aSetFamilia 	  := {}
	::aConsumiveis    := {}
	::cEqpSave        := ""
	::aTotal          := {}
	::cModalidade     := ""

	::oSetInstExa    := Nil
	::oSetInstCon    := Nil
	::oSetInstTot    := Nil
	::oSetInstEqp    := Nil

	::aCposObrig   := { "ADY_TABELA", "ADY_TES", "ADY_CONDPG" }

	RETURN

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | atuGridFT600  | Autor: Samuel Schneider | | Data |12/03/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | atuGridFT600 - Atualiza Grid FATA600		  	           |||
	|||-----------+------------------------------------------------------------|||
	||| Sintaxe   |                                                            |||
	|||-----------+------------------------------------------------------------|||
	||| Parametros|															   |||
	|||-----------+------------------------------------------------------------|||
	||| Retorno   | 											 			   |||
	|||-----------+------------------------------------------------------------|||
	|============================================================================|
	|============================================================================|*/
METHOD atuGridFT600(oMdlPrd,oMdlAce,cEqpSave,cOpc) CLASS Sync

	Local nX	       := 0
	Local nY         := 0
	Local lRet	     := .T.
	Local cUM        := ""
	Local aProduct   := {}
	Local aPrdDetail := {}
	Local aAceDetail := {}
	Local aAccessory := {}
	Local nQtdItem   := 0
	Local lSeekLine  := .F.

	If Ft600VdFCpo(::aCposObrig )

		oMdlPrd:SetNoInsertLine( .F. )
		oMdlAce:SetNoInsertLine( .F. )

		If cOpc == MODEL_OPERATION_UPDATE
			FATA600AGR(oMdlPrd)
			FATA600AGR(oMdlAce)
		/*	
		For x := 1 To 2
				If x == 1
					oMdlADZ := oMdlPrd
				Else
					oMdlADZ := oMdlAce
				EndIf

				ADZ->(dbSetOrder(3))
				ADZ->(dbSeek(xFilial("ADZ")+ADY->(ADY_PROPOS+ADY_PREVIS)))

				WHile ADZ->(!Eof()) .AND. ADZ->ADZ_FILIAL == xFilial("ADZ") .AND. ADZ->ADZ_PROPOS == ADY->ADY_PROPOS .AND. ADZ->ADZ_REVISA == ADY->ADY_PREVIS

					If oMdlADZ:SeekLine({{"R_E_C_N_O_" , ADZ->(Recno())}},.F.)
						lDel := .F.
					Else
						lDel := .T.
					EndIf

					//Elimina os registros forçados na deleção da manipulação da grid
					//antes do commit padrão do form, que ajustará a gravação da tabela.
					If lDel
						RecLock("ADZ",.F.)
						dbDelete()
						MsUnLock()
					EndIf
					ADZ->(dbSkip())
				EndDo
			Next x
	        */
		ElseIf cOpc == MODEL_OPERATION_INSERT

			//oMdlPrd:ClearData(.F.)
			//oMdlPrd:InitLine()
			//oMdlPrd:GoLine(1)
			
			//oMdlAce:ClearData(.F.)
			//oMdlAce:InitLine()
			//oMdlAce:GoLine(1)
		    
			For a := 1 To oMdlPrd:Length()
				nLinPos := a
				oMdlPrd:GoLine(nLinPos)
				If !Empty(oMdlPrd:GetValue("ADZ_PRODUT"))
					oMdlPrd:DeleteLine(.T.,.T.)
				EndIf
			Next a

			For a := 1 To oMdlAce:Length()
				nLinPos := a
				oMdlAce:GoLine(nLinPos)
				If !Empty(oMdlAce:GetValue("ADZ_PRODUT"))
					oMdlAce:DeleteLine(.T.,.T.)
				EndIf
			Next a

			oMdlPrd:ClearData(.F.,.F.)
			oMdlPrd:InitLine()
			oMdlAce:ClearData(.F.,.F.)
			oMdlAce:InitLine()
			

		EndIf

			//[1] - C O N S U M I V E I S
			::aConsumiveis := ::aRetConsumiveis

			For nX := 1 To Len(::aConsumiveis)
				If cEqpSave == ::aConsumiveis[nX,CONSUMIVEL_CODEQP]

					cUM  := Posicione("SB1",1,xFilial("SB1")+PADR(::aConsumiveis[nX,CONSUMIVEL_CODCON],TAMSX3("B1_COD")[1],''),'B1_UM')
					aAdd( aProduct ,{"ADZ_ITEM "	, Strzero(nX,TAMSX3("ADZ_ITEM")[1],0)}	)
					aAdd( aProduct ,{"ADZ_PRODUT"	,::aConsumiveis[nX,CONSUMIVEL_CODCON]}	)	//Codigo do produto
					aAdd( aProduct ,{"ADZ_DESCRI"	,::aConsumiveis[nX,CONSUMIVEL_DESCON]}	)	//Descricao
					aAdd( aProduct ,{"ADZ_UM"		,cUM         }	)			//Unidade de medida
					aAdd( aProduct ,{"ADZ_QTDVEN"	,Round(::aConsumiveis[nX,CONSUMIVEL_QTDA], GetSX3Cache("ADZ_QTDVEN","X3_DECIMAL"))})
					aAdd( aProduct ,{"ADZ_DESCON"	,Round(::aConsumiveis[nX,CONSUMIVEL_DESCONT], GetSX3Cache("ADZ_DESCON","X3_DECIMAL"))})
					aAdd( aProduct ,{"ADZ_PRCVEN"	,Round(::aConsumiveis[nX,CONSUMIVEL_UNITALTE], GetSX3Cache("ADZ_PRCVEN","X3_DECIMAL"))})
					aAdd( aProduct ,{"ADZ_TOTAL"	,Round(::aConsumiveis[nX,CONSUMIVEL_SUBTOTAL],GetSX3Cache("ADZ_TOTAL","X3_DECIMAL"))})
					
					If ::aConsumiveis[nX,CONSUMIVEL_DESCONT] > 0
						aAdd( aProduct ,{"ADZ_PRCTAB"	,Round(::aConsumiveis[nX,CONSUMIVEL_VALUNT],GetSX3Cache("ADZ_TOTAL","X3_DECIMAL"))})
						aAdd( aProduct ,{"ADZ_VALDES"	,Round(::aConsumiveis[nX,CONSUMIVEL_VALUNT] - ::aConsumiveis[nX,CONSUMIVEL_UNITALTE],GetSX3Cache("ADZ_TOTAL","X3_DECIMAL"))})
					Else
						aAdd( aProduct ,{"ADZ_PRCTAB"	,Round(0,GetSX3Cache("ADZ_TOTAL","X3_DECIMAL"))})
					EndIf
					aTes := {}
					aTes := u_UltimaVenda(::aConsumiveis[nX,CONSUMIVEL_CODCON])
					//If !Empty(aTes)
					aAdd( aProduct ,{"ADZ_TES",IIF(!Empty(aTes),aTes[1],M->ADY_TES)})
					aRet := {}
					aRet := u_RetImps(M->ADY_CLIENT,M->ADY_LOJENT,::aConsumiveis[nX,CONSUMIVEL_CODCON],::aConsumiveis[nX,CONSUMIVEL_UNITALTE],.T.)
					If !Empty(aRet)
						nValAliq := (aRet[1]/100) + (aRet[2]/100) + (aRet[3]/100)
						aAdd( aProduct ,{"ADZ_VLRIMP"	,Round(::aConsumiveis[nX,CONSUMIVEL_UNITALTE]/(1-nValAliq), GetSX3Cache("ADZ_PRCVEN","X3_DECIMAL"))})
						aAdd( aProduct ,{"ADZ_TOTIMP"	,Round(::aConsumiveis[nX,CONSUMIVEL_QTDA] *(::aConsumiveis[nX,CONSUMIVEL_UNITALTE]/(1-nValAliq)), GetSX3Cache("ADZ_PRCVEN","X3_DECIMAL"))})
						aRet := {}
					EndIf
					//EndIf
					aAdd( aPrdDetail, { aProduct, {{ "ADZ_PRODUT", AllTrim( ::aConsumiveis[nX][CONSUMIVEL_CODCON] ) },{ "ADZ_ITEM", Strzero(nX,TAMSX3("ADZ_ITEM")[1],0) }}, .F., .F. })
					aProduct 	:= {}
				EndIf
			Next nX

			If !Empty(aPrdDetail)
				lRet := FT600LoadGrid(oMdlPrd, aPrdDetail)
			EndIf

			//[2] - EQUIPAMENTOS & ACESSORIOS
			If lRet

				//E Q U I P A M E N T  O S
				aProduct 	:= {}
				aPrdDetail  := {}
				nQtdItem    := Len(::aConsumiveis)

				For nX  := 1 To Len(::aEqps)

					If ::aEqps[nX,SELEQP_MARCA] 

						nQtdItem++
						cUM  := Posicione("SB1",1,xFilial("SB1")+PADR(::aEqps[nX,SELEQP_CODORI],TAMSX3("B1_COD")[1],''),'B1_UM')

						if !::cModalidade $ '12'
							nVlrEqp := ::aEqps[nX,SELEQP_VALOR] + ::aEqps[nX,SELEQP_VLRMANUT]
						elseIf ::cModalidade == '2'
							nVlrEqp := ((::aEqps[nX,SELEQP_VALOR])/60) + ::aEqps[nX,SELEQP_VLRMANUT]
						elseIf ::cModalidade == '1'
							nVlrEqp := 0.01
						endIf

						aAdd( aProduct ,{"ADZ_ITEM "	, Strzero(nQtdItem,TAMSX3("ADZ_ITEM")[1],0) }	)
						aAdd( aProduct ,{"ADZ_PRODUT"	,::aEqps[nX,SELEQP_CODORI]})	//Codigo do produto
						aAdd( aProduct ,{"ADZ_DESCRI"	,::aEqps[nX,SELEQP_DESCRI]}	)	//Descricao
						aAdd( aProduct ,{"ADZ_UM"		,cUM         }	)              	//Unidade de medida
						aAdd( aProduct ,{"ADZ_NUMSER"	,::aEqps[nX,SELEQP_NUMSERI]})
						aAdd( aProduct ,{"ADZ_QTDVEN"	,Round(::aEqps[nX,SELEQP_QUANTI], GetSX3Cache("ADZ_QTDVEN","X3_DECIMAL"))})
						aAdd( aProduct ,{"ADZ_PRCVEN"	,Round(nVlrEqp, GetSX3Cache("ADZ_PRCVEN","X3_DECIMAL"))})
						aAdd( aProduct ,{"ADZ_TOTAL"	,Round(::aEqps[nX,SELEQP_QUANTI] * nVlrEqp,GetSX3Cache("ADZ_TOTAL","X3_DECIMAL"))})
						aTes := {}
						aTes := u_UltimaVenda(::aEqps[nX,SELEQP_CODORI])
						//If !Empty(aTes)
						aAdd( aProduct ,{"ADZ_TES",IIF(!Empty(aTes),aTes[1],M->ADY_TES)})
						aRet := {}
						aRet := u_RetImps(M->ADY_CLIENT,M->ADY_LOJENT,::aEqps[nX,SELEQP_CODORI],nVlrEqp,.T.)
						If !Empty(aRet)
							nValAliq := (aRet[1]/100) + (aRet[2]/100) + (aRet[3]/100)
							aAdd( aProduct ,{"ADZ_VLRIMP"	,Round(nVlrEqp/(1-nValAliq), GetSX3Cache("ADZ_PRCVEN","X3_DECIMAL"))})
							aAdd( aProduct ,{"ADZ_TOTIMP"	,Round(::aEqps[nX,SELEQP_QUANTI] *(nVlrEqp/(1-nValAliq)), GetSX3Cache("ADZ_PRCVEN","X3_DECIMAL"))})
							aRet := {}
						EndIf
						//EndIf
						aAdd( aPrdDetail, { aProduct, {{ "ADZ_PRODUT" , PADR(::aEqps[nX,SELEQP_CODORI]  ,TAMSX3('ADZ_PRODUT')[1],'') },;
													   { "ADZ_NUMSER" , PADR(::aEqps[nX,SELEQP_NUMSERI] ,TAMSX3('ADZ_NUMSER')[1],'') }}, .F., .F. })
						aProduct 	:= {}

					endif
						
				Next nX

				If !Empty(aPrdDetail)
					lRet := FT600LoadGrid(oMdlPrd, aPrdDetail)
				EndIf


				//A C E S S O R I O S
				//If !::cModalidade $ '1' //quando comodato os valores estao rateados nos itens

				::aTotal  := aClone(::aRetTotais)

				For nX := 1 To Len(::aTotal)

					If ::aTotal[nX,1] //EQUIPAMENTO SELECIONADO VALIDA ACESSORIOS

						If Len(::aTotal[nX,TOTAIS_ACESSORIOSBKP]) > 0
							nPos := TOTAIS_ACESSORIOSBKP
						Else
							nPos := TOTAIS_ACESSORIOS
						EndIf

						If lRet
							For nY := 1 To Len(::aTotal[nX,nPos])
								If 	::aTotal[nX,nPos,nY,1]

									if ::cModalidade == '1'
										nVlrEqp := 0.1
									elseif ::cModalidade == '2'
										nVlrEqp := ((::aTotal[nX,nPos,nY,5])/60)	
									else
										nVlrEqp	 := ::aTotal[nX,nPos,nY,5]
									endIf
									aAdd( aAccessory ,{"ADZ_ITEM " , Strzero(nY,TAMSX3("ADZ_ITEM")[1],0) }	)
									aAdd(aAccessory,  {"ADZ_PRODUT", ::aTotal[nX,nPos,nY,6]})
									aAdd(aAccessory,  {"ADZ_QTDVEN", ::aTotal[nX,nPos,nY,4]})
									aAdd(aAccessory,  {"ADZ_DESCRI", ::aTotal[nX,nPos,nY,3]})
									aAdd(aAccessory,  {"ADZ_PRCVEN", Round(nVlrEqp,GetSX3Cache("ADZ_PRCVEN","X3_DECIMAL"))})
									aAdd(aAccessory,  {"ADZ_TOTAL",  Round(::aTotal[nX,nPos,nY,4] * nVlrEqp ,GetSX3Cache("ADZ_TOTAL","X3_DECIMAL"))})
									aTes := {}
									aTes := u_UltimaVenda(::aTotal[nX,nPos,nY,6])
									//If !Empty(aTes)
									aAdd( aAccessory ,{"ADZ_TES",IIF(!Empty(aTes),aTes[1],M->ADY_TES)})
									aRet := u_RetImps(M->ADY_CLIENT,M->ADY_LOJENT,::aTotal[nX,nPos,nY,6],nVlrEqp,.T.)
									If !Empty(aRet)
										nValAliq := (aRet[1]/100) + (aRet[2]/100) + (aRet[3]/100)
										aAdd( aAccessory ,{"ADZ_VLRIMP"	,Round(nVlrEqp/(1-nValAliq), GetSX3Cache("ADZ_PRCVEN","X3_DECIMAL"))})
										aAdd( aAccessory ,{"ADZ_TOTIMP"	,Round(::aTotal[nX,nPos,nY,4] *(nVlrEqp/(1-nValAliq)), GetSX3Cache("ADZ_PRCVEN","X3_DECIMAL"))})
										aRet := {}
									EndIf
									//EndIf
									aAdd(aAceDetail,{aAccessory, {{ "ADZ_PRODUT", AllTrim( ::aTotal[nX,nPos,nY,6] ) },{ "ADZ_PRODUT",Strzero(nY,TAMSX3("ADZ_ITEM")[1],0)  }},.F., .F.})
									aAccessory	:= {}

								EndIf
							Next nY
						EndIf
					EndIf
				Next nX

				If !Empty(aAceDetail)
					lRet := FT600LoadGrid(oMdlAce, aAceDetail)
				EndIf

				//EndIf
			EndIf
		EndIf

		oMdlPrd:SetNoInsertLine( .T. )
		oMdlAce:SetNoInsertLine( .T. )

		oMdlPrd:GoLine(1)
		oMdlAce:GoLine(1)

		RETURN  lRet
		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | Setters  | Autor: Samuel Schneider |   | Data |12/03/19    |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | Setters - Seta valores da Query						       |||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	METHOD Setters(oExame,oConsumivel,oTotais,oMdlPrd,oMdlAce,cEqpSave,aConsumiveis,aTotal,oEqps) CLASS Sync

		::aConsumiveis := {}
		::aTotal       := {}

		::oSetInstExa  := oExame
		::oSetInstCon  := oConsumivel
		::oSetInstTot  := oTotais
		::oSetInstEqp	:= oEqps
		::oMdlPrd      := oMdlPrd
		::oMdlAce      := oMdlAce
		::cEqpSave     := cEqpSave
		::aConsumiveis := aConsumiveis
		::aTotal       := aTotal

		RETURN


		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | GetFamilias  | Autor: Samuel Schneider | | Data |12/03/19  |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | GetFamilias - Retorna vetor com as Modalidades usados no calc|||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	METHOD SetFamilias(aFamilias) CLASS Sync
		SELF:aRetFamilia := {}
		SELF:aRetFamilia := aFamilias
		RETURN
		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | GetExames  | Autor: Samuel Schneider |   | Data |12/03/19  |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | GetExames - Retorna vetor com as Modalidades usados no calc|||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	METHOD SetExames(aExames) CLASS Sync
		SELF:aRetExames := {}
		SELF:aRetExames := aExames
		RETURN
		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | GetConsumiveis  | Autor: Samuel Schneider ||Data |12/03/19 |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | GetConsumiveis - Retorna Consumiveis cadastrados para essa |||
		|||			  | proposta												   |||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	METHOD SetConsumiveis(aConsumiveis) CLASS Sync
		SELF:aRetConsumiveis := {}
		SELF:aRetConsumiveis := aConsumiveis
		RETURN
		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | GetTotais  | Autor: Samuel Schneider |   | Data |12/03/19  |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | GetTotais - Retorna vetor com as Modalidades usados no calc|||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	METHOD SetTotais(aTotais) CLASS Sync
		SELF:aRetTotais := {}
		SELF:aRetTotais := aTotais
		RETURN

		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | GetTotais  | Autor: Samuel Schneider |   | Data |12/03/19  |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | GetTotais - Retorna vetor com as Modalidades usados no calc|||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	METHOD SetEquipamentos(aEqp) CLASS Sync
		SELF:aRetEqps := {}
		SELF:aRetEqps := aEqp
		RETURN

		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | SetModali  | Autor: Samuel Schneider |   | Data |12/03/19  |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | SetModali - Seta Modalidade da proposta comercial          |||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															 													  	 |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			 														   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	METHOD SetModali(cModalidade) CLASS Sync
		SELF:cModalidade := cModalidade
		RETURN


		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | GetFamilias  | Autor: Samuel Schneider | | Data |12/03/19  |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | GetFamilias - Retorna vetor com as Modalidades usados no calc|||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	METHOD GetFamilias() CLASS Sync
		RETURN SELF:aRetFamilia
		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | GetExames  | Autor: Samuel Schneider |   | Data |12/03/19  |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | GetExames - Retorna vetor com as Modalidades usados no calc|||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	METHOD GetExames() CLASS Sync
		RETURN SELF:aRetExames
		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | GetConsumiveis  | Autor: Samuel Schneider ||Data |12/03/19 |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | GetConsumiveis - Retorna Consumiveis cadastrados para essa |||
		|||			  | proposta												   |||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	METHOD GetConsumiveis() CLASS Sync
		RETURN SELF:aRetConsumiveis
		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | GetTotais  | Autor: Samuel Schneider |   | Data |12/03/19  |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | GetTotais - Retorna vetor com as Modalidades usados no calc|||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	METHOD GetTotais() CLASS Sync
		RETURN SELF:aRetTotais
		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | GetTotais  | Autor: Samuel Schneider |   | Data |12/03/19  |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | GetTotais - Retorna vetor com as Modalidades usados no calc|||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	METHOD GetEquipamentos() CLASS Sync
		RETURN SELF:aRetEqps
		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | GetAcessorios  | Autor: Samuel Schneider |   | Data |12/03/19  |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | GetAcessorios - Retorna vetor com as Modalidades usados no calc|||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/
	METHOD GetAcessorios() CLASS Sync
		RETURN SELF:aRetAcessorios
		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | jaCadastrado  | Autor: Samuel Schneider || Data |12/03/19  |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | jaCadastrado - Valida se ja existe cadastro  			   |||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/

	METHOD jaCadastrado(cProposta,cRevisao,cModali) CLASS Sync

		Local lRet as Logical
		Local aZP1 as Array

		lRet := .F.
		aZP1 := ZP1->(GetArea())

		dbSelectArea('ZP1')
		dbSetOrder(3)
		If dbSeek(xFilial('ZP1')+cProposta+cRevisao+cModali)
			lRet := .T.
		EndIf

		RestArea(aZP1)

		RETURN lRet

		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | LoadCalc  | Autor: Samuel Schneider |   | Data |12/03/19   |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | LoadCalc - Retorna dados ja cadastrados  				   |||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|*/

	METHOD LoadCalc(cProposta,cRevisao,lUpd,cModali) CLASS Sync

		Local oRed     as Object
		Local oGreen   as Object
		Local oBlue    as Object
		Local nPos     as Numeric
		Local lok      as logical
		Local aItens   as Array
		Local aEqps    as Array
		Local cEqpSel   as Character

		nPos   :=  0
		oRed   :=  U_RetResourceObj("BR_VERMELHO")
		oGreen :=  U_RetResourceObj("BR_VERDE")
		oBlue  :=  U_RetResourceObj("BR_AZUL")
		lok    := .F.
		aItens := {}
		aEqps  := {}
		cEqpSel := ""

		dbSelectArea("ZP1")
		dbSetOrder(3)
		//SE ALTERACAO, VALIDO SEMPRE SE JA EXITE UM REVISAO ACIMA POIS JA PODE TER SIDO CADASTRADA
		If  lUpd
			If dbSeek(xFilial("ZP1")+cProposta+Soma1(cRevisao)+cModali)
				lok := .T.
			ElseIf dbSeek(xFilial("ZP1")+cProposta+cRevisao+cModali)
				lok := .T.
			EndIf
		Else
			dbSeek(xFilial("ZP1")+cProposta+cRevisao+cModali)
			lok := .T.
		EndIf

		If lok
			aEval(::aRetFamilia,{|X| IIF(X[3] == ZP1->ZP1_FAMILI, X[1] := .T.,.F.)})
			aEval(::aRetFamilia,{|X| IIF(X[3] == ZP1->ZP1_FAMILI, X[2] := oRed,oGreen)})

			::aRetExames := ::oSetInstExa:getExames(ZP1->ZP1_FAMILI)

			dbSelectArea("ZP2")
			dbSetOrder(1)
			If dbSeek(xFilial("ZP2")+cProposta+cRevisao+ZP1->ZP1_FAMILI)
				do While ZP2->(!Eof()) .and. Alltrim(ZP2->ZP2_PROPOS+ZP2->ZP2_PREVIS+ZP2->ZP2_CODMOD) == ALLTRIM(cProposta+cRevisao+ZP1->ZP1_FAMILI)
					If aScan(::aRetExames,{|x| x[3] == ZP2->ZP2_CODEXA .AND. x[5] <= 0}) > 0
						nPos := aScan(::aRetExames,{|x| x[3] == ZP2->ZP2_CODEXA .AND. x[5] <= 0})
						::aRetExames[nPos][1] := .T.
						::aRetExames[nPos][2] := oBlue
						::aRetExames[nPos][5] := ZP2->ZP2_ROTINA
					EndIf
					ZP2->(dbSkip())
				endDo
			EndIf

			::aRetTotais:= ::oSetInstTot:TotalCalculo(::oSetInstCon:getConsumiveis(::aRetExames))

			// T O T A I S
			dbSelectArea("ZP4")
			dbSetOrder(1)
			dbSeek(xFilial("ZP4")+cProposta+cRevisao)
			do While ZP4->(!Eof()) .and. ZP4->ZP4_PROPOS+ZP4->ZP4_PREVIS == cProposta+cRevisao
				aEval(::aRetTotais,{|x| IIF(x[TOTAIS_CODEQP] ==  ZP4->ZP4_CODEQP,x[TOTAIS_TOTALDESCON] := ZP4->ZP4_VLRDES, .F.  ) })
				aEval(::aRetTotais,{|x| IIF(x[TOTAIS_CODEQP] ==  ZP4->ZP4_CODEQP,x[TOTAIS_VLREQP]      := ZP4->ZP4_VLREQP, .F.  ) })
				aEval(::aRetTotais,{|x| IIF(x[TOTAIS_CODEQP] ==  ZP4->ZP4_CODEQP,x[TOTAIS_MARCA]       := .T., .F.  ) })
				aEval(::aRetTotais,{|x| IIF(x[TOTAIS_CODEQP] ==  ZP4->ZP4_CODEQP,x[TOTAIS_LEGEN]       := oRed, .F.  ) })
				aEval(::aRetTotais,{|x| IIF(x[TOTAIS_CODEQP] ==  ZP4->ZP4_CODEQP,x[TOTAIS_QUANTI]      := ZP4->ZP4_QUANTI, .F.  ) })

				aEval(::aRetTotais,{|x| IIF(x[TOTAIS_CODEQP] ==  ZP4->ZP4_CODEQP,x[TOTAIS_TOTALACRESCIMO] := ZP4->ZP4_VLRACR, .F.  ) })
				aEval(::aRetTotais,{|x| IIF(x[TOTAIS_CODEQP] ==  ZP4->ZP4_CODEQP,x[TOTAIS_VLRITENSALTER]  := ZP4->ZP4_VLALTI, .F.  ) })
				aEval(::aRetTotais,{|x| IIF(x[TOTAIS_CODEQP] ==  ZP4->ZP4_CODEQP,x[TOTAIS_SUBTOTAL]       := ZP4->ZP4_SUBTOT, .F.  ) })
				aEval(::aRetTotais,{|x| IIF(x[TOTAIS_CODEQP] ==  ZP4->ZP4_CODEQP,x[TOTAIS_VLRACESSO]      := ZP4->ZP4_VLACES, .F.  ) })


				ZP4->(dbSkip())
			endDo


			aEval(::aRetTotais,{|x| IIF(x[TOTAIS_MARCA],cEqpSel := x[TOTAIS_CODEQP],.F.)})

			::aRetConsumiveis := ::oSetInstCon:retFormatCons(::oSetInstCon:getConsumiveis(::aRetExames,cEqpSel))

			dbSelectArea("ZP2")
			dbSetOrder(1)
			If dbSeek(xFilial("ZP2")+cProposta+cRevisao+ZP1->ZP1_FAMILI)
				do While ZP2->(!Eof()) .and. Alltrim(ZP2->ZP2_PROPOS+ZP2->ZP2_PREVIS+ZP2->ZP2_CODMOD) == ALLTRIM(cProposta+cRevisao+ZP1->ZP1_FAMILI)

					aEval(::aRetConsumiveis,{|x| IIF(x[1]+x[4]+x[6] == ZP2->ZP2_CODEQP+ZP2->ZP2_CODCON+ZP2->ZP2_CODEXA,;
						x[9] := ZP2->ZP2_DESCON,.F. )} )
					aEval(::aRetConsumiveis,{|x| IIF(x[1]+x[4]+x[6] == ZP2->ZP2_CODEQP+ZP2->ZP2_CODCON+ZP2->ZP2_CODEXA,;
						x[11] := ZP2->ZP2_VALDES,.F. )})
					aEval(::aRetConsumiveis,{|x| IIF(x[1]+x[4]+x[6] == ZP2->ZP2_CODEQP+ZP2->ZP2_CODCON+ZP2->ZP2_CODEXA,;
						x[CONSUMIVEL_ACRESCIM] := ZP2->ZP2_ACRESC,.F. )} )
					aEval(::aRetConsumiveis,{|x| IIF(x[1]+x[4]+x[6] == ZP2->ZP2_CODEQP+ZP2->ZP2_CODCON+ZP2->ZP2_CODEXA,;
						x[CONSUMIVEL_TOTALACR] := ZP2->ZP2_VALACR,.F. )} )
					aEval(::aRetConsumiveis,{|x| IIF(x[1]+x[4]+x[6] == ZP2->ZP2_CODEQP+ZP2->ZP2_CODCON+ZP2->ZP2_CODEXA,;
						x[CONSUMIVEL_UNITDESC] := ZP2->ZP2_VLITDE,.F. )} )
					aEval(::aRetConsumiveis,{|x| IIF(x[1]+x[4]+x[6] == ZP2->ZP2_CODEQP+ZP2->ZP2_CODCON+ZP2->ZP2_CODEXA,;
						x[CONSUMIVEL_UNITACRE] := ZP2->ZP2_VLITAC,.F. )} )
					aEval(::aRetConsumiveis,{|x| IIF(x[1]+x[4]+x[6] == ZP2->ZP2_CODEQP+ZP2->ZP2_CODCON+ZP2->ZP2_CODEXA,;
						x[CONSUMIVEL_UNITALTE] := ZP2->ZP2_UNITAL,.F. )} )
					aEval(::aRetConsumiveis,{|x| IIF(x[1]+x[4]+x[6] == ZP2->ZP2_CODEQP+ZP2->ZP2_CODCON+ZP2->ZP2_CODEXA,;
						x[CONSUMIVEL_SUBTOTAL] := ZP2->ZP2_SUBTOT,.F. )} )

					ZP2->(dbSkip())
				endDo
			EndIf

			// E Q U I P A M E N T O S
			dbSelectArea("ZP5")
			dbSetOrder(1)
			If dbSeek(xFilial("ZP5")+cProposta+cRevisao)
				::oSetInstEqp:setCodEqp(ZP5->ZP5_CODEQP)
				::oSetInstEqp:SetAEqp({})
				::oSetInstEqp:setModali(cModali)
				If ::oSetInstEqp:GetEquipamentos()
					::aRetEqps := ::oSetInstEqp:getAEqp()
					::oSetInstEqp:SetAEqp({})
				EndIf
			EndIf

			dbSelectArea("ZP5")
			dbSetOrder(1)
			do While ZP5->(!Eof()) .and. ZP5->ZP5_PROPOS+ZP5->ZP5_PREVIS == cProposta+cRevisao

				If  ZP5->ZP5_ESTADO == '1'
					//MARCA EQUIPAMENTO NOVO
					aEval(::aRetEqps,{|x| IIF(;
					    x[SELEQP_CODIGO] == ZP5->ZP5_CODEQP .AND.;
						x[SELEQP_TIPO]   == '1' .AND.;
						x[SELEQP_CURVA]  == ZP5->ZP5_CURVA .AND.;
						x[SELEQP_MODALI] == ::oSetInstEqp:cModali  , x[SELEQP_MARCA] := .T.,.F.)})

					//ATUALIZA QUANTIDADE DO EQUIPAMENTO NOVO MARCADO
					aEval(::aRetEqps,{|x|IIF(;
					    x[SELEQP_MARCA] .AND.;
						x[SELEQP_CODIGO] == ZP5->ZP5_CODEQP .AND.;
						x[SELEQP_TIPO]   == '1' .AND.;
						x[SELEQP_CURVA]  == ZP5->ZP5_CURVA .AND.;
						x[SELEQP_MODALI] == ::oSetInstEqp:cModali , x[SELEQP_QUANTI] := ZP5->ZP5_QUANTI,0)})

					//ATUALIZA VALOR TOTAL
					aEval(::aRetEqps,{|x|IIF(;
					    x[SELEQP_MARCA] .AND.;
						x[SELEQP_CODIGO] == ZP5->ZP5_CODEQP .AND.;
						x[SELEQP_TIPO]   == '1' .AND.;
						x[SELEQP_CURVA]  == ZP5->ZP5_CURVA .AND.;
						x[SELEQP_MODALI] == ::oSetInstEqp:cModali  , x[SELEQP_VLRTOTAL] := ZP5->ZP5_VALOR,0)})
				Else

					//MARCA EQUIPAMENTO SEMI-NOVO
					aEval(::aRetEqps,{|x| IIF(;
					      x[SELEQP_CODIGO] == ZP5->ZP5_CODEQP .AND.;
						  x[SELEQP_TIPO] == '2' .AND. ;
						  x[SELEQP_NUMSERI] ==ZP5->ZP5_NUMSER .AND.;
						  x[SELEQP_MODALI] == ::oSetInstEqp:cModali , x[SELEQP_MARCA] := .T.,.F.)})

					//ATUALIZA VALOR DO EQUIPAMENTO SEMI-NOVO MARCADO
					aEval(::aRetEqps,{|x| IIF(;
					      x[SELEQP_MARCA] .AND.;
					      x[SELEQP_CODIGO] == ZP5->ZP5_CODEQP .AND.;
						  x[SELEQP_TIPO] == '2' .AND.;
						  x[SELEQP_NUMSERI] ==ZP5->ZP5_NUMSER .AND.;
						  x[SELEQP_MODALI] == ::oSetInstEqp:cModali ,x[SELEQP_VLRTOTAL] := ZP5->ZP5_VALOR,.F.)})

					aEval(::aRetEqps,{|x| IIF(;
						  x[SELEQP_MARCA] .AND.;
						  x[SELEQP_CODIGO] == ZP5->ZP5_CODEQP .AND.;
						  x[SELEQP_TIPO] == '2' .AND.;
						  x[SELEQP_NUMSERI] ==ZP5->ZP5_NUMSER .AND.;
						  x[SELEQP_MODALI] == ::oSetInstEqp:cModali , x[SELEQP_QUANTI] := ZP5->ZP5_QUANTI,.F.)})
				EndIf

				ZP5->(dbSkip())
			endDo

			//A C E S S O R I O S
			dbSelectArea('ZP3')
			dbSetOrder(1)
			dbSeek(xFilial('ZP3')+cProposta+cRevisao)
			nPosAce := 0
			//BUSCO OS ITE
			do While ZP3->(!Eof()) .and. ZP3->ZP3_PROPOS+ZP3->ZP3_PREVIS == cProposta+cRevisao
				If aScan(::aRetTotais,{|x| x[TOTAIS_CODEQP] == ZP3->ZP3_CODEQP .AND. x[TOTAIS_MARCA]}) > 0
					nPosAce := aScan(::aRetTotais,{|x| x[TOTAIS_CODEQP] == ZP3->ZP3_CODEQP .AND. x[TOTAIS_MARCA]})
					aadd(aItens,{ZP3->ZP3_CODACE})
				EndIf
				ZP3->(dbSkip())
			endDo

			If nPosAce > 0
				//DESCMARCO TODOS OS ITENS
				aEval(::aRetTotais[nPosAce][TOTAIS_ACESSORIOSBKP],{|x| x[ACESSORIOS_MARCA] := .F.})
				For a := 1 To Len(aItens)
					aEval(::aRetTotais[nPosAce][TOTAIS_ACESSORIOSBKP],{|x|IIF(x[ACESSORIOS_CODITEM] == aItens[a,1],;
						x[ACESSORIOS_MARCA] := .T.,.F.)})
				Next
				aItens:= {}
			EndIf
		EndIf

		RETURN

		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | GravaZP1  | Autor: Samuel Schneider |   | Data |12/03/19   |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | GravaZP1 -Carregar os dados na rotina FATA600	           |||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|
		*/
	METHOD GravaZP1(cProposta,cPrevis,cModalidade) CLASS Sync

		Local cFamilia  as Character
		Local lRet      as Logical
		Local cMOTBX    as character
		Local lUsado    as logical
		Local lIncluir  as Logical

		lRet   := .F.
		cMOTBX :="1"
		lUsado := .F.
		lIncluir := .T.

		aEval(::aRetFamilia,{|x| IIF(X[1],cFamilia:= X[3],"")})

		If !Empty(cFamilia)

			lRet := .T.

			dbSelectArea('ZP1')
			dbSetOrder(1)//+ZP1_FILIAL+ZP1_PROPOS+ZP1_PREVIS+ZP1_STATUS
			If dbSeek(xFilial("ZP1")+cProposta+cPrevis)
				lIncluir :=.F.
			EndIf

			ZP1->(RecLock("ZP1",lIncluir))

			If lIncluir

				ZP1->ZP1_FILIAL  := xFilial('ZP1')
				ZP1->ZP1_PROPOS  := cProposta
				ZP1->ZP1_PREVIS  := cPrevis
				ZP1->ZP1_MODALI  := cModalidade
				ZP1->ZP1_DESCMO  := IIF(cModalidade == '1','COMODATO',IIF(cModalidade == '2','ALUGUEL',IIF(cModalidade == '3','ALUGUEL COM VENDA','VENDA')))
				ZP1->ZP1_FAMILI  := cFamilia
				ZP1->ZP1_DESFAM  := Posicione('SZ3',1,xFilial('SZ3')+PADR( cFamilia, TAMSX3('Z3_COD')[1], '' ),'Z3_DESCRIC')
				ZP1->ZP1_CODCLI  := ADY->ADY_CODIGO
				ZP1->ZP1_LOJCLI  := ADY->ADY_LOJA
				ZP1->ZP1_NOMCLI  := Posicione('SA1',1,xFilial('SA1')+ADY->ADY_CODIGO+ADY->ADY_LOJA, 'A1_NOME' )
				ZP1->ZP1_STAEQP  := IIF(lUsado,'1','2')
				ZP1->ZP1_DATA    := Date()
				ZP1->ZP1_USER    := RetCodUsr()

			Else

				ZP1->ZP1_DTALTE  := Date()
				ZP1->ZP1_USRALT  := RetCodUsr()
				ZP1->ZP1_STAEQP  := IIF(lUsado,'1','2')

			EndIf

			ZP1->(MsUnlock())

		EndIf

		Return lRet
		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | GravaZP2  | Autor: Samuel Schneider |   | Data |12/03/19   |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | GravaZP2 -Carregar os dados na rotina FATA600	           |||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|
		*/
	METHOD GravaZP2(cProposta,cPrevis,cSelEqp) CLASS Sync

		Local lRet   as logical
		Local aGrava as Array
		Local nLinha as numeric
		Local lZP3   as logical
		Local lZP4   as Logical
		Local lZP5   as Logical

		aGrava := {}
		lRet   := .T.
		lZP3   := .T.
		lZP4   := .T.
		lZP5   := .T.
		nLinha := 0


		SELF:PrepArray(@aGrava,cSelEqp)

		If !Empty(aGrava)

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

			dbSelectArea("ZP5")
			ZP5->(dbSetOrder(1))//ZP5_FILIAL+ZP5_PROPOS+ZP5_PREVIS+ZP5_CODEQP+ZP5_ESTADO
			If dbSeek(xFilial("ZP5")+cProposta+cPrevis)
				while ZP5->(!Eof()) .AND. ZP5->ZP5_PROPOS == cProposta .AND. ZP5->ZP5_PREVIS == cPrevis
					ZP5->(RecLock('ZP5',.F.))
					ZP5->(DbDelete())
					ZP5->(MsUnLock())
					ZP5->(dbSkip())
				endDo
			EndIf




			For X:= 1 To Len(aGrava)
				For nX := 1 To Len(aGrava[X,3])            //Exames
					For nY := 1 To Len(aGrava[X,3,nX,8,1]) //consumiveis(Ultima Posicao [1] - Sao os consumiveis [2] Sao os Totais com os Acessorios)
						ZP2->(RecLock("ZP2",.T.))
						ZP2->ZP2_FILIAL := xFilial("ZP2")
						ZP2->ZP2_PROPOS := cProposta
						ZP2->ZP2_PREVIS := cPrevis
						ZP2->ZP2_CODMOD := aGrava[X,1]
						ZP2->ZP2_CODEXA := aGrava[X,3,nX,3]
						ZP2->ZP2_DESEXA := POSICIONE('ZE1',1,xFilial('ZE1')+PADR(aGrava[X,3,nX,3],TAMSX3('ZE1_CODIGO')[1],''),'ZE1_DESC')
						ZP2->ZP2_ROTINA := aGrava[X,3,nX,5]
						ZP2->ZP2_CODEQP := aGrava[X,3,nX,8,1,nY,1]
						ZP2->ZP2_DESEQP := POSICIONE('SB1',1,xFilial('SB1')+U_getCodProdEqp(aGrava[X,3,nX,8,1,nY,1]),'B1_DESC')
						ZP2->ZP2_CODCON := aGrava[X,3,nX,8,1,nY,4]
						ZP2->ZP2_DESPRO := POSICIONE('SB1',1,xFilial('SB1')+aGrava[X,3,nX,8,1,nY,4],'B1_DESC')
						ZP2->ZP2_TIPO   := aGrava[X,3,nX,8,1,nY,CONSUMIVEL_TIPO]
						ZP2->ZP2_QTDVEN := aGrava[X,3,nX,8,1,nY,7]
						ZP2->ZP2_PRCVEN := aGrava[X,3,nX,8,1,nY,8]
						ZP2->ZP2_DESCON := aGrava[X,3,nX,8,1,nY,9]
						ZP2->ZP2_TOTAL  := aGrava[X,3,nX,8,1,nY,10]
						ZP2->ZP2_VALDES := aGrava[X,3,nX,8,1,nY,CONSUMIVEL_TOTALDES]
						ZP2->ZP2_ACRESC := aGrava[X,3,nX,8,1,nY,CONSUMIVEL_ACRESCIM]
						ZP2->ZP2_VALACR := aGrava[X,3,nX,8,1,nY,CONSUMIVEL_TOTALACR]
						ZP2->ZP2_VLITDE := aGrava[X,3,nX,8,1,nY,CONSUMIVEL_UNITDESC]
						ZP2->ZP2_VLITAC := aGrava[X,3,nX,8,1,nY,CONSUMIVEL_UNITACRE]
						ZP2->ZP2_UNITAL := aGrava[X,3,nX,8,1,nY,CONSUMIVEL_UNITALTE]
						ZP2->ZP2_SUBTOT := aGrava[X,3,nX,8,1,nY,CONSUMIVEL_SUBTOTAL]
						ZP2->ZP2_CURVA  := aGrava[X,3,nX,8,1,nY,CONSUMIVEL_CODCURVA]
						ZP2->ZP2_CRVSEL := aGrava[X,3,nX,8,1,nY,CONSUMIVEL_CRVSELEC]
						ZP2->ZP2_VLRIMP := aGrava[X,3,nX,8,1,nY,29]
						ZP2->(MsUnLock())

					Next Ny

					For nZ := 1 To Len(aGrava[X,3,nX,8,2])

						If  ZP4->(dbSeek(xFilial("ZP4")+cProposta+cPrevis+aGrava[X,3,nX,8,2,nZ,TOTAIS_CODEQP]))
							lZP4 := .F.
						EndIf

						ZP4->(RecLock("ZP4",lZP4))
						ZP4->ZP4_FILIAL  := xFilial("ZP4")
						ZP4->ZP4_PROPOS  := cProposta
						ZP4->ZP4_PREVIS  := cPrevis
						ZP4->ZP4_CODEQP  := aGrava[X,3,nX,8,2,nZ,TOTAIS_CODEQP]
						ZP4->ZP4_DESEQP  := POSICIONE('SB1',1,xFilial('SB1')+U_getCodProdEqp(aGrava[X,3,nX,8,2,nZ,TOTAIS_CODEQP]),'B1_DESC')
						ZP4->ZP4_QUANTI  := aGrava[X,3,nX,8,2,nZ,TOTAIS_QUANTI]
						ZP4->ZP4_VLREQP  := aGrava[X,3,nX,8,2,nZ,TOTAIS_VLREQP]
						ZP4->ZP4_VLRDES  := aGrava[X,3,nX,8,2,nZ,TOTAIS_TOTALDESCON]
						ZP4->ZP4_VLRACR  := aGrava[X,3,nX,8,2,nZ,TOTAIS_TOTALACRESCIMO]
						ZP4->ZP4_VLTOIT  := aGrava[X,3,nX,8,2,nZ,TOTAIS_TOTVLRTIT]
						ZP4->ZP4_VLALTI  := aGrava[X,3,nX,8,2,nZ,TOTAIS_VLRITENSALTER]
						ZP4->ZP4_TOTAL   := aGrava[X,3,nX,8,2,nZ,TOTAIS_TOTALGERAL]  //+ aGrava[X,3,nX,8,2,nZ,TOTAIS_VLRACESSO]
						ZP4->ZP4_SUBTOT  := aGrava[X,3,nX,8,2,nZ,TOTAIS_SUBTOTAL]    //+ aGrava[X,3,nX,8,2,nZ,TOTAIS_VLRACESSO]
						ZP4->ZP4_VLACES  := aGrava[X,3,nX,8,2,nZ,TOTAIS_VLRACESSO]
						ZP4->ZP4_VLMANU  := 0
						//GRAVA VARIACAO PERCENTUAL PARA SER USADA NO BLOQUEIO DAS PROPOSTAS
						ZP4->ZP4_VRPERC  := U_RetPercVar(aGrava[X,3,nX,8,2,nZ,TOTAIS_TOTALGERAL],aGrava[X,3,nX,8,2,nZ,TOTAIS_SUBTOTAL])
						ZP4->(MsUnlock())


						If !Empty(aGrava[X,3,nX,8,2,nZ,TOTAIS_ACESSORIOSBKP])
							nLinha := TOTAIS_ACESSORIOSBKP
						ElseIf !Empty(aGrava[X,3,nX,8,2,nZ,TOTAIS_ACESSORIOS])
							nLinha := TOTAIS_ACESSORIOS
						EndIf

						If nLinha > 0 //SE EXISTIR ACESSORIOS
							For nW := 1 To Len(aGrava[X,3,nX,8,2,nZ,nLinha])

								If aGrava[X,3,nX,8,2,nZ,nLinha,nW,ACESSORIOS_MARCA]

									If  ZP3->(dbSeek(xFilial("ZP3")+cProposta+cPrevis+aGrava[X,3,nX,8,2,nZ,nLinha,nW,ACESSORIOS_CODEQP]+aGrava[X,3,nX,8,2,nZ,nLinha,nW,ACESSORIOS_CODITEM]))
										lZP3 := .F.
									EndIf

									ZP3->(RecLock("ZP3",lZP3))
									ZP3->ZP3_FILIAL  := xFilial("ZP3")
									ZP3->ZP3_PROPOS  := cProposta
									ZP3->ZP3_PREVIS  := cPrevis
									ZP3->ZP3_CODEQP  := aGrava[X,3,nX,8,2,nZ,nLinha,nW,ACESSORIOS_CODEQP]
									ZP3->ZP3_DESEQP  := POSICIONE('SB1',1,xFilial('SB1')+U_getCodProdEqp(aGrava[X,3,nX,8,2,nZ,nLinha,nW,ACESSORIOS_CODEQP]),'B1_DESC')
									ZP3->ZP3_CODACE  := aGrava[X,3,nX,8,2,nZ,nLinha,nW,ACESSORIOS_CODITEM]
									ZP3->ZP3_DESACE  := POSICIONE('SB1',1,xFilial('SB1')+aGrava[X,3,nX,8,2,nZ,nLinha,nW,ACESSORIOS_CODITEM],'B1_DESC')
									ZP3->ZP3_QTDVEN  := aGrava[X,3,nX,8,2,nZ,nLinha,nW,ACESSORIOS_QUANT]
									ZP3->ZP3_PRCVEN  := aGrava[X,3,nX,8,2,nZ,nLinha,nW,ACESSORIOS_VALOR]
									ZP3->ZP3_TOTAL   := aGrava[X,3,nX,8,2,nZ,nLinha,nW,ACESSORIOS_QUANT] * aGrava[X,3,nX,8,2,nZ,nLinha,nW,ACESSORIOS_VALOR]
									ZP3->(MsUnlock())
								EndIf
								lZP3 := .T.
							Next nW
						EndIf
						lZP4 := .T.
					Next nZ

					For nA := 1 To Len(aGrava[X,3,nX,8,3])

						If  ZP5->(dbSeek(xFilial("ZP5")+cProposta+cPrevis+aGrava[X,3,nX,8,3,nA,SELEQP_CODIGO]+aGrava[X,3,nX,8,3,nA,SELEQP_NUMSERI]+aGrava[X,3,nX,8,3,nA,SELEQP_TIPO]))
							lZP5 := .F.
						EndIf

						ZP5->(RecLock("ZP5",lZP5))
						ZP5->ZP5_FILIAL  := xFilial("ZP5")
						ZP5->ZP5_PROPOS  := cProposta
						ZP5->ZP5_PREVIS  := cPrevis
						ZP5->ZP5_CODEQP  := aGrava[X,3,nX,8,3,nA,SELEQP_CODIGO]
						ZP5->ZP5_DESEQP  := POSICIONE('SB1',1,xFilial('SB1')+U_getCodProdEqp(aGrava[X,3,nX,8,3,nA,SELEQP_CODIGO]),'B1_DESC')
						ZP5->ZP5_QUANTI  := aGrava[X,3,nX,8,3,nA,SELEQP_QUANTI]
						ZP5->ZP5_VALOR   := aGrava[X,3,nX,8,3,nA,SELEQP_VLRTOTAL]
						ZP5->ZP5_NUMSER  := aGrava[X,3,nX,8,3,nA,SELEQP_NUMSERI]
						ZP5->ZP5_ESTADO  := aGrava[X,3,nX,8,3,nA,SELEQP_TIPO]
						ZP5->ZP5_CURVA   := aGrava[X,3,nX,8,3,nA,SELEQP_CURVA]
						ZP5->(MsUnlock())

						lZP5 := .T.

					Next nA
				Next nX
			Next X

		EndIf

		Return lRet

		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | PrepArray  | Autor: Samuel Schneider |   | Data |12/03/19  |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | PrepArray -Prepara Array para Gravcao do Pricing           |||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|
		*/
	METHOD PrepArray(aRet,cSelEqp) CLASS Sync

		Local nPosTot as numeric
		Local aModaCL as Array
		Local aExamCL as Array
		Local aEquiCL as Array
		Local aTotaCL as Array
		Local aTotEQP as Array
		Local nLinha  as numeric

		nPosTot := 0
		nLinha  := 0

		//aModaCL  -> FAMILIA SELECIONADA
		//aExamCL  -> EXAMES SELECIONADOS
		//aEquiCL  -> CONSUMIVEIS
		//aTotaCL  -> TOTAL GERAL
		//aTotEQP  -> EQUIPAMENTOS SELECIONADOS

		aModaCL := aClone(::aRetFamilia)
		aExamCL := aClone(::aRetExames)
		aEquiCL := aClone(::aRetConsumiveis)
		aTotaCL := aClone(::aRetTotais)
		aTotEQP := aClone(::aRetEqps)

		aEval(aModaCL,{|X| IIF(X[FAMILIA_MARCA],AADD(aRet,{X[FAMILIA_CODIG],X[FAMILIA_DESCR],{}}),.F.)})

		If Len(aRet) > 0

			For a := 1 To Len(aRet)
				For  nZ := 1 To Len(aExamCL)
					If aExamCL[nZ,EXAME_MARCA] .and. aExamCL[nZ,EXAME_CODFAMIL] == aRet[a,1]

						nLinha++
						aadd(aRet[a][3],aClone(aExamCL[nZ]))
						aadd(aRet[a][3][nLinha],{{},{},{}})

						For nX := 1 To Len(aEquiCL)

							If aRet[a][3][nLinha][3] == aEquiCL[nX,CONSUMIVEL_EXAME] .AND. aEquiCL[nX,CONSUMIVEL_CODEQP]  == cSelEqp
								aadd(aRet[a][3][nLinha][8][1],aClone(aEquiCL[nX]))
							EndIf

						Next nX

						For  nY := 1 To Len(aTotaCL)
							If aScan(aRet[a][3][nLinha][8][1],{|x| x[1] == aTotaCL[nY,TOTAIS_CODEQP] .AND. aTotaCL[nY,TOTAIS_MARCA] }) > 0
								aadd(aRet[a][3][nLinha][8][2],aClone(aTotaCL[nY]))
							EndIf
						Next nY

						For  nW := 1 To Len(aTotEQP)
							If aScan(aRet[a][3][nLinha][8][1],{|x| x[1] == aTotEQP[nW,SELEQP_CODIGO] }) > 0
								aadd(aRet[a][3][nLinha][8][3],aClone(aTotEQP[nW]))
							EndIf
						Next nW

					EndIf

				Next nZ
				nLinha := 0
			Next a

		EndIf

		Return

		/*
		|============================================================================|
		|============================================================================|
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Funcao    | ValidBloq  | Autor: Samuel Schneider |   | Data |12/03/19  |||
		|||-----------+---------+-------+------------------------+------+----------|||
		||| Descricao | ValidBloq -Prepara Array para Gravcao do Pricing           |||
		|||-----------+------------------------------------------------------------|||
		||| Sintaxe   |                                                            |||
		|||-----------+------------------------------------------------------------|||
		||| Parametros|															   |||
		|||-----------+------------------------------------------------------------|||
		||| Retorno   | 											 			   |||
		|||-----------+------------------------------------------------------------|||
		|============================================================================|
		|============================================================================|
		*/
	METHOD ValidBloq(cProposta,cRevisao) CLASS Sync

		Local lRet as logical
		Local lAcao as Logical
		Local aRet as Array

		lRet  := .F.
		aRet  := {}
		lAcao := .T.

		dbSelectArea("ZP4")
		dbSetOrder(1)
		If dbSeek(xFilial("ZP4")+cProposta+cRevisao)
			If ZP4->ZP4_SUBTOT < ZP4->ZP4_TOTAL
				dbSelectArea('ZP7')
				dbSetOrder(1)
				If dbSeek(xFilial("ZP7")+cProposta+cRevisao)
					lAcao := .F.
				EndIf

				ZP7->(RecLock('ZP7',lAcao))

				ZP7->ZP7_PROPOS := cProposta
				ZP7->ZP7_PREVIS := cRevisao
				ZP7->ZP7_MARGEM := ZP4->ZP4_VRPERC

				If  ZP4->ZP4_VRPERC <= 5
					aRet := U_RetCodGrupo(ZP4->ZP4_VRPERC)
					ZP7->ZP7_APROV1 := aRet[1]
				ElseIf ZP4->ZP4_VRPERC <= 20
					aRet := U_RetCodGrupo(ZP4->ZP4_VRPERC)
					ZP7->ZP7_APROV1 := aRet[1]
					ZP7->ZP7_APROV2 := aRet[2]
				ElseIf ZP4->ZP4_VRPERC <= 9999
					aRet := U_RetCodGrupo(ZP4->ZP4_VRPERC)
					ZP7->ZP7_APROV1 := aRet[1]
					ZP7->ZP7_APROV2 := aRet[2]
					ZP7->ZP7_APROV3 := aRet[3]
				EndIf

				ZP7->ZP7_TARGET := ZP4->ZP4_TOTAL
				ZP7->ZP7_CALCUL := ZP4->ZP4_SUBTOT

				lRet := .T.

				ZP7->(MsUnLock())

			EndIf
		EndIf

		RETURN lRet
