#INCLUDE "TOTVS.CH"
#INCLUDE "MSOBJECT.CH"
#INCLUDE "PRICING.CH" 

#DEFINE POS_ARRAY_CON 10

CLASS TOTAIS     

	DATA aTotais  		AS ARRAY
	DATA aItens     	AS ARRAY
	DATA oAcessorios    AS OBJECT
	DATA oEquipamento   AS OBJECT
	
	METHOD new()
	METHOD totalCalculo()	

ENDCLASS  
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | new  | Autor: Samuel Schneider ||Data |12/03/19  		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | new - Contrutor da Classe								   |||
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
METHOD new() CLASS TOTAIS
	::oAcessorios  := ACESSORIOS():New()
	::oEquipamento := EQUIPAMENTO():New()
	::aTotais 	   := {} 
	::aItens       := {}
RETURN
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | TotalCalculo  | Autor: Samuel Schneider ||Data |12/03/19   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | TotalCalculo - Retorna Total de equipamentos			   |||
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
METHOD TotalCalculo(aList) CLASS Totais

	Local nX          as Numeric
	Local nY          as Numeric
	Local nVlrEqp     as Numeric
	Local nVal        as Numeric
	Local nVlrTot     as Numeric
	Local nQtdTotal   as Numeric
	Local nVlrCon     as Numeric
	Local nVlrAce     as Numeric
	Local nTotCon     as Numeric
	Local nPosNew     as Numeric
	Local aAcessor    as Array   
	Local aEquipa     as Array
	Local aEqueps     as Array 
	Local cCodMaq     as character
	Local oGreen      as Object

	oGreen 	  := U_RetResourceObj("BR_VERDE")
	nX        := 0
	nY        := 0
	nVlrEqp   := 0
	nVal      := 0
	nVlrTot   := 0
	nQtdTotal := 0
	nVlrCon   := 0
	nVlrAce   := 0
	nTotCon   := 0
	aAcessor  := {}
	aEquipa   := {} 
	cCodMaq   := ""
	aEqueps   := {}
	::aTotais:={}
	//preciso somar os valores para equipamentos + exames iguais
	// mesma maquina porem exames diferentes

	For a := 1 To len(aList)
		If a == 1
			aadd(aEqueps,aList[a])
		ElseIf aScan(aEqueps,{|x| Alltrim(x[1]) == Alltrim(aList[a,1]) }) > 0
			nPosNew := aScan(aEqueps,{|x|Alltrim(x[1]) == Alltrim(aList[a,1]) }) 
			aEqueps[nPosNew,6]+= aList[a,6]
			aEqueps[nPosNew,3]+=','+aList[a,3]
			If Valtype(aEqueps[nPosNew,POS_ARRAY_CON] ) == 'A' 
				For nY := 1 to len(aList[a,POS_ARRAY_CON])
					aadd(aEqueps[nPosNew,POS_ARRAY_CON],aList[a,POS_ARRAY_CON,nY])
				Next nY
			EndIf
		Else
			aadd(aEqueps,aList[a])	 
		EndIf
	Next a

	aList := {}
	aList := aClone(aEqueps)

	For nX := 1 To Len(aList)
	
		//-------- A C E S S O R I O S ----------  
		::oAcessorios:aAcessorios := {}
		::oAcessorios:cSelect	  := ""
	    aAcessor := ::oAcessorios:getAcessorios(aList[nX,1])		
		cCodMaq  := ::oAcessorios:getCodProdEqp(aList[nX,1])
		//-------- A C E S S O R I O S ----------
		
		aList[nX,4] := 0
		aList[nX,5] := 0
		nVlrEqp := aList[nX,4] * aList[nX,5] 
	
		If Valtype(aList[nX,POS_ARRAY_CON] ) == 'A' 
			For nY := 1 To Len(aList[nX,POS_ARRAY_CON] )
				//If !aList[nX,POS_ARRAY_CON,nY,3] $ 'CALIBRADOR|CONTROLE'
					nVal       := aList[nX,POS_ARRAY_CON,nY,4] * aList[nX,POS_ARRAY_CON,nY,7] 
					nVlrTot    += nVal
					nQtdTotal  += aList[nX,POS_ARRAY_CON,nY,4] 
					nVlrCon    += aList[nX,POS_ARRAY_CON,nY,7] 
				//EndIf
			Next nY
			
			//aEval(aList[nX,POS_ARRAY_CON],{|x| IIF( !X[3] $ 'CALIBRADOR|CONTROLE',nTotCon++,.F. )})
			aEval(aList[nX,POS_ARRAY_CON],{|x| nTotCon++ })
			aEval(aAcessor,{|x| nVlrAce += x[5]})
			nVlrTot  += nvlrEqp// + nVlrAce
			
			
			aAdd(::aTotais ,{.F.,;         //[1]
				             oGreen,;      //[2]
				             aList[nX,1],; //[3]
				             aList[nX,2],; //[4]
				             aList[nX,5],; //[5]
				             aList[nX,4],; //[6]
				             nTotCon,;     //[7]
				             nQtdTotal,;   //[8]
				             nVlrCon,;     //[9]
				             nVlrAce,;     //[10]
				             nVlrTot,;     //[11]
				             0,;           //[12]
				             aAcessor,;    //[13]
				             aAcessor,;    //[14]
				             cCodMaq,;     //[15]
				             aEquipa,;     //[16]
				             aEquipa,;     //[17]
				             0,;           //[18]
				             nVlrCon,;     //[19]
				             nVlrTot})     //[20]
			nVlrTot    := 0
			nQtdTotal  := 0
			nVlrCon    := 0
			nTotCon    := 0
			nVlrAce    := 0
			aAcessor   := {} 
			aEquipa    := {}
					              
				
		EndIf
	
	Next nX
	
RETURN ::aTotais