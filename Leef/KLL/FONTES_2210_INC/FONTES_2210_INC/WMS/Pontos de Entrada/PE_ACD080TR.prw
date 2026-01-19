#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} ACD080TR
Não é ponto de entrada - Chamado via Gatilho na digitação do CBH_TRANSA
Funciona da mesma maneira que o ACD023TR

Faz validação de:
- Produto de corte permite apontamento pois não tem registro na SDC - via cod produto
- Produto de outras áreas, verifica no recurso, através do roteiro da OP se valida RF
- Demais casos, procura registro na SDC para ver se rodou a Convocacao, pois todos os 
produtos controlam rastro e endereco.

@type function
@author Rafael Scheibler
@since 29/05/2019
@version P12.1.17

@return cRet
/*/

user function ACD080TR()

	Local aAreaAnt  := GETAREA()
	Local cRet 		:= SPACE(LEN(CBH->CBH_TRANSA))
	Local lRet 		:= .f. //VALIDACAO FINAL
	Local lRetApo	:= .f. //VALIDACAO APONTA - PERMITE OU NAO
	Local lRetTRA	:= .f. //VALIDACAO TRANSACAO
	Local _cOP 		:= M->CBH_OP
	Local _cOperac	:= M->CBH_OPERAC
	Local _cTransa	:= M->CBH_TRANSA
	Local _cProduto := SC2->C2_PRODUTO
	Local _cRoteiro := SC2->C2_ROTEIRO
	Local _cquery 	:= ""

	IF "ACDA080" $ FUNNAME()

//Já possui apontamento anterior
		DBSelectArea("CBH")
		DBSetOrder(1)
		//LEEF CONOUT
		CONOUT("080TR " + xFilial("CBH")+_cOP)
		IF DBSeek(xFilial("CBH")+_cOP)
			lRetApo := .t.
			//LEEF CONOUT
			CONOUT("080TR ACHOU")
		ELSE
			//LEEF CONOUT
			CONOUT("023TR NAO ACHOU CBH")
			//Producao Não valida RF
			DBSelectArea("SG2")
			//LEEF CONOUT
			CONOUT("080TR " + xFilial("SG2")+_cProduto+_cRoteiro+_cOperac)
			DBSetOrder(1) //G2_FILIAL+G2_PRODUTO+G2_CODIGO+G2_OPERAC
			IF DBSeek(xFilial("SG2")+_cProduto+_cRoteiro+_cOperac)
				//LEEF CONOUT
				CONOUT("080TR ACHOU SG2")
				DBSelectArea("SH1")
				DBSetOrder(1) //H1_FILIAL+H1_CODIGO
				//LEEF CONOUT
				CONOUT("080TR VOU SH1 " + xFilial("SH1")+SG2->G2_RECURSO)
				IF DBSeek(xFilial("SH1")+SG2->G2_RECURSO)
				//LEEF CONOUT
				CONOUT("080TR ACHOU SH1 " + SH1->H1_VLDRF)
					IF SH1->H1_VLDRF == "2" //1=SIM;2=NAO
						lRetApo := .t.
					ENDIF
				ENDIF
			ELSE
			//LEEF CONOUT
			CONOUT("080TR NAO ACHOU SG2")
			ENDIF

			//Produtos que possuem movimentação via convocacao
			if Select("TMPSDC") <> 0
				TMPSDC->(DbCloseArea())
			endif

			_cquery := "SELECT COUNT(*) AS COUNT "
			_cquery += "FROM "+RetSqlName("SDC")+" "
			_cquery += "WHERE DC_OP = '"+_cOP+"' AND D_E_L_E_T_ <> '*' "

			_cquery := ChangeQuery(_cquery)
			dbUseArea( .T., 'TOPCONN', TCGENQRY(,,_cquery), "TMPSDC", .F., .T.)
			//LEEF CONOUT
			CONOUT("080TR " + _cquery + str(TMPSDC->COUNT))
			IF TMPSDC->COUNT >= 1 //DEVE CONTER PELO MENOS UM REGISTRO DE MOVIMENTAÇÃO DO MATERIAL
				lRetApo := .t.
			ENDIF

			TMPSDC ->(DBCloseArea())

		ENDIF

		IF !lRetApo
			Alert("Op nao separada!")
			M->CBH_OP 		:= SPACE(LEN(CBH->CBH_OP))
			M->CBH_OPERAC 	:= SPACE(LEN(CBH->CBH_OPERAC))
			M->CBH_TRANSA 	:= SPACE(LEN(CBH->CBH_TRANSA))
		ENDIF
	ENDIF

	IF lRetApo
		cRet := _cTransa
	ENDIF

	RestArea(aAreaAnt)

return cRet
