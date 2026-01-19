#include "rwmake.ch"   
#include "protheus.ch"   

User Function TITICMST
Local cOrigem := PARAMIXB[1]
Local cTipoImp := PARAMIXB[2]
Local lDifal := PARAMIXB[3]
Local XVECTO := date()
//EXEMPLO 1 (cOrigem)
/* Alert("PE - TITICMST -> Vindo do " + AllTrim(cOrigem) + ;
" F6_DTVENC = " + dtoc(SF6->F6_DTVENC) + ;
" Difal = " + iif(lDifal," DIFAL ","NAO") + ;
" cTipoImp = " + cTipoImp ) */
If AllTrim(cOrigem)='MATA954' //Apuracao de ISS 
//    SE2->E2_NUM := SE2->(Soma1(E2_NUM,Len(E2_NUM))) 
//    SE2->E2_VENCTO := DataValida(dDataBase+30,.T.)
//    SE2->E2_VENCREA := DataValida(dDataBase+30,.T.)
//    SE2->E2_NATUREZ := 'EXEMPLO1'
EndIf
 
//EXEMPLO 2 (cTipoImp)
If AllTrim(cTipoImp)='1' // ICMS ST 
//    SE2->E2_NUM := SE2->(Soma1(E2_NUM,Len(E2_NUM))) 
//    SE2->E2_VENCTO := DataValida(dDataBase+30,.T.) 
//    SE2->E2_VENCREA := DataValida(dDataBase+30,.T.)
//    SE2->E2_NATUREZ := 'EXEMPLO2'
EndIf
//EXEMPLO 3 (lDifal)
If lDifal // DIFAL 
    // SE2->E2_NUM := SE2->(Soma1(E2_NUM,Len(E2_NUM))) 
    cTitp="Vencimento Titulo da GNR/Difal C.Pagar"
    XVECTO := SE2->E2_VENCTO
	DEFINE MSDIALOG oDlg02 TITLE cTitp FROM 082,061 TO 380,400 PIXEL  
    @ 025,020 Say OemToAnsi("Guia de Recolhimento -= DIFAL =-")       of oDlg02
	@ 040,020 Say OemToAnsi("Titulo no C. Pagar : " + SE2->E2_NUM )    of oDlg02 PIXEL Size 100,008
	@ 055,020 Say OemToAnsi("Informe a Data de Vencimento ")		  of oDlg02 PIXEL Size 100,008 
	@ 065,020  MSGET XVECTO PICTURE '@E 99/99/9999'                  OF oDlg02 PIXEL RIGHT SIZE 48 ,9
	oBtnp := tButton():New(130,020,'OK',oDlg02,{|| oDlg02:End()      },34,11,,,,.T.)
    Activate Dialog oDlg02 center    
  
    SE2->E2_VENCTO := XVECTO
    SE2->E2_VENCREA := XVECTO
    // SE2->E2_NATUREZ := 'EXEMPLO3'
EndIf
Return {SE2->E2_NUM,SE2->E2_VENCTO}
                                 

