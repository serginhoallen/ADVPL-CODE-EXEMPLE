#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT042  ³ Autor ³ Silvio Cazela         ³ Data ³ 27.07.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Posicao Geral de Clientes                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

/*
Historico das alteracoes:
06/07/2006 - Intervalo da data de cadastramento reativado - Eleandro


*/


User Function KFAT042()        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

cPerg    := Padr("KFT052",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.F.)

cbcont      := 0
li          := 80
m_pag       := 01
tamanho     :="M"
cString     := "SA1"
cbtxt       := space(10)
wnrel       := "KFAT042"
nomeprog    := wnrel
titulo      := "Posicao Geral de Clientes"
cDesc1      := OEMTOANSI("Relacao de Posicao Geral de Clientes.")
cDesc2      := OEMTOANSI(" ")
cDesc3      := OEMTOANSI("Especifico Kibon")
cabec1      := "CANAL DE DISTRIBUICAO          POT     G E R A L       K I B O N     O U T R A     N E S T L E     T O T A L"
cabec2      := ""
aReturn     := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
wnrel       :=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.)
lAbortPrint := .F.
cCancel     := "*** Cancelado Pelo Operador ***"

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif            

_lTemDados := .t.

Processa( { || _GeraInf() } )

If _lTemDados
	RptStatus({|lAbortPrint|_ImpEst()})
EndIf

Set device to screen
If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()


Return



*************************
static Function _GeraInf  
*************************

CHKFILE("AA3",.T.)

ProcRegua(3)
IncProc()

//cQueryX := "SELECT A1.A1_CANAL,A1.A1_EXCLUSI," //A1.A1_POTENCI 
cQueryX := "SELECT A1.A1_CODCAN,A1.A1_EXCLUSI," //A1.A1_POTENCI
cQueryX := cQueryX + " COUNT(A1.A1_COD) AS QUANT, MAX(A1_VEND) A1_VEND "
cQueryX := cQueryX + " FROM SA1010 A1 "
cQueryX := cQueryX + " WHERE A1.D_E_L_E_T_ <> '*' "
cQueryX := cQueryX + " AND A1.A1_FILIAL = '"+XFILIAL("SA1")+"' "
//cQueryX := cQueryX + " AND A1.A1_CANAL <> ''"   
cQueryX := cQueryX + " AND A1.A1_CODCAN <> ''"
//cQueryX := cQueryX + " AND A1.A1_POTENCI <> ''"
cQueryX := cQueryX + " AND (A1.A1_POSFREG = 'S' "
cQueryX := cQueryX + " AND A1.A1_DTCAD <= '" + dtos(MV_PAR10) + "' "
cQueryX := cQueryX + "  OR A1.A1_POSFREG = 'N' "
cQueryX := cQueryX + " AND A1.A1_DTCANC > '" + dtos(MV_PAR10) + "' )"
//cQueryX := cQueryX + " AND A1.A1_CANAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"   
cQueryX := cQueryX + " AND A1.A1_CODCAN BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
cQueryX := cQueryX + " AND A1.A1_VEND  BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"'"

If ( mv_par06 <> 3 )
    if mv_par06 == 1
	   _cQueryX := _cQueryX + " AND A1.A1_EXCLUSI =  'K' "
	elseif mv_par06 == 2   
	   _cQueryX := _cQueryX + " AND A1.A1_EXCLUSI <> 'K' "
	endif
EndIf

If !empty(mv_par07)
	cQueryX := cQueryX + " AND (A1_COD + A1_LOJA BETWEEN '" + substr(mv_par07,1,8) + "' AND '" + substr(mv_par07,10,8) + "'"
	If !empty(mv_par08)
		cQueryX := cQueryX + " OR A1_COD + A1_LOJA BETWEEN '" + substr(mv_par08,1,8) + "' AND '" + substr(mv_par08,10,8) + "'"
		If !empty(mv_par09)
			cQueryX := cQueryX + " OR A1_COD + A1_LOJA BETWEEN '" + substr(mv_par09,1,8) + "' AND '" + substr(mv_par09,10,8) + "'"
		EndIf
	EndIf
	cQueryX := cQueryX + ' ) "
EndIf

cQueryX := cQueryX + " GROUP BY A1.A1_CODCAN,  A1.A1_EXCLUSI" //A1.A1_POTENCI,
cQueryX := cQueryX + " ORDER BY A1.A1_CODCAN,  A1.A1_EXCLUSI" //A1.A1_POTENCI,

_cquery  := changequery(cQueryX)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery), "TRB", .T., .F.)
If eof()
	MsgBox('Nao ha dados gerados para os parametros informados','ATENCAO!!!','STOP')
	DbCloseArea()
	_lTemDados := .f.
	Return      
EndIf	



// alteracoes (parte do total geral)

_cQueryX := "SELECT A1.A1_VEND,  COUNT(A1.A1_COD) AS QUANT " //A1.A1_POTENCI,
_cQueryX := _cQueryX + " FROM SA1010 A1 "
_cQueryX := _cQueryX + " WHERE A1.D_E_L_E_T_ <> '*' "
_cQueryX := _cQueryX + "  AND A1.A1_FILIAL = '" + XFILIAL("SA1") + "' "
_cQueryX := _cQueryX + "  AND A1.A1_CODCAN <> ''"
//_cQueryX := _cQueryX + "  AND A1.A1_POTENCI <> ''"
_cQueryX := _cQueryX + "  AND (A1.A1_POSFREG = 'S' "
_cQueryX := _cQueryX + "  AND A1.A1_DTCAD <= '" + dtos(MV_PAR10) + "' "
_cQueryX := _cQueryX + "   OR A1.A1_POSFREG = 'N' "
_cQueryX := _cQueryX + "  AND A1.A1_DTCANC > '" + dtos(MV_PAR10) + "' )"
_cQueryX := _cQueryX + "  AND A1_CODAN   BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
_cQueryX := _cQueryX + "  AND A1.A1_VEND BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"'"

If ( mv_par06 <> 3 )
    if mv_par06 == 1
	   _cQueryX := _cQueryX + " AND A1.A1_EXCLUSI =  'K' "
	elseif mv_par06 == 2   
	   _cQueryX := _cQueryX + " AND A1.A1_EXCLUSI <> 'K' "
	endif
EndIf

If !empty(mv_par07)
	_cQueryX := _cQueryX + " AND (A1_COD + A1_LOJA BETWEEN '" + substr(mv_par07,1,8) + "' AND '" + substr(mv_par07,10,8) + "'"
	If !empty(mv_par08)
		_cQueryX := _cQueryX + " OR A1_COD + A1_LOJA BETWEEN '" + substr(mv_par08,1,8) + "' AND '" + substr(mv_par08,10,8) + "'"
		If !empty(mv_par09)
			_cQueryX := _cQueryX + " OR A1_COD + A1_LOJA BETWEEN '" + substr(mv_par09,1,8) + "' AND '" + substr(mv_par09,10,8) + "'"
		EndIf
	EndIf
	_cQueryX := _cQueryX + ' ) '
EndIf

_cQueryX := _cqueryx + " GROUP BY A1.A1_VEND " //, A1.A1_POTENCI
_cQueryX := _cqueryx + " ORDER BY A1.A1_VEND " //, A1.A1_POTENCI 


_cquery  := changequery(_cQueryX)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,_cQuery), "IMP", .T., .F.)
If eof()
	MsgBox('Nao ha dados gerados para os parametros informados','ATENCAO!!!','STOP')
	DbCloseArea()
	_lTemDados := .f.
	Return      
EndIf	

Return(.T.)




//---------------------
static Function _ImpEst

DbSelectArea("TRB")

xTotEx := 0
xTot   := {0,0,0}
xSG    := {0,0,0}
xTG    := {0,0,0}
xSK    := {0,0,0}
xTK    := {0,0,0}
xSO    := {0,0,0}
xTO    := {0,0,0}
xSY    := {0,0,0}
xTY    := {0,0,0}
xChv   := Space(02)
xPot   := Space(02)
xEx    := A1_EXCLUSI

_aEstru := {}
aAdd(_aEstru,{'VEND','C',6,0})
aAdd(_aEstru,{'QTDA','N',4,0})
aAdd(_aEstru,{'QTDB','N',4,0})
aAdd(_aEstru,{'QTDC','N',4,0})
aAdd(_aEstru,{'QTDD','N',4,0})
aAdd(_aEstru,{'QTDE','N',4,0})

_cArq := CriaTrab(_aEstru,.t.)

DbSelectArea("TRB")
DbGoTop()                               

_ntotger:=_ntotkib:=_ntotout:=_ntotnes:=0

Do While !EOF()

	IncProc()
	
	If lAbortPrint
		Li := Li+1
		@ Li,000 psay cCancel
		exit
	EndIf
	
	If Li>58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
		li := 8
	Endif                                                        
	
	If xChv <> A1_CODCAN                                                             
		@ li,000 Psay A1_CODCAN+" - "+subs(Posicione('SX5',1,xFilial('SX5') + 'ZE' + ALLTRIM(A1_CODCAN), 'X5_DESCRI'),1,22)
		xChv := A1_CODCAN
	Endif
	
	//If xPot <> A1_POTENCI
	//	@li,032 Psay A1_POTENCI
	//	xPot := A1_POTENCI
	//Endif
	
	Do Case
		Case !(A1_EXCLUSI $ 'KOY')      //A1_EXCLUSI == "G"
			xCol := 35
			xSG[3]  := xSG[3] + QUANT
            _ntotger:=_ntotger+ QUANT

		Case A1_EXCLUSI == "K"
			xCol := 50
			xSK[3]  := xSK[3] + QUANT
            _ntotkib:=_ntotkib+ QUANT
            
		Case A1_EXCLUSI == "O"
			xCol := 65
			xSO[3]  := xSO[3] + QUANT
            _ntotout:=_ntotout+ QUANT
            
		Case A1_EXCLUSI == "Y"
			xCol := 80
			xSY[3]  := xSY[3] + QUANT
            _ntotnes:=_ntotnes+ QUANT
            						
	EndCase
	
	//@li,xCol Psay QUANT Picture "9999"
	
	xTot[3] := xTot[3] + QUANT
	
	xTotEx := xTotEx + QUANT
	DbSkip()
	

	If A1_EXCLUSI <> xEx  .or. xChv <> A1_CODCAN //.or. A1_POTENCI <> xPot
		Do Case
			Case !(xEx $ 'KOY') // xEx == "G"
				xxx := 45
			Case xEx == "K"
				xxx := 60
			Case xEx == "O"
				xxx := 75
			Case xEx == "Y"
				xxx := 90
		EndCase
		
		@ li,xxx psay xTotEx Picture "9999"
		xEx    := A1_EXCLUSI
		xTotEx := 0   
			
	Endif
	
	//If A1_POTENCI <> xPot
  	    //@ li,105 psay iif(xTot[3]>0,xTot[3],"") Picture "9999"
  	    
   //     @ li, 105 PSAY (_ntotger+_ntotkib+_ntotout+_ntotnes) picture "9999"
   //     _ntotger:=_ntotkib:=_ntotout:=_ntotnes:=0
 	    
   //     xTot := {0,0,0}
  	//	  li := li + 1  
	//Endif
	
	If xChv <> A1_CODCAN
	
      li++
		@ li,000 Psay "Sub-Total do Canal "+xChv
		@ li,045 Psay iif(xSG[3]>0,xSG[3],"") Picture "9999"
		@ li,060 Psay iif(xSK[3]>0,xSK[3],"") Picture "9999"
		@ li,075 Psay iif(xSO[3]>0,xSO[3],"") Picture "9999"
		@ li,090 Psay iif(xSY[3]>0,xSY[3],"") Picture "9999"
		
		x := (xSG[1]+xSK[1]+xSO[1]+xSY[1])
		y := (xSG[2]+xSK[2]+xSO[2]+xSY[2])
		z := (xSG[3]+xSK[3]+xSO[3]+xSY[3])
		
		@ li,105 Psay iif(z>0,z,"") Picture "9999"		
		
		i:=1
		For i:=1 to 3
			xTG[i] := xTG[i] + xSG[i]
			xTK[i] := xTK[i] + xSK[i]
			xTO[i] := xTO[i] + xSO[i]
			xTY[i] := xTY[i] + xSY[i]
		Next
		
		xSG := {0,0,0}
		xSK := {0,0,0}
		xSO := {0,0,0}
		xSY := {0,0,0}
		
		li := li + 1
		@ li,000 Psay Replic("==",66)
		li := Iif(Li+10>58,80,Li+1)

		li := li + 1   

		
		xChv:="###"
		xPot:="###"
      _ntotger:=_ntotkib:=_ntotout:=_ntotnes:=0
		
	Endif
	
EndDo

If Li>58
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
   li := 8
Endif                                                        

li := li+1
@ Li,000 Psay "Total Geral"
@ li,045 Psay iif(xTG[3]>0,xTG[3],"") Picture "9999"
@ li,060 Psay iif(xTK[3]>0,xTK[3],"") Picture "9999"
@ li,075 Psay iif(xTO[3]>0,xTO[3],"") Picture "9999"
@ li,090 Psay iif(xTY[3]>0,xTY[3],"") Picture "9999"

x := (xTG[1]+xTK[1]+xTO[1]+xTY[1])
y := (xTG[2]+xTK[2]+xTO[2]+xTY[2])
z := (xTG[3]+xTK[3]+xTO[3]+xTY[3])

@ li,105 Psay iif(z>0,z,"") Picture "9999"


// alteracoes de TRB para IMP

_cZona := 'xxx'
DbSelectArea("IMP")
DbGoTop()

//If Li>50-lastrec()
//	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
//Else
//	LI := LI + 2
//Endif

cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)

@ li,00 psay replicate('==',66)
LI := LI + 1
@ li,40 psay "R E S U M O   P O R    R O T A S  /  P O T E N C I A L"
LI := LI + 1
@ li,00 psay replicate('==',66)
LI := LI + 2

@ li,10 pSay 'Vendedor    A      B      C      D      E  TOTAL'
LI := LI + 1
@ li,10 pSay '------------------------------------------------'

_nTotal := 0
Do While !eof()

	If Li>58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
		li := 8
	Endif                                                        
  
	LI := LI + 2
	@ li,10 psay IMP->A1_VEND
	
	_cVend := IMP->A1_VEND
	_aQuant := {0,0,0,0,0,0}
	
	Do while _cVend == IMP->A1_VEND .and. !eof()
	   /*
		If IMP->A1_POTENCI == 'A'
			_aQuant[1] := IMP->QUANT
		ElseIf IMP->A1_POTENCI == 'B'
			_aQuant[2] := IMP->QUANT
		ElseIf IMP->A1_POTENCI == 'C'
			_aQuant[3] := IMP->QUANT
		ElseIf IMP->A1_POTENCI == 'D'
			_aQuant[4] := IMP->QUANT
		ElseIf IMP->A1_POTENCI == 'E'
			_aQuant[5] := IMP->QUANT
		EndIf
      */
		_aQuant[6] := _aQuant[6] + IMP->QUANT
		_nTotal    := _nTotal    + IMP->QUANT
	
		DbSkip()  
		
	EndDo

	For _nI := 1 to 6 
        If _aQuant[_nI] > 0
			@ li,pcol()+2 pSay tran(_aQuant[_nI],'@E 9,999')
         Else
            @ li,pcol()+2 pSay '     '
		EndIf
	Next

EndDo

If Li>58
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
   li := 8
Endif                                                        
li := li + 1
@ li,54 pSay '-----'
li := li + 2
@ li,40 pSay 'Total geral'
@ li,54 pSay tran(_nTotal,'@E 9,999')


Return




*************************
static Function ValidPerg
*************************
cAlias := Alias()
aRegs  :={}

AADD(aRegs,{cPerg,"01","Canal inicial      ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","Z5",""})
AADD(aRegs,{cPerg,"02","Canal final        ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","Z5",""})
AADD(aRegs,{cPerg,"03","Parametro fora uso ?","","","mv_ch3","N",01,0,0,"C","","mv_par03","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Vendedor de        ?","","","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"05","Vendedor ate       ?","","","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"06","Tipo de cliente    ?","","","mv_ch6","N",01,0,0,"C","","mv_par06","Exclusivo","","","","","Dividido","","","","","Todos","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Intervalo cliente 1?","","","mv_ch7","C",06,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"08","Intervalo cliente 2?","","","mv_ch8","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"09","Intervalo cliente 3?","","","mv_ch9","C",06,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"10","Cadastro ate       ?","","","mv_cha","D",08,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
   If !DbSeek(cPerg+aRegs[i,2])
      RecLock("SX1",.T.)
      For j:=1 to FCount()
    	 If j<=Len(aRegs[i])
	        FieldPut(j,aRegs[i,j])
	     Endif
      Next
      MsUnlock()
   Endif
Next
DbSelectArea(cAlias)
Return
