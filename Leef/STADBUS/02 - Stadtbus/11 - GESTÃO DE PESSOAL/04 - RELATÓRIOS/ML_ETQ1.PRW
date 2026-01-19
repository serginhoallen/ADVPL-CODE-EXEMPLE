// Posicoes dos dados no array de Materiais
#xtranslate .NomCli    => 1
#xtranslate .DesFun    => 2
#xtranslate .DtAdmis   => 3
#xtranslate .CodCC     => 4
#xtranslate .DesCC     => 5
#xtranslate .DatDe     => 6
#xtranslate .DatAte    => 7
#xtranslate .CodMat    => 8

#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO2     บAutor  ณMicrosiga           บ Data ณ  08/03/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


/*/{Protheus.doc} ML_ETQ1
(long_description)
@author Stadtbus
@since 08/03/2006
@version 1.0
/*/User Function ML_ETQ1()

//IMPRESSAO DE ETIQUETAS
//SOMENTE PARA A EMPRESA STADTBUS(00)
//E PARA A EMPRESA CONESUL(02)
If !(SM0->M0_CODIGO $ '20/99/01/02')
	Alert("Esta impressao so pode ser gerado para as empresas Stadtbus,Colibri e Conesul. Verifique.")
	Return
EndIf

cPerg:=Padr("MLETQ1",Len(SX1->X1_GRUPO))
_ValidPerg()

If !Pergunte(cPerg,.T.)
	Return
EndIf

//INICIA A IMPRESSAO DO RELATORIO
Processa({|| _Imprime ()})

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_ETQ1   บAutor  ณMicrosiga           บ Data ณ  08/03/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _Imprime()

Local _nMaxLin := 3300
Local nX       := 0
Local nY       := 0
Local nV       := 0
Local nW       := 0
Local _nCont   := 0
Local _nCnt    := 1
Local _nImpV   := 0
Local _nTmDad  := 0
Local _xQtdVol := 0
Local _xObsVol := ""
Local aDados   := {}
Local _aData   := {}
Public oPrn

// Objetos para tamanho e tipo das fontes
oTimes8    := TFont():New("Times New Roman",,08,,.F.,,,,,.F.)
oTimes10   := TFont():New("Times New Roman",,10,,.F.,,,,,.F.)
oTimes11   := TFont():New("Times New Roman",,11,,.F.,,,,,.F.)
oTimes12   := TFont():New("Times New Roman",,12,,.F.,,,,,.F.)
oTimes13   := TFont():New("Times New Roman",,13,,.F.,,,,,.F.)
oTimes14   := TFont():New("Times New Roman",,14,,.F.,,,,,.F.)
oTimes16   := TFont():New("Times New Roman",,16,,.F.,,,,,.F.)
oTimes12N  := TFont():New("Times New Roman",,12,,.T.,,,,,.F.)
oTimes14N  := TFont():New("Times New Roman",,14,,.T.,,,,,.F.)
oTimes16N  := TFont():New("Times New Roman",,16,,.T.,,,,,.F.)
oTimes18N  := TFont():New("Times New Roman",,18,,.T.,,,,,.F.)
oTimes20N  := TFont():New("Times New Roman",,20,,.T.,,,,,.F.)
oTimes22N  := TFont():New("Times New Roman",,22,,.T.,,,,,.F.)
oTimes24N  := TFont():New("Times New Roman",,24,,.T.,,,,,.F.)
oTimes26N  := TFont():New("Times New Roman",,26,,.T.,,,,,.F.)
oTimes28N  := TFont():New("Times New Roman",,28,,.T.,,,,,.F.)
oArial18N  := TFont():New("Arial Black"    ,,18,,.T.,,,,,.F.)
oArial22N  := TFont():New("Arial Black"    ,,22,,.T.,,,,,.F.)
oArial18Ns := TFont():New("Arial Black"    ,,18,,.T.,,,,,.T.)
oArial20Ns := TFont():New("Arial Black"    ,,20,,.T.,,,,,.T.)
oArial22Ns := TFont():New("Arial Black"    ,,22,,.T.,,,,,.T.)

oPrn:=TMSPrinter():New("Etiquetas Stadtbus")
oPrn:Setup()           // Impressora Padrใo
oPrn:SetPortrait()     // ou SetLandscape()

li := _nMaxLin + 1  // Para obrigar a fazer uma quebra de folha logo de inicio.
_nPag  := 1

// Verifica se precisa quebrar pagina
If li >= (_nMaxLin - 100)
	oPrn:StartPage()
	li:=1
EndIf

//SELECIONA A ORDEM DO RELATORIO
If mv_par10 == 1
	
	DbSelectArea("SRA")
	DbSetOrder(1)
	DbSeek(xFilial("SRA")+mv_par01,.T.)
	
ElseIf mv_par10 == 2
	
	DbSelectArea("SRA")
	DbSetOrder(2)
	DbSeek(xFilial("SRA")+mv_par08+mv_par01,.T.)
	
ElseIf mv_par10 == 3
	
	DbSelectArea("SRA")
	DbSetOrder(3)
	DbSeek(xFilial("SRA")+mv_par11+mv_par01,.T.)
	
EndIf

//SEM TRATAMENTO DE FILIAL
Do While !Eof()
	
	//TESTA SE A MATRICULA ESTA NO INTERVALO INFORMADO
	If SRA->RA_MAT < mv_par01 .Or. SRA->RA_MAT > mv_par02
		DbSelectArea("SRA")
		DbSkip()
		Loop
	EndIf
	
	//TESTA O CENTRO DE CUSTO
	If SRA->RA_CC < mv_par08 .Or. SRA->RA_CC > mv_par09
		DbSelectArea("SRA")
		DbSkip()
		Loop
	EndIf
	
	//VERIFICA A SITUACAO DO FUNCIONARIO
	If !(SRA->RA_SITFOLH $ mv_par05)
		DbSelectArea("SRA")
		DbSkip()
		Loop
	EndIf
	
	//VERIFICA A CATEGORIA DO FUNCIONARIO
	If !(SRA->RA_CATFUNC $ mv_par06)
		DbSelectArea("SRA")
		DbSkip()
		Loop
	EndIf
	
	AADD(aDados, {alltrim(SRA->RA_NOME),;                                                    //MATRICULA DO FUNCIONARIO
	alltrim(fBuscaCPO("SRJ", 1, xFilial("SRJ")+SRA->RA_CODFUNC, "RJ_DESC")),;  //FUNCAO
	DTOC(SRA->RA_ADMISSA),;                                                    //DATA DE ADMISSAO
	alltrim(SRA->RA_CC),;                                                      //CENTRO DE CUSTO
	alltrim(fBuscaCPO("CTT", 1, xFilial("CTT")+SRA->RA_CC, "CTT_DESC01")),;    //NOME DO CENTRO DE CUSTO
	DTOC(mv_par03),;                                                           //PERIODO DE
	DTOC(mv_par04),;                                                           //PERIODO ATE
	alltrim(SRA->RA_MAT)})                                                     //MATRICULA
	
	DbSelectArea("SRA")
	DbSkip()
EndDo

_nTmDad := Int(round(Len(aDados)/21,1))+1

////////////////////////////
//IMPRESSAO DAS ETIQUETAS //
////////////////////////////

//QUEBRA O ARRAY EM ARRAY MENORES DE 21 COMPONENTES
If Len(aDados) > 21
	
	While _nCnt <= len(aDados)
		
		AADD(_aData, aDados[_nCnt])
		
		_nCnt := _nCnt + 1
		
		If _nCnt == Len(aDados) .Or. _nCnt % 22 == 0
			
			_ImpEtiq(@_aData)
			
		EndIf
		
		
	EndDo
	
Else
	
	_ImpEtiq(@aDados)
	
EndIf

oPrn:Preview()       // Visualiza antes de imprimir
oPrn:End()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_ETQ1   บAutor  ณMicrosiga           บ Data ณ  08/07/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _ImpEtiq(aDados,nNum)

Local nY       := 0
Local nX       := 0
Local _nPag    := 2
Local _nContLi := 1
Local _nLinI   := 0200
Local _nColI   := 0070
Local _nLinP   := 0
Local _nColP   := 0
Local _nLin1   := 0
Local _nLin2   := 0
Local _nLin3   := 0
Local _nLin4   := 0
Local _nLin5   := 0
Local _nLin6   := 0
Local aInforma := aDados

//NUMERO DE VIAS - mv_par07
Do While nX <> mv_par07
	//IMPRESSAO - AS MEDIDAS ESTAO FIXAS, POIS O CLIENTE UTILIZA
	//FORMULARIO FIXO PARA A IMPRESSAO DAS ETIQUETAS
	For nY:=1 To Len(aDados) STEP 1 //Pesquisa o Array
		
		//Controla as linhas
		If nY == 1
			
			_nLinI := 0185
			_nColI := 0070
			_nLin1 := _nLinI + 0040
			_nLin2 := _nLinI + 0080
			_nLin3 := _nLinI + 0120
			_nLin4 := _nLinI + 0160
			_nLin5 := _nLinI + 0200
			_nLin6 := _nLinI + 0240
			
			_nLinP := _nLinP + 1
			
		ElseIf nY == 2
			
			_nColI := 0830
			
			_nLinP := _nLinP + 1
			
		ElseIf nY == 3
			
			_nColI := 1610
			
			_nLinP := _nLinP + 1
			_nColP := _nColP + 1
			
		ElseIf nY == 4
			
                        _nLinI := 0640
			_nColI := 0070
			_nLin1 := _nLinI + 0040
			_nLin2 := _nLinI + 0080
			_nLin3 := _nLinI + 0120
			_nLin4 := _nLinI + 0160
			_nLin5 := _nLinI + 0200
			_nLin6 := _nLinI + 0240
			
			_nLinP := _nLinP + 1
			
		ElseIf nY == 5
			
			_nColI := 0830
			
			_nLinP := _nLinP + 1
			
		ElseIf nY == 6
			
			_nColI := 1610
			
			_nLinP := _nLinP + 1
			_nColP := _nColP + 1
			
		ElseIf nY == 7
			
                        _nLinI := 1095
			_nColI := 0070
			_nLin1 := _nLinI + 0040
			_nLin2 := _nLinI + 0080
			_nLin3 := _nLinI + 0120
			_nLin4 := _nLinI + 0160
			_nLin5 := _nLinI + 0200
			_nLin6 := _nLinI + 0240
			
			_nLinP := _nLinP + 1
			
		ElseIf nY == 8
			
			_nColI := 0830
			
			_nLinP := _nLinP + 1
			
		ElseIf nY == 9
			
			_nColI := 1615
			
			_nLinP := _nLinP + 1
			_nColP := _nColP + 1
			
		ElseIf nY == 10
			
                        _nLinI := 1550
			_nColI := 0070
			_nLin1 := _nLinI + 0040
			_nLin2 := _nLinI + 0080
			_nLin3 := _nLinI + 0120
			_nLin4 := _nLinI + 0160
			_nLin5 := _nLinI + 0200
			_nLin6 := _nLinI + 0240
			
			_nLinP := _nLinP + 1
			
		ElseIf nY == 11
			
			_nColI := 0830
			
			_nLinP := _nLinP + 1
			
		ElseIf nY == 12
			
			_nColI := 1610
			
			_nLinP := _nLinP + 1
			_nColP := _nColP + 1
			
		ElseIf nY == 13
			
                        _nLinI := 2005
			_nColI := 0070
			_nLin1 := _nLinI + 0040
			_nLin2 := _nLinI + 0080
			_nLin3 := _nLinI + 0120
			_nLin4 := _nLinI + 0160
			_nLin5 := _nLinI + 0200
			_nLin6 := _nLinI + 0240
			
			_nLinP := _nLinP + 1
			
		ElseIf nY == 14
			
			_nColI := 0830
			
			_nLinP := _nLinP + 1
			
		ElseIf nY == 15
			
			_nColI := 1610
			
			_nLinP := _nLinP + 1
			_nColP := _nColP + 1
			
		ElseIf nY == 16
			
                        _nLinI := 2460
			_nColI := 0070
			_nLin1 := _nLinI + 0040
			_nLin2 := _nLinI + 0080
			_nLin3 := _nLinI + 0120
			_nLin4 := _nLinI + 0160
			_nLin5 := _nLinI + 0200
			_nLin6 := _nLinI + 0240
			
			_nLinP := _nLinP + 1
			
		ElseIf nY == 17
			
			_nColI := 0830
			
			_nLinP := _nLinP + 1
			
		ElseIf nY == 18
			
			_nColI := 1610
			
			_nLinP := _nLinP + 1
			_nColP := _nColP + 1
			
		ElseIf nY == 19
			
                        _nLinI := 2915
			_nColI := 0070
			_nLin1 := _nLinI + 0040
			_nLin2 := _nLinI + 0080
			_nLin3 := _nLinI + 0120
			_nLin4 := _nLinI + 0160
			_nLin5 := _nLinI + 0200
			_nLin6 := _nLinI + 0240
			
			_nLinP := _nLinP + 1
			
		ElseIf nY == 20
			
			_nColI := 0830
			
			_nLinP := _nLinP + 1
			
		ElseIf nY == 21
			
			_nColI := 1610
			
			_nColP := _nColP + 1
			_nLinP := _nLinP + 1
			
		EndIf
		
		oPrn:Say( _nLinI, _nColI, "Nome: "+aDados[nY,.NomCli], oTimes10, 100 )                                //NOME DO FUNCIONARIO
		oPrn:Say( _nLin1, _nColI, "Fun็ใo: "+aDados[nY, .DesFun], oTimes10, 100)                              //FUNCAO
		oPrn:Say( _nLin2, _nColI, "Data de Admissใo: "+aDados[nY, .DtAdmis], oTimes10, 100)                   //DATA DE ADMISSAO
		oPrn:Say( _nLin3, _nColI, "CC. "+alltrim(aDados[nY, .CodCC]), oTimes10, 100 )                         //CENTRO DE CUSTO
		oPrn:Say( _nLin4, _nColI, aDados[nY, .DesCC], oTimes10, 100 )                                         //CENTRO DE CUSTO
		oPrn:Say( _nLin5, _nColI, "Perํodo de "+aDados[nY,.DatDe]+" at้ "+aDados[nY,.DatAte], oTimes10, 100 ) //PERIDO DE # ATE #
		oprn:Say( _nLin6, _nColI, "Matrํcula: "+aDados[nY,.CodMat], oTimes10, 100)                            //MATRICULA
		
		//CHEGOU NO LIMITE DA FOLHA
		//3 COLUNAS POR LINHA (7 LINHAS)
		If _nLinP == 21 .And. _nColP == 7
			
			If _nPag != 1
				oPrn:EndPage()   		// Encerra pแgina
			EndIf
			
			// Quebra a cada 10 paginas por que fica muito pesado com as figuras.
			// Deve faltar memoria, sei lah... testar com mais folhas para ver...
			If _nPag % 10 == 0
				oPrn:Preview()       // Visualiza antes de imprimir
				oPrn:End()
				oPrn:=TMSPrinter():New("Etiquetas Stadtbus")
				oPrn:SetPortrait()
			EndIf
			
			oPrn:StartPage()   // Inicia uma nova pแgina
			
			//INCREMENTA O NUMERO DE PAGINAS PARA IMPRESSAO
			_nPag++
			
			_nLinP := 0
			_nColP := 0
			
			_nLinI := -1
			_nColI := -1
			_nLin1 := -1
			_nLin2 := -1
			_nLin3 := -1
			_nLin4 := -1
			_nLin5 := -1
			_nLin6 := -1
			
		EndIf
		
	Next nY
	
	nX := nX + 1
	
EndDo

aDados := {}

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณML_ETQ1   บAutor  ณMicrosiga           บ Data ณ  08/03/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01          DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3       DEFENG3         CNT03 VAR04 DEF04     DEFSPA4          DEFENG4            CNT04 VAR05 DEF05          DEFSPA5          DEFENG5            CNT05 F3     GRPSXG
AADD(_aRegs,{cPerg, "01", "Matricula De                 ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",           "mv_par01", "",              "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",           "",           "",   "",   "",       "",              "",              "",   "",   "",              "",              "",              "",   "SRA", ""})
AADD(_aRegs,{cPerg, "02", "Matricula Ate                ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",           "mv_par02", "",              "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",           "",           "",   "",   "",       "",              "",              "",   "",   "",              "",              "",              "",   "SRA", ""})
AADD(_aRegs,{cPerg, "03", "Periodo De                   ?", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",           "mv_par03", "",              "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",           "",           "",   "",   "",       "",              "",              "",   "",   "",              "",              "",              "",      "", ""})
AADD(_aRegs,{cPerg, "04", "Periodo Ate                  ?", "",    "",    "mv_ch4", "D", 08, 0,  0,     "G", "",           "mv_par04", "",              "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",           "",           "",   "",   "",       "",              "",              "",   "",   "",              "",              "",              "",      "", ""})
AADD(_aRegs,{cPerg, "05", "Situacoes a Imp.             ?", "",    "",    "mv_ch5", "C", 05, 0,  0,     "G", "fSituacao" , "mv_par05", "",              "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",           "",           "",   "",   "",       "",     "",     "",   "",   "",   "",     "",     "",   "",    "S",   ""    ,".RHSITUA. "})
AADD(_aRegs,{cPerg, "06", "Categorias a Imp.            ?", "",    "",    "mv_ch6", "C", 15, 0,  0,     "G", "fCategoria", "mv_par06", "",              "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",           "",           "",   "",   "",       "",     "",     "",   "",   "",   "",     "",     "",   "",    "S",   ""    ,".RHCATEG. "})
AADD(_aRegs,{cPerg, "07", "Numero de Vias               ?", "",    "",    "mv_ch7", "N", 10, 0,  0,     "G", "",           "mv_par07", "",              "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",           "",           "",   "",   "",       "",              "",              "",   "",   "",              "",              "",              "",   "",    ""})
AADD(_aRegs,{cPerg, "08", "Centro de Custo De           ?", "",    "",    "mv_ch8", "C", 09, 0,  0,     "G", ""          , "mv_par08", "",              "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",           "",           "",   "",   "",       "",     "",     "",   "",   "",   "",     "",     "",   "CTT", "S",   "004" ,".RHCCDE.  "})
AADD(_aRegs,{cPerg, "09", "Centro de Custo Ate          ?", "",    "",    "mv_ch9", "C", 09, 0,  0,     "G", "NaoVazio()", "mv_par09", "",              "" ,          "",           "",   "",   "",           "",           "",           "",   "",   "",              "",           "",           "",   "",   "",       "",     "",     "",   "",   "",   "",     "",     "",   "CTT", "S",   "004" ,".RHCCAT.  "})
AADD(_aRegs,{cPerg, "10", "Ordenacao                    ?", "",    "",    "mv_cha", "N", 01, 0,  0,     "C", "",           "mv_par10", "Por Matricula", "",           "",           "",   "",   "Por C.C.+ Matr.",          "",           "",   "",   "","Por Nome+Matr.",           "",           "",   "",   "",       "",              "",              "",              "",   "",   "",              "",              "",              "",      "", ""})
AADD(_aRegs,{cPerg, "11", "Nome De                      ?", "",    "",    "mv_chb", "C", 30, 0,  0,     "G", ""          , "mv_par11", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "",    "S",   ""    ,".RHNOMED. "})
AADD(_aRegs,{cPerg, "12", "Nome Ate                     ?", "",    "",    "mv_chc", "C", 30, 0,  0,     "G", "NaoVazio()", "mv_par12", "",            "",     "",     "",   "",   "",           "",     "",     "",   "",   "",      "",     "",     "",   "",   "",        "",     "",     "",   "",   "",   "",     "",     "",   "",    "S",   ""    ,".RHNOMEA. "})

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//                   Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
//   aadd (_aHelps, {"01", {"Informe o texto do help aqui (linha 1)  ", "Informe o texto do help aqui (linha 2) ", ""Informe o texto do help aqui (linha 3) "}})  // ... pode-se criar mais linhas, se necessario.
//   aadd (_aHelps, {"02", {"Informe o texto do help aqui (linha 1)  ", "Informe o texto do help aqui (linha 2) ", ""Informe o texto do help aqui (linha 3) "}})  // ... pode-se criar mais linhas, se necessario.

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock ("SX1", .T.)
	else
		RecLock ("SX1", .F.)
	endif
	For _j := 1 to FCount ()
		
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut (_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock ()
	
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock ("SX1", .F.)
		dbdelete ()
		msunlock ()
	endif
	dbskip ()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + cPerg + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
next

restarea (_aArea)
Return
