#INCLUDE "PROTHEUS.CH"
#Include "RestFul.CH"
#include "rwmake.ch"
#include "TbiConn.ch"

// #########################################################################################
// -------------------------------------------------------------------------------------- ##
// Fonte: AtuMoeda.PRW                                                                    ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                      ##
// -------------------------------------------------------------------------------------- ##
// Autor.....: Bruno Sperb & Guilherme Barrios - Sosys Business Insight       		      ##
// Data......: 03/11/2020                                                                 ##
// Objetivo..: Rotina automática para atualizar as moedas do Protheus                     ##
//			   Moedas Protheus: 1-Real 2-US Dolar 3-UFIR 4-Euro 5-IENE 6-Libra 7-MXN      ##
// 																					      ##
// #########################################################################################

User Function Atumoeda()
	
	Local cData    := ""
	Local cQuery   := ""
	Local cCampo   := ""
	Local nValDol  := 0 
	Local nValMex  := 0
	Local nValEur  := 0
	Local nValLib  := 0
	Local nValAnt  := 0
	Local nValCol  := 0
	Local nValChi  := 0
	Local nValArg  := 0
	Local nI       := 0 
	Local dConsult := Date()
	Local aValMoed := Array(3)
	Local oMoeda 
	Local oMexico
	Local oDolar 
	Local oEuro
	Local oIene
	Local oLibra
	Local oColomb
	Local oChileno
	Local oAnter
	Local oArgentina

	ConOut("Atumoeda - INICIO")

	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' TABLES 'SM2,SE1' MODULO 'FIN'
	
	If Dow(dConsult) == 2     // Se for segunda
        cData := Dtos(DataValida(dConsult - 3,.F.)) + '.csv'
    ElseIf Dow(dConsult) == 1 // Se for domingo
        cData := Dtos(DataValida(dConsult - 2,.F.)) + '.csv'
    Else                      // Se for dia normal pegar da data anterior
        cData := Dtos(DataValida(dConsult - 1,.F.)) + '.csv' 
    EndIf
	ConOut("Data do arquivo: " + cData)

	// Envia a moeda e a data para buscar a moeda no BCB
	oDolar := TabelaMoedas():new('USD',cData)
	nValDol := oDolar:BuscarMoeda()
	freeobj(oDolar)

	oEuro := TabelaMoedas():new('EUR',cData)
	nValEur := oEuro:BuscarMoeda()
	freeobj(oEuro)

	oIene := TabelaMoedas():new('JPY',cData)
	nValIen := oIene:BuscarMoeda()
	freeobj(oIene)

	oLibra := TabelaMoedas():new('GBP',cData)
	nValLib := oLibra:BuscarMoeda()
	freeobj(oLibra)

	oMexico := TabelaMoedas():new('MXN',cData) 
	nValMex := oMexico:BuscarMoeda()
	freeobj(oMexico)

	oColomb := TabelaMoedas():new('COP',cData)
	nValCol := oColomb:BuscarMoeda()
	freeobj(oColomb)

	oChileno := TabelaMoedas():new('CLP',cData)
	nValChi := oChileno:BuscarMoeda()
	freeobj(oChileno)

	oArgentina := TabelaMoedas():new('ARS',cData)
	nValArg := oArgentina:BuscarMoeda()
	freeobj(oArgentina)

	aValMoed[1] := {nValDol,nValEur,nValIen,nValLib,nValMex,nValCol,nValChi,nValArg}
	aValMoed[2] := {'2','4','5','6','7','8','9','10'}
	aValMoed[3] := {'USD','EUR','JPY','GBP','MXN','COP','CLP','ARS'}

	For nI := 1 to len(aValMoed[1])
		If aValMoed[1][nI] == 0
			ConOut("Falha ao encontrar valor da moeda "+aValMoed[2][nI])
		Else 
			oMoeda := moedas():new()
			oMoeda:cMoeda := aValMoed[2][nI] // Moeda Mexicana
			oMoeda:nvalor := aValMoed[1][nI] // Valor do dia anterior
			oMoeda:dData := date() // Data atual
			oMoeda:Cria()
			freeobj(oMoeda)
			ConOut("Moeda " + aValMoed[2][nI] + "atualizada com sucesso")
		EndIf 
	Next nI 

	IIF( Select('T_SM2')  !=0, T_SM2->(DbCLoseArea()  ), ) // Busca os últimos 7 dias
	cQuery := "SELECT * FROM " + RetSqlName("SM2") + " WHERE D_E_L_E_T_ <> '*' AND "
    cQuery += "M2_DATA BETWEEN '" + DtoS(Date()-7) + "' AND '" + DtoS(Date()) + "'" 
    dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_SM2", .T., .T. )
    ConOut(cQuery)
    
    While T_SM2->(!eof())
        
		DbSelectArea("SM2")
	    DbSetOrder(1) 
        If DbSeek( T_SM2->M2_DATA )
			For nI := 1 to len(aValMoed[2])
				cCampo := "M2_MOEDA"
				cCampo += aValMoed[2][nI]
				if SM2->&cCampo == 0
					cData := ""

					If Dow(StoD(T_SM2->M2_DATA)) == 2     // Se for segunda
    				    cData := Dtos(DataValida(StoD(T_SM2->M2_DATA) - 3,.F.)) + '.csv'
    				ElseIf Dow(StoD(T_SM2->M2_DATA)) == 1 // Se for domingo
    				    cData := Dtos(DataValida(StoD(T_SM2->M2_DATA) - 2,.F.)) + '.csv'
    				Else                                  // Se for dia normal pegar da data anterior
    				    cData := Dtos(DataValida(StoD(T_SM2->M2_DATA) - 1,.F.)) + '.csv' 
    				EndIf

					oAnter := TabelaMoedas():new(aValMoed[3][nI],cData) // Envia a moeda e a data para buscar a moeda no BCB
					nValAnt := oAnter:BuscarMoeda()
					freeobj(oAnter)

					oMoeda := moedas():new()
					oMoeda:cMoeda := aValMoed[2][nI]     // Moeda
					oMoeda:nvalor := nValAnt             // Valor do dia anterior
					oMoeda:dData := StoD(T_SM2->M2_DATA) // Data do registro
					oMoeda:Cria()
					freeobj(oMoeda)
					ConOut("Moeda " + aValMoed[2][nI] + " atualizada com sucesso no dia "+cData)
				Else
					ConOut("Moeda ja atualizada")
				EndIf  
			Next nI 
        else
            ConOut("Data nao encontrada")
        Endif 
        T_SM2->( dbskip() )
    EndDo
	RESET ENVIRONMENT

	IF(SE1->EI_TIPODOC=="I6", SEI->EI_VALOR,(IF(SE1->EI_TIPODOC=="I7", (SEI->EI_VALOR)*-1,0)))
return

