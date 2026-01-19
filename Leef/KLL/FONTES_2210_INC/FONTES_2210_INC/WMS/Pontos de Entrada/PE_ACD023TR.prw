#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} ACD023TR
Faz validação de:
- Produto de corte permite apontamento pois não tem registro na SDC - via cod produto
- Produto de outras áreas, verifica no recurso, através do roteiro da OP se valida RF
- Demais casos, procura registro na SDC para ver se rodou a Convocacao, pois todos os 
produtos controlam rastro e endereco.

@type function
@author Rafael Scheibler
@since 06/02/2019
@version P12.1.17

@return lRet
/*/

user function ACD023TR()

	Local _aArea 	:= GETAREA()
	Local lRet 		:= .f. //VALIDACAO FINAL
	Local lRetApo	:= .f. //VALIDACAO APONTA - PERMITE OU NAO
	Local lRetTRA	:= .f. //VALIDACAO TRANSACAO
	Local _cOP 		:= PARAMIXB[1]
	Local _cOperac 	:= PARAMIXB[2] //Operacao
	Local _cOperad	:= PARAMIXB[3] //Operador
	Local _cTransa	:= PARAMIXB[4] //Transacao
	Local _cProduto := SC2->C2_PRODUTO
	Local _cRoteiro := SC2->C2_ROTEIRO
	Local _cquery 	:= ""

	// return .t.

//VALIDACOES PARA APONTAMENTO - PERMITE OU NAO PERMITE
	DBSelectArea("CBH")
	DBSetOrder(1) //CBH_FILIAL+CBH_OP+CBH_TRANSA+CBH_TIPO+CBH_OPERAC+CBH_OPERAD+CBH_DTINV+CBH_HRINV
	//LEEF CONOUT
	CONOUT("023TR " + xFilial("CBH")+_cOP)
	IF DBSeek(xFilial("CBH")+_cOP)
		//Permite pois já apontou uma vez ...
		lRetApo := .t.
		//LEEF CONOUT
		CONOUT("023TR ACHOU")
	ELSE
		//LEEF CONOUT
		CONOUT("023TR NAO ACHOU CBH")
		//Producao Não valida RF
		//LEEF CONOUT
		CONOUT("023TR " + xFilial("SG2")+_cProduto+_cRoteiro+_cOperac)
		DBSelectArea("SG2")
		DBSetOrder(1) //G2_FILIAL+G2_PRODUTO+G2_CODIGO+G2_OPERAC
		IF DBSeek(xFilial("SG2")+_cProduto+_cRoteiro+_cOperac)
			//LEEF CONOUT
			CONOUT("023TR ACHOU SG2")
			DBSelectArea("SH1")
			DBSetOrder(1) //H1_FILIAL+H1_CODIGO
			//LEEF CONOUT
			CONOUT("023TR VOU SH1 " + xFilial("SH1")+SG2->G2_RECURSO)
			IF DBSeek(xFilial("SH1")+SG2->G2_RECURSO)
				//LEEF CONOUT
				CONOUT("023TR ACHOU SH1 " + SH1->H1_VLDRF)
				IF SH1->H1_VLDRF == "2" //1=SIM;2=NAO
					lRetApo := .t.
				ENDIF
			ENDIF
		ELSE
			//LEEF CONOUT
			CONOUT("023TR NAO ACHOU SG2")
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
			CONOUT("023TR " + _cquery + str(TMPSDC->COUNT))
		IF TMPSDC->COUNT >= 1 //DEVE CONTER PELO MENOS UM REGISTRO DE MOVIMENTAÇÃO DO MATERIAL
			lRetApo := .t.
		ENDIF

		TMPSDC ->(DBCloseArea())

	ENDIF

	IF !lRetApo
		Alert("Op nao separada!")
		RestArea(_aArea)
		Return .f.
	ENDIF

//VALIDACAO FINAL
	if lRetApo
		lRet := .t.

		If IsTelnet() .and. VtModelo() == "RF" //Adicionado para corrigir validação incorreta CBH_OPERAC
			U_CB023OPERAC(_cOP,_cOperac)
		Endif

	endif

	RestArea(_aArea)

return lRet
