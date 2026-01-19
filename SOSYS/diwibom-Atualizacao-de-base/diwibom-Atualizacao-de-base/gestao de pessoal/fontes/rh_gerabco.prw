#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01
#INCLUDE "TOPCONN.CH"

User Function rh_gerabco()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

_nreg:=0

If msgyesno("Este processo gera informações referente ao banco de horas para a tabela de acumulados visando atender Convencao Coletiva, Deseja Continuar?")

_cQuery := "SELECT PI_FILIAL,PI_MAT,SUBSTRING(PI_DATA,1,6) AS DATARQ,PI_PD,SUM(PI_QUANT) AS VALOR FROM " + RETSQLNAME ("SPI") + " SPI "
_cQuery += " WHERE PI_PD IN ('105','107')"
_cQuery += " AND D_E_L_E_T_ <> '*'"
_cQuery += " GROUP BY PI_FILIAL,PI_MAT,SUBSTRING(PI_DATA,1,6),PI_PD"
_cQuery += " ORDER BY PI_FILIAL,PI_MAT,SUBSTRING(PI_DATA,1,6),PI_PD"

tcquery _cQuery new alias _trb

_trb -> (dbgotop ())

Do While !Eof()
	
	_cMat   :=_trb->pi_mat
	_xFilial:=_trb->pi_filial
	_cDatarq:=_trb->DATARQ   
	_cDatpgt:=_trb->DATARQ+"05"
	_cCC:=POSICIONE("SRA",1,_trb->pi_filial+_trb->pi_mat,"RA_CC")
	
	DbSelectArea("SRD")
	DbSetOrder(1)
	DbSeek(xFilial("SRD")+_cMat+_cDatarq+"921")
	
	If !found()  // deve apenas adicionar nunca alterar para evitar mudancas nos valores pagos como medias
	reclock("SRD",.t.)
	SRD->RD_FILIAL:=_xFilial
	SRD->RD_MAT:=_cMat
	SRD->RD_PD:=IIF(_TRB->PI_PD == '105','921','922')
	SRD->RD_DATARQ:=_cDatarq
	SRD->RD_DATPGT:=STOD(_cDatpgt)
	SRD->RD_CC:=_cCC
	SRD->RD_HORAS:=_TRB->VALOR
	SRD->RD_TIPO1:="H"
	SRD->RD_STATUS:="A"
	SRD->RD_MES:=SUBSTR(_TRB->DATARQ,5,2)
    MSUNLOCK()
    _nreg+=1
    Endif
    
	DbSelectArea("_TRB")
	DBSkip()
EndDo

_TRB->(DBCLOSEAREA())
Endif

msgalert("Processo Concluido foram Atualizados " + alltrim(str(_nreg)) + " Registros - Tecle Enter")

Return

//---------------------------------------------------------------

User Function rh_GeraAbono()        // incluido pelo assistente de conversao do AP5 IDE em 08/10/01

_nreg:=0

If msgyesno("Este processo gera informações referente ao abono de Banco de Horas Motivo 010 no espelho do ponto, deve ser gerado sempre após o calculo mensal do ponto e antes da impressao do espelho do ponto. Continuar?")


cPerg   :=Padr("ML_ACOO",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.F.)      // Pergunta no SX1


dPerIni	:= SubStr( GetMV("MV_PONMES") , 1 , 8 )
dPerFim	:= SubStr( GetMV("MV_PONMES") , 10 , 8 )


//msgalert(stod(dPerIni)+ "ate" + stod(dPerFim))  


_cQuery := "SELECT * FROM " + RETSQLNAME ("SPI") + " SPI "
_cQuery += " WHERE PI_DATA BETWEEN  '"+ dPerIni + "' AND '" + dPerFim +"'"
_cQuery += " AND PI_MAT BETWEEN  '000000' AND '999999'"
_cQuery += " AND D_E_L_E_T_ <> '*'"
_cQuery += " AND PI_PD BETWEEN '399' AND '799'" //SOMENTE DESCONTOS
_cQuery += " ORDER BY PI_FILIAL,PI_MAT,PI_DATA"

tcquery _cQuery new alias _trb

_trb -> (dbgotop ())

Do While !Eof()
	
	_cMat   :=_trb->pi_mat
	_xFilial:=_trb->pi_filial
	_cCC:=POSICIONE("SRA",1,_trb->pi_filial+_trb->pi_mat,"RA_CC")
	_dData:=_TRB->PI_DATA
    _cPD := _TRB->PI_PD
    
	DbSelectArea("SPC")
	DbSetOrder(2)
	DbSeek(_xFilial+_cMat+_dData)
	
	If found()  // deve apenas adicionar nunca alterar para evitar mudancas nos valores pagos como medias
	reclock("SPC",.f.)
	SPC->PC_ABONO:="010"
	SPC->PC_QTABONO:=SPC->PC_QUANTC
    MSUNLOCK()
    _nreg+=1
    Endif
    
    _nQteAbo:=SPC->PC_QUANTC

	DbSelectArea("SPK")
	DbSetOrder(1)
	DbSeek(_xFilial+_cMat+_dData+"010")
	
	If !found()  // deve apenas adicionar nunca alterar para evitar mudancas nos valores pagos como medias
	reclock("SPK",.T.)
    Else
	reclock("SPK",.F.)
    Endif
    SPK->PK_FILIAL := _xFilial
    SPK->PK_MAT    :=_cMat
	SPK->PK_DATA   :=STOD(_dData)
	SPK->PK_CODABO :="010"
	SPK->PK_HRSABO :=_nQteAbo
	SPK->PK_CODEVE :=_cPD
	SPK->PK_CC     :=_cCC
	SPK->PK_FLAG   :="I"
    MSUNLOCK()
    _nreg+=1


	DbSelectArea("_TRB")
	DBSkip()
EndDo

_TRB->(DBCLOSEAREA())
Endif

msgalert("Processo Concluido foram Atualizados " + alltrim(str(_nreg)) + " Registros - Tecle Enter")

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Substituido pelo assistente de conversao do AP5 IDE em 23/08/00 ==> Function ValidPerg
Static Function ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Matricula Inicial  ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"02","Matricula Final    ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
DbSelectArea("SX1")
   DbSetOrder(1)
   For i:=1 to Len(aRegs)
      If !DbSeek(cPerg+aRegs[i,2])
         RecLock("SX1",.T.)
      else
         RecLock("SX1",.F.)
      endif
      For j:=1 to FCount()

         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If j<=Len(aRegs[i]) .and. left (fieldname (j), 6) != "X1_CNT" .and. fieldname (j) != "X1_PRESEL"
            FieldPut(j,aRegs[i,j])
         Endif
      Next
      MsUnlock()
   Next
   DbSelectArea(cAlias)
Return
