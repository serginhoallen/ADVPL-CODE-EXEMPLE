#INCLUDE "TOTVS.CH"

/*/{Protheus.doc} MT010INC
@description PONTO DE ENTRADA APOS A INCLUSAO DO PRODUTO SE O USUARIO QUE INCLUIR QUISER JA EFETUAR O RELACIONAMENTO de produto X fornecedor                                     
@type User Function
@author Caio Renan
@since 10/07/2010
@version 11.0
/*/
User Function MT010INC()

	Local aArea := GetArea()
	Local cFilialNova:=' '
	Local aFiliais := {}
	Local n:=0


	aFiliais := Separa('0105,0107,0108',',',.F.)
	// Copiar produto Filiais '
	//COMZ001(cTabelaAux,cChaveAux,cFilAtuAux,cCodAtuAux,cFilNovAux,cCodNovAux)
	BEGIN TRANSACTION
		If xFilial("SB1")=='0101'
			for n := 1 to len(aFiliais)
				cFilialNova:=aFiliais[n]
				RptStatus({|| U_COMZ001('SB1','B1_COD',xFilial("SB1"),SB1->B1_COD,cFilialNova,SB1->B1_COD)}, "Aguarde...", "Copiando produto SA1 ...")
				RptStatus({|| U_COMZ001('SB5','B5_COD',xFilial("SB5"),SB1->B1_COD,cFilialNova,SB1->B1_COD)}, "Aguarde...", "Copiando produto SA5 ...")
				RptStatus({||U_COMZ001('F2Q','F2Q_PRODUT',xFilial("F2Q"),SB1->B1_COD,cFilialNova,SB1->B1_COD)}, "Aguarde...", "Copiando produto F2Q ...")
			next

		EndIf
	END TRANSACTION
// Copiar produto Filiais '


	// Efetua checagem no WMS - Spark
	// 13/06/2020 - Marcelo Alberto Lauschner


	sfMT010INC()

	RestArea(aArea)

Return
/*/{Protheus.doc} MT010INC
//Ponto de entrada na rotina MATA010 depois de incluir o cadastro de Produto
@author Marcelo Alberto Lauschner 
@since 24/06/2018
@version 1.0
@return Nil 
@type User Function
/*/
Static Function sfMT010INC()

	Local	aAreaOld	:= GetArea()
	Local	aAllFil	 	:= FWLoadSM0()
	Local	nX
	Local	cEmpBk		:= cEmpAnt
	Local	cFilBk		:= cFilAnt
	Local	cFilExeWms	:= GetNewPar("MVSPARKFIL","01001001")  //  Criar o Parâmetro por filial e editar os códigos das filiais que usarão a integração WMS
	Local	nRecSm0		:= 0

	// Efetua chamada da Integração WMS Spark
	aAreaOld	:= GetArea()
	// Altera filial para replicação tem todas as filiais ativas, já queo cadastro de produtos é compartilhado
	For nX := 1 To Len(aAllFil)
		//MsgAlert(Alltrim(aAllFil[nX][SM0_CODFIL]) ,"sm0_codfil")
		If aAllFil[nX][SM0_EMPRESA] == cEmpAnt .And. Alltrim(aAllFil[nX][SM0_CODFIL])  $ cFilExeWms
			cFilAnt	:= aAllFil[nX][SM0_CODFIL]
			U_AGWMSA02()
		Endif
	Next nX

	// Restaura Filial
	cFilAnt	:= cFilBk

	RestArea(aAreaOld)

Return
