#include 'totvs.ch'

/*/{Protheus.doc} MATR930A
O ponto de entrada MATR930A permite a alteração ou complemento das observações do Livro Regime de Processamento de Dados.
@type function
@author Bruno Silva
@since 02/02/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/User Function MATR930A()
		
	Local aOBSERV := ParamIXB[1]  //Array contendo as observações geradas no sistema
	//aOBSERV[1][1] => Observação a ser impressa                                                            
	//aOBSERV[1][2] => .T.  - Imprime no Relatório   e .F. - Não Imprime no Relatório
	Local cRazSocial := ""	
	
	SF1->(dbSetOrder(1))
 	SF2->(dbSetOrder(1))
 	
 	cChavee := (cArqTemp)->F3_FILIAL + PadR((cArqTemp)->F3_NFISCAL, TamSX3('F1_DOC')[1]) + PadR((cArqTemp)->F3_SERIE, TamSX3('F1_SERIE')[1]) +;
 	PadR((cArqTemp)->F3_CLIEFOR, TamSX3('F1_FORNECE')[1]) + PadR((cArqTemp)->F3_LOJA, TamSX3('F1_LOJA')[1])
 	//Alert(cChavee)
 	//MemoWrite('c:\temp\MATR930A_F1_DOC_'+SF1->F1_DOC+'_F2_DOC_'+SF2->F2_DOC+'_ARQTMP_'+(cArqTemp)->F3_NFISCAL+'_'+FWTimeStamp(1)+'.txt', cChavee)

	 If SF1->(MsSeek(cChavee)) 
   		If SF1->F1_TIPO =="D" .or. SF1->F1_TIPO =="B"
   			cRazSocial := Alltrim(Posicione("SA1",1,xFilial("SA1") + (cArqTemp)->(F3_CLIEFOR + F3_LOJA), "A1_NOME"))
   		Else
   			cRazSocial := Alltrim(Posicione("SA2",1,xFilial("SA2") + (cArqTemp)->(F3_CLIEFOR + F3_LOJA), "A2_NOME"))
 	 	EndIf
 	 ElseIf SF2->(MsSeek(cChavee))
  		If SF2->F2_TIPO =="D" .or. SF2->F2_TIPO =="B"
   			cRazSocial := Alltrim(Posicione("SA2",1,xFilial("SA2") + (cArqTemp)->(F3_CLIEFOR + F3_LOJA), "A2_NOME"))
   		Else
   			cRazSocial := Alltrim(Posicione("SA1",1,xFilial("SA1") + (cArqTemp)->(F3_CLIEFOR + F3_LOJA), "A1_NOME"))
 	 	EndIf
 	 Else
 		cRazSocial :=''
 	 EndIf
	
	//U_ShowTRB(cArqTemp)
	/*
	If SubStr((cArqTemp)->F3_CFO,1,1) $ '1,2,3' // NF Entrada
	//IF ! (cArqTemp)->F3_TIPO $ "DB"
		cRazSocial := Alltrim(Posicione("SA2",1,xFilial("SA2") + (cArqTemp)->(F3_CLIEFOR + F3_LOJA), "A2_NOME"))
	Else//If SubStr((cArqTemp)->F3_CFO,1,1) $ '4,5,6' // NF Saida
		cRazSocial := Alltrim(Posicione("SA1",1,xFilial("SA1") + (cArqTemp)->(F3_CLIEFOR + F3_LOJA), "A1_NOME"))
	EndIf	
		*/
	If ! Empty(cRazSocial)  //.and. (MV_PAR03 == 1 .Or. MV_PAR03 == 2) 
		AADD(aOBSERV,{cRazSocial,.T.})   		
	Endif	  	  
	 
Return aOBSERV
