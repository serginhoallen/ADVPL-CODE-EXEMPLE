#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³U_CRIASXE ³ Autor ³ Expedito Mendonca Jr. ³ Data ³ 20/03/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Este ponto de entrada eh acionado toda vez que o license     ³±±
±±³          ³ server eh reiniciado, com o objetivo de determinar o proximo ³±±
±±³          ³ numero disponivel das tabelas que possuem tratamentos        ³±±
±±³          ³ especificos ou excecoes nos campos de numeracao sequencial   ³±±
±±³          ³ automatica (Getsxenum).                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                             				        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CriaSXE()
Local cAreaAnt := Alias()
Local aAreaTmp, nTam, cProxNum
Local cAlias := PARAMIXB[1], cCampo := Alltrim(PARAMIXB[2])
                          
//If cEmpAnt == "01"
	
	If cAlias == "SA2" .and. (cCampo == "A2_COD" .or. cCampo == NIL .or. Empty(cCampo))
	
		// Tamanho do campo
		nTam := TamSx3("A2_COD")[1]
	                   
		// Salva o ambiente
		dbSelectArea("SA2")
		aAreaTmp := Getarea()
	
		// Calcula o proximo numero
		dbSetOrder(1)
		dbSeek(xFilial("SA2")+Replicate("9",nTam),.T.)
		dbSkip(-1)
		cProxNum := strzero( Val(SA2->A2_COD) + 1 , nTam )
	
		// Restaura o ambiente nesta area
		Restarea(aAreaTmp)

	Endif                 
	
//Endif

// Restaura o ambiente
dbSelectArea(cAreaAnt)

Return cProxNum