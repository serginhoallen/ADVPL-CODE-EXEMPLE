/*
=============================================================================
北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北北?
北|=======================================================================|北
北|Funcao    |TOTvs030  | Autor | Edison Lara          | Data | 15/04/2014|北
北|=======================================================================|北
北|Descricao | Gatilho para mostrar no Browse o Cliente e Fornecedor na NF|北
北|=======================================================================|北
北|Sintaxe   |                                                            |北
北|=======================================================================|北
北|Parametros|                                                            |北
北|          |                                                            |北
北|          |                                                            |北
北|=======================================================================|北
北|Retorno   |                                                            |北
北|=======================================================================|北
北| Uso      | Especifico para o cliente                                  |北
北|=======================================================================|北
北|                          ULTIMAS ALTERACOES                           |北
北|=======================================================================|北
北|Programador | Data   | Motivo da Alteracao                             |北
北|=======================================================================|北
北|            |        |                                                 |北
北|=======================================================================|北
=============================================================================*/
User Function TOTvs030()
Local cNome := ""
Local cAreaAnt:=alias(),;
aAreaSA1:=SA1->(Getarea()),;
aAreaSA2:=SA2->(Getarea())
If  SF2->F2_TIPO$"D//B"    

	dbSelectArea("SA2")
	dbSetOrder(1)//A2_FILIAL+A2_COD+A2_LOJA
	If dbSeek(xFilial("SA2") + SF2->F2_CLIENTE + SF2->F2_LOJA)  
	
		cNome := SA2->A2_NOME 
		

	EndIf
	
Else

	dbSelectArea("SA1")
	dbSetOrder(1)//A1_FILIAL+A1_COD+A1_LOJA
	If dbSeek(xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA)  
	
		cNome := SA1->A1_NOME
	
	EndIf
	
EndIf
Restarea(aAreaSA1)
Restarea(aAreaSA2)
dbSelectArea(cAreaAnt)
Return(cNome)

