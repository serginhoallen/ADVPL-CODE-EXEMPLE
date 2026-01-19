#include "protheus.ch"
#include "topconn.ch"
// MACHADO 27/05/21
User Function MSD2460()

	Local aSC9Area :=  SC9->(GetArea())
	Local aArea    := GetArea()
	Local dDtFabic
	Private basekeep:=""
	/*If Upper(alltrim(GetEnvServer())) $ GETMV("MV_SPKENV")
		basekeep := "KEEP_MEDLIVE.."
	else
		basekeep := "KEEP_MEDLIVE_TESTES.."
	endif*/


	//Integração SPARK - Carlos Galimberti
	//Data: 28/08/2020
	/*DBSelectArea("SC9")
	DBSetOrder(12)
	IF DBSeek( xFilial("SC9")+ SD2->D2_PEDIDO+SD2->D2_ITEMPV+SD2->D2_COD)
		Reclock("SC9",.F.)
		SC9->C9_BLWMS := ""
		MsUnlock()
	Endif*/

	//Integração SPARK - Carlos Galimberti
	//Data: 08/04/2022

	if SuperGetMV("MV_SPARK",.F.)

    	u_pe_msd2460() // integração WMS.
	endif



	dDtFabic:=Posicione("SB8",3, xFilial("SB8")+ SD2->D2_COD+SD2->D2_LOCAL+RetCampo("B8_LOTECTL",SD2->D2_LOTECTL),"B8_DFABRIC")

	If Empty(dDtFabic)
		DBSelectArea("ZZ2")
		dbSetOrder(1)
		IF dbSeek(xFilial("ZZ2")+SD2->D2_COD+SD2->D2_LOTECTL+DTOS(ddatabase)) // Filial: 01 / Código: 000001 / Loja: 02
			//conout('REGISTRO ENCONTRADO NA TABELA ZZ2 SOMADO MAI UM NA QUANTIDADE')
			Reclock("ZZ2",.F.)
			ZZ2->ZZ2_QUANT:=ZZ2->ZZ2_QUANT+1
			MsUnlock()
		ELSE
			//conout('REGISTRO NÃO ENCONTRADO NA TABELA ZZ2')
			Reclock("ZZ2",.T.)
			ZZ2-> ZZ2_FILIAL:=xFilial("SD2")
			ZZ2->ZZ2_PRODUT:=SD2->D2_COD
			ZZ2->ZZ2_LOTECT:=SD2->D2_LOTECTL
			ZZ2->ZZ2_EMISSA:=ddatabase
			ZZ2->ZZ2_QUANT:=1
			MsUnlock()
		ENDIF
		ZZ2->(DbCloseArea())
		//conout('dDtFabic vazio')
		dDtFabic:=DDataBase -365
	EndIf
	Reclock("SD2",.F.)
	SD2->D2_DFABRIC := dDtFabic
	MsUnlock()
//Forço novamente o Valor D2_DFABRIC 
	If Empty(SD2->D2_DFABRIC)
		DBSelectArea("ZZ2")
		dbSetOrder(1)
		IF dbSeek(xFilial("ZZ2")+SD2->D2_COD+SD2->D2_LOTECTL+DTOS(ddatabase)) // Filial: 01 / Código: 000001 / Loja: 02
			//conout('REGISTRO ENCONTRADO NA TABELA ZZ2 SOMADO MAI UM NA QUANTIDADE')
			Reclock("ZZ2",.F.)
			ZZ2->ZZ2_QUANT:=ZZ2->ZZ2_QUANT+1
			MsUnlock()
		ELSE
			//conout('REGISTRO NÃO ENCONTRADO NA TABELA ZZ2')
			Reclock("ZZ2",.T.)
			ZZ2-> ZZ2_FILIAL:=xFilial("SD2")
			ZZ2->ZZ2_PRODUT:=SD2->D2_COD
			ZZ2->ZZ2_LOTECT:=SD2->D2_LOTECTL
			ZZ2->ZZ2_EMISSA:=ddatabase
			ZZ2->ZZ2_QUANT:=1
			MsUnlock()
		ENDIF
		ZZ2->(DbCloseArea())
		//conout('Ajustado data de fabrição')
		Reclock("SD2",.F.)
		SD2->D2_DFABRIC:=DDataBase -365
		MsUnlock()
	else
		//conout('Data de fabrição ja preechida ')

	EndIf


	// atualiza flag data e hora e registra como integrado.
	/*nStatus :=  TCSQLExec("UPDATE "+basekeep+"integracao_spark_retornos SET notafiscal = '" + SD2->D2_DOC +;
			"', serie = ' "+ SD2->D2_SERIE +"' where pedido = '"+ SD2->D2_PEDIDO + ;
			"' AND item = '"+SD2->D2_ITEMPV + "' " + IIF(SC9->(Found()), "AND ordem = '"+SC9->C9_CHVSPK+"'" , ""))
	
	
	if (nStatus < 0)
		//conout("TCSQLError() " + TCSQLError())
	endif*/
	RestArea(aSC9Area)
	RestArea(aArea)
Return

/*/{Protheus.doc} RetCampo
Função para ajustar o tamanho exato contido nos dicionarios de dados (SX3)

@param cCampo: nome do campo no dicionário de dados.
@param cConteudo: conteudo do campo para ser formatado.
@return Retorno o conteúdo esperado.

@author Carlos Galimberti
@since 25/08/2019
@version P12.1.17
/*/
Static Function RetCampo(cCampo,cConteudo)
	Local nTam := TamSX3(cCampo)[1]
Return cConteudo + space( nTam - len(cConteudo))
