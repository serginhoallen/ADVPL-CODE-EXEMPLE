#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MTA455SLD
//Ponto de entrada para ajustar os Lotes para liberação do item na SC9
@author Marcelo Alberto Lauschner
@since 15/07/2018
@version 1.0
@return aRetSaldo	, Array com os lotes e quantidades conforme separado no WMS 
@type User Function
/*/
User function MTA455SLD()
	//nOpcA, aSaldos 
	// Variável Array
	Local	aSaldos		:= ParamIxb[2]
	Local	aRetSaldo	:= {}
	Local	aAreaOld	:= GetArea()
	// Variável Numérica
	Local	nOpcA		:= ParamIxb[1]
	// Variável Numérica de Loop
	// Variável Lógica
	Local	lRetOk		:= .T.
	
	//SC6->C6_LOTECTL := aSaldos[nX][1]
	//SC6->C6_NUMLOTE := aSaldos[nX][2]
	//SC6->C6_LOCALIZ := aSaldos[nX][3]
	//SC6->C6_NUMSERI := aSaldos[nX][4]
	//SC6->C6_DTVALID := aSaldos[nX][7]
	//SC6->C6_POTENCI := aSaldos[nX][6]
	//ConOut("aSaldos",aSaldos)
	// Se a chamada estiver dentro da rotina AGWMSA09 - Fatura Retorno WMS Spark
	If IsInCallStack("U_AGWMSA12") .And. Type("aLoteXQtd") == "A" 
		lRetOk	:= .F. 
		aRetSaldo	:= sfSldLote()
		If Len(aRetSaldo) > 0
			lRetOk	:= .T. 
		Endif
	Else
		aRetSaldo	:= aClone(aSaldos)
	Endif							
	
	//BLOCO INCLUIDO POR: Carlos Galimberti - 20/10/2022
	if SuperGetMV("MV_SPARK",.F.)

		U_PE_mta440c9() // integração SPARK
	endif

	RestArea(aAreaOld)
	
Return {lRetOk,aRetSaldo}


/*/{Protheus.doc} sfSldLote
//Verifica quais Lotes podem ser usados para liberar o item do pedido de venda. 
@author Marcelo Alberto Lauschner
@since 24/11/2018
@version 1.0
@return aRetLotes, Lotes disponívels para serem usados na liberação de estoque automática do pedido

@type Static Function
/*/
Static Function sfSldLote()
	
	Local 	lLote		:= (SuperGetMv("MV_SELPLOT",.F.,"2") == "1")
	Local 	lWmsNew		:= SuperGetMV("MV_WMSNEW",.F.,.F.)
	Local 	lInfoWms	:= (IntDL(SC9->C9_PRODUTO) .And. !Empty(SC9->C9_SERVIC))
	Local 	lUsaVenc   	:= IIf(!Empty(SC9->C9_LOTECTL+SC9->C9_NUMLOTE),.T.,(SuperGetMv('MV_LOTVENC')=='S'))
	Local 	lVldDtLote 	:= SuperGetMV("MV_VLDLOTE",.F.,.T.)
	Local 	aSaldos 	:= SldPorLote(SC9->C9_PRODUTO,SC9->C9_LOCAL,SaldoSb2(nil,.F.),0,Iif(lLote,Nil,SC9->C9_LOTECTL),Iif(lLote,Nil,SC9->C9_NUMLOTE),IIf(!(lWmsNew .And. lInfoWms),SC6->C6_LOCALIZ, Nil),SC6->C6_NUMSERI,NIL,NIL,NIL,lUsaVenc,,,IIf(lVldDtLote,dDataBase,Nil),lInfoWms)
	Local	aRetLotes	:= {}
	Local	iX,iZ 
	
	For iX := 1 To Len(aSaldos)
		For iZ := 1 To Len(aLoteXQtd)
		
			If Alltrim(aLoteXQtd[iZ,1]) == Alltrim(SC9->C9_PRODUTO) .And. Alltrim(aSaldos[iX][01]) == Alltrim(aLoteXQtd[iZ,2])
				
				Aadd(aRetLotes,{aSaldos[iX][1],aSaldos[iX][2],aSaldos[iX][3],aSaldos[iX][4], aLoteXQtd[iZ,4],aSaldos[iX][12],aSaldos[iX][7]})
				
			Endif
		Next
	Next
	
Return aRetLotes 


