	#include "rwmake.ch"
	
	// 	Programa:	rh_atest
	//	Autor:		Alexandre Dalpiaz / claudioir
	//	Data:		12/06/06
	//	Uso:		
	//	Funcao:		Geracao das Horas de Atestado
	
	//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

/*/{Protheus.doc} rh_at
Geracao das Horas de Atestado
@author Stadtbus
@since 	12/06/2006
@version 1.0
/*/	User Function rh_at()
	////////////////////////
	cPerg:=Padr("RHVERB",Len(SX1->X1_GRUPO))
	_ValidPerg()
	Pergunte(cPerg,.F.)
	@ 100, 000 TO 350, 500 DIALOG oDlg1 TITLE "Ajuste de Verbas para funcionarios - CONESUL"
	@ 015, 002 To 080, 248
	@ 025, 023 Say "Este Programa Tem Como Objetivo Realizar a Geracao das Verbas dos Func. "
	@ 040, 023 Say "Esta rotina deve sempre ser gerada apos o Calculo Mensal do Ponto       "
	@ 055, 023 Say "Serao geradas as horas referente ao periodo em aberto                   "
	@ 100, 120 BmpButton Type 5 Action Pergunte(cPerg)
	@ 100, 160 BmpButton Type 1 Action (Processa({||ML_TXT0()},"Processando Conesul"),oDlg1:End())
	@ 100, 200 BmpButton Type 2 Action Close(oDlg1)
	ACTIVATE DIALOG oDlg1 centered
	
	
	Return(nil)

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function ML_TXT0()
/////////////////////////

_xVerb1   := 0.00
_xVerb2   := 0.00
_xTotal   := 0.00
_xAtest:=  0
_xAtest1:= 0
_xAtest2:= 0
_xAtest3:= 0
_xAtest4:= 0

DbSelectArea("SRA")
DbSetOrder(1)
DbGoTop()

ProcRegua(RecCount())	
DbGoTop()

//DbSeek(xFilial("SRA")+mv_par01,.T.)

Do while !eof()
	
	If SRA->RA_MAT < MV_PAR01
		IncProc()
	   DbSelectArea("SRA")
	   DbSkip()
	   Loop
	EndIf
	
	If SRA->RA_MAT > MV_PAR02
		IncProc()
		DbSelectArea("SRA")
		DbSkip()
		Loop
	EndIf
	
	If SRA->RA_SITFOLH == "D"
		IncProc()
		DbSelectArea("SRA")
		DbSkip()
		Loop
	EndIf

	IncProc("Gerando verbas para " + SRA->RA_NOME)
	
    _xmat:=sra->ra_mat
    _xCC:=sra->ra_cc
	DbSelectArea("SPB")
	DbSetOrder(1)
	DbSeek(SRA->RA_FILIAL + SRA->RA_MAT, .T.)
	Do While !eof() .and. SRA->RA_FILIAL + SRA->RA_MAT == SPB->PB_FILIAL + SPB->PB_MAT
		
		//HORAS NEGATIVAS
		If SPB->PB_PD = "853"
		    _xVerb1 := _xVerb1 + SPB->PB_HORAS
		    
		    RecLock("SPB",.F.)
		    DbDelete()
		    MSUnlock()
		EndIf
		
		//HORAS POSITIVAS
		If SPB->PB_PD = "852"
		   _xVerb2 := _xVerb2 + SPB->PB_HORAS
	   
		   RecLock("SPB",.F.)
		   DbDelete()
		   MSUnlock()
		EndIf
		
		If SPB->PB_PD = "757"
		   RecLock("SPB",.F.)
		   DbDelete()
		   MSUnlock()
		Endif
		
		DbSelectArea("SPB")
		DbSkip()
		
	EndDo
	
	_xTotal := (_xVerb2 - _xVerb1)
	
	//GRAVA NA SPB CONFORME
	//DEFINIDO COM CLIENTE
	If _xTotal <> 0
	   DbSelectArea("SPB")
	   DbSetOrder(1)
	   DbSeek(SRA->RA_FILIAL + SRA->RA_MAT, .T.)
	   
       RECLOCK("SPB", .T.)
	
		SPB->PB_FILIAL := SRA->RA_FILIAL
		SPB->PB_MAT    := SRA->RA_MAT
		SPB->PB_TIPO1  := "H"
		//CONFORME O VALOR CRIA UMA VERBA DIFERENTE
		If _xTotal > 0
		   SPB->PB_PD  :="105" //POSITIVO
		ElseIf _xTotal < 0 
		_xTotal:= _xtotal*-1.00
		   SPB->PB_PD  :="503" //NEGATIVO
		EndIf
		SPB->PB_HORAS  += _xTotal
		SPB->PB_TIPO2  := "G"
		SPB->PB_DATA   := mv_par04
		SPB->PB_CC     := SRA->RA_CC
		
		MSUnlock()
	EndIf

	//Gera Atestado
	//20090626/20090725
	_xDataini:=STOD(substr(GETMV("MV_PAPONTA"),1,8))
	_xDatafim:=STOD(substr(GETMV("MV_PAPONTA"),10,8))
	
	DbSelectarea("SPK")
	DbSetOrder(2)
	DbSeek(xFilial("SPK")+_xMat,.f.)
	
	Do While !eof() .and. SPK->PK_MAT == _xMat
		
		If SPK->PK_DATA < _xDataini .or. SPK->PK_DATA > _xDatafim
			DbSelectArea("SPK")
			DbSkip()
			Loop
		Endif
		
		If SPK->PK_CODABO <> "252"
			DbSelectArea("SPK")
			DbSkip()
			Loop
		Endif
		
		
		_xAtest:=INT(SPK->PK_HRSABO)
		_xAtest1:=SPK->PK_HRSABO - _xAtest
		_xAtest2:=((_xAtest1 / 60)*100)
		_xAtest3:=_xAtest2+_xAtest
		_xAtest4:=_xAtest4+_xAtest3
		
		DbSelectArea("SPK")
		DbSkip()
	EnDDo
	
	If _xAtest4 > 0
		
		DbSelectArea("SPB")
		DbSetOrder(1)
		DbSeek(xFilial("SPB")+_xMat+"252",.F.)
		
		If Found()
			Reclock("SPB",.F.)
		Else
			Reclock("SPB",.T.)
		Endif
		
		SPB->PB_FILIAL := xFilial("SPB")
		SPB->PB_MAT    := _xMat
		SPB->PB_PD     := "252"
		SPB->PB_TIPO1  := "H"
		SPB->PB_HORAS  := _xAtest4
		SPB->PB_VALOR  := 0
		SPB->PB_DATA   := _xDatafim
		SPB->PB_CC     := _xCC
		SPB->PB_TIPO2  := "G"
		
		msunlock()
	Endif

	DbSelectArea("SRA")
	DbSkip()
	_xVerb1   := 0.00
    _xVerb2   := 0.00
    _xTotal   := 0.00
	_xAtest:=  0
	_xAtest1:= 0
	_xAtest2:= 0
	_xAtest3:= 0
	_xAtest4:= 0
	
EnDDo

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function _ValidPerg
/////////////////////////
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aAdd(aRegs,{cPerg,"01","Matricula De       ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SRA","",""})
aAdd(aRegs,{cPerg,"02","Matricula Ate      ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SRA","",""})
aAdd(aRegs,{cPerg,"03","Periodo Inicial    ?","","","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"04","Periodo Final      ?","","","mv_ch4","D",08,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	RecLock("SX1",!DbSeek(cPerg+aRegs[i,2]))
	For j:=1 to FCount()
		If j <= Len(aRegs[i]) .and. !(left(alltrim(FieldName(j)),6) $ 'X1_PRE/X1_CNT')
			FieldPut(j,aRegs[i,j])
		EndIf
	Next
	MsUnlock()
Next
DbSelectArea(cAlias)
Return


