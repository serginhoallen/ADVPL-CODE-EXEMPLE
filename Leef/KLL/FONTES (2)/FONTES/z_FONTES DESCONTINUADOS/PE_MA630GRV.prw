#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MTA630MNU
Cria opção no menu para a geração de registros SGF e atualização SB1
Roteiros x Operações

@type function
@author Rafael Scheibler
@since 06/04/2020
@version P12.1.25

@return null
/*/

user function MTA630MNU()

IF "MATA632" $ FUNNAME()

	AADD(aRotina,{"Cria Operacao x Componente","U_CriaSGF",0,6,0,nil,nil,nil})

ENDIF

return


/*/{Protheus.doc} CriaSGF
Cria registro na tabela SGF conforme registro da tabela SG2 
- Se necessário, atualiza o campo B1_OPERPAD
- Gera os registors conforme a OperPAD do cadastro de produtos

@type function
@author Rafael Scheibler
@since 06/04/2020
@version P12.1.25

@return null
/*/
User Function CriaSGF()

Local cProduto := SG2->G2_PRODUTO
Local cOperPad := ""
Local cQuery   := ""

DBSelectArea("SB1")
DBSetOrder(1)
DBSeek(xFilial("SB1")+cProduto)

	cOperPad := SB1->B1_OPERPAD
	
IF !EMPTY(cOperPad) .and. MSGYESNO( "Deseja criar os registros para a tabela SGF? ", "A T E N Ç Ã O" )

	//Verifica se Há Roteiro
	DBSelectArea("SG1")
	DBSetOrder(1)
	
	SET FILTER TO G1_COD == SB1->B1_COD
	
	SG1->(DBGotop())
	
	While SG1->(!EOF())
		
		DBSelectArea("SGF")
		DBSetOrder(2) //GF_FILIAL+GF_PRODUTO+GF_ROTEIRO+GF_COMP+GF_TRT+GF_OPERAC
		
		IF !DbSeek( xFilial("SGF")+ SG1->G1_COD + cOperPad + SG1->G1_COMP + SG1->G1_TRT + "05" ) 
		
			RecLock("SGF",.t.)
                SGF->GF_FILIAL	:= xFilial("SGF")
                SGF->GF_PRODUTO	:= SB1->B1_COD
                SGF->GF_ROTEIRO := cOperPad
                SGF->GF_OPERAC	:= SG2->G2_OPERAC
                SGF->GF_COMP	:= SG1->G1_COMP
                SGF->GF_TRT		:= SG1->G1_TRT
            MsUnlock()
		
		ENDIF
		
		SG1->(DbSkip())
	EndDo
	
	DBSelectArea("SG1")
	SET Filter TO

ELSEIF Empty(cOperPad) //OperPAD está vazio ...

	IF MSGYESNO( "Deseja atualizar o Produto e Criar o registro SGF? ", "A T E N Ç Ã O" )
		
		//Busca a Última versão.
		cQuery := "SELECT MAX(G2_CODIGO) OPERPAD FROM "+RetSqlName("SG2")+" "
		cQuery += "WHERE G2_FILIAL = '"+SG2->G2_FILIAL+"' AND G2_PRODUTO = '"+SG2->G2_PRODUTO+"' "
		cQuery += "  AND D_E_L_E_T_ <> '*' AND G2_OPERAC = '05' "
		
		If Select("TMP") > 0
			TMP->(DbCloseArea())
		Endif

		DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), "TMP", .F., .F. )
		
		TMP->(DBGoTop())
		
		cOperPad := TMP->OPERPAD
		
		TMP->(DBCloseArea()) //Fecha a tabela temporária
		
		//Se o retorno for diferente e não for nulo
		IF cOperPad <> SB1->B1_OPERPAD  .AND. !EMPTY(cOperPad)
			//Atualização da SB1
			Reclock("SB1",.f.)
				SB1->B1_OPERPAD := cOperPad
			MsUnlock()
		ENDIF
		
		//Verifica se Há Roteiro
		DBSelectArea("SG1")
		DBSetOrder(1)
		
		SET FILTER TO G1_COD == SB1->B1_COD
		
		SG1->(DBGotop())
		
		While SG1->(!EOF())
			
			DBSelectArea("SGF")
			DBSetOrder(2) //GF_FILIAL+GF_PRODUTO+GF_ROTEIRO+GF_COMP+GF_TRT+GF_OPERAC
			
			IF !DbSeek( xFilial("SGF")+ SG1->G1_COD + cOperPad + SG1->G1_COMP + SG1->G1_TRT + "05" ) 
			
				RecLock("SGF",.t.)
	                SGF->GF_FILIAL	:= xFilial("SGF")
	                SGF->GF_PRODUTO	:= SB1->B1_COD
	                SGF->GF_ROTEIRO := cOperPad
	                SGF->GF_OPERAC	:= SG2->G2_OPERAC
	                SGF->GF_COMP	:= SG1->G1_COMP
	                SGF->GF_TRT		:= SG1->G1_TRT
	            MsUnlock()
			
			ENDIF
			
			SG1->(DbSkip())
		EndDo
	
		DBSelectArea("SG1")
		SET Filter TO
		
	ENDIF
	
ENDIF

Return