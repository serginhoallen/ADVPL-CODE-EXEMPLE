#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} ACD023OP
Valida se a OP tem empenhos

@type function
@author Rafael Scheibler
@since 02/10/2019
@version P12.1.17

@return lRet
/*/

user function ACD023OP()

Local lRet    := .f.
Local lRetSD4 := .f.
Local lRetDC3 := .f.
Local lRetSB5 := .f.

Local cOP      := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
Local cProduto := SC2->C2_PRODUTO
Local cLocal   := SC2->C2_LOCAL

Local _cAlias := GetNextAlias()

//VALIDAÇÃO PARA O LOCAL DA OP - RAFAEL
IF cLocal <> '10' .and. cLocal <> '20' .and. cLocal <> '40' .and. cLocal <> 'EP' .and. cLocal <> 'LA'
	Alert("Local OP invalido!")
	Return .f.
ENDIF

//VALIDACAO PARA EMPENHOS - CÉSAR MUSSI
cQuery := "SELECT D4_OP, SUM(D4_QTDEORI) D4_QTDEORI "
cQuery += "FROM "+RetSqlName("SD4")+" WHERE D4_OP = '"+cOP+"' AND D_E_L_E_T_ <> '*' "
cQuery += "GROUP BY D4_OP "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), _cAlias, .F., .T.)
	
(_cAlias)->(DBGotop())

IF (_cAlias)->D4_QTDEORI > 0
	lRetSD4 := .t.
ELSE
	IF IsTelNet()
		VTAlert("Apontamento não permitido. Empenho Zerado!","ATENÇÃO",.T.,4000)  
	ELSE
		MSGAlert("Apontamento não permitido. Empenho Zerado!","ATENÇÃO")
	ENDIF
	
	Return .f.
ENDIF 

//Exceção das ferramentas - cod inicia com 91 e 96
IF Substr(cProduto,1,2) == "91" .or. Substr(cProduto,1,2) == "96"
	Return .t.
ENDIF

//Validação de Sequencia de Abastecimento Produto
DBSelectArea("DC3")
DBSetOrder(1) //DC3_FILIAL+DC3_CODPRO+DC3_LOCAL+DC3_ORDEM
IF dbseek(xFilial("DC3")+cProduto+cLocal)
	lRetDC3 := .t.
ELSE
	IF IsTelNet()
		VTAlert("Erro na Sequência de Abastecimento.","ATENÇÃO",.T.,4000)  
	ELSE
		MSGAlert("Erro na Sequência de Abastecimento.","ATENÇÃO")
	ENDIF

	Return .f.
ENDIF

DBSelectArea("SB5")
DBSetOrder(1)
IF DBSeek(xFilial("SB5")+cProduto)

	IF EMPTY(SB5->B5_ENDENT) .OR. EMPTY(SB5->B5_SERVENT) .OR. EMPTY(SB5->B5_CODZON)

		IF IsTelNet()
			VTAlert("Erro cadastro de produto","ATENÇÃO",.T.,4000)  
		ELSE
			MSGAlert("Erro cadastro de produto. Verifique Zona, Endereço e Serviço de Entrada.","ATENÇÃO")
		ENDIF
		Return .f.
	ELSE

		//Verifica se o Endereço de Entrada é válido para esta OP
		DBSelectArea("SBE")
		DBSetOrder(1) //BE_FILIAL+BE_LOCAL+BE_LOCALIZ+BE_ESTFIS
		IF !DBSeek(xFilial("SBE")+cLocal+SB5->B5_ENDENT)

			IF IsTelNet()
				VTAlert("Endereço Entrada Inválido","ATENÇÃO",.T.,4000)  
			ELSE
				MSGAlert("Endereço de Entrada é inválido. Verifique.","ATENÇÃO")
			ENDIF

			Return .f.
		ELSE
			//Somente se o endereço for válido para o armazém da OP
			lRetSB5 := .t.

		ENDIF
		
	ENDIF

ENDIF

//VALIDAÇÃO FINAL
if lRetSD4 .and. lRetDC3 .and. lRetSB5
	lRet := .t.
endif

return lRet
