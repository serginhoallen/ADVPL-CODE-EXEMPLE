#include "rwmake.ch"
#include "TOPCONN.CH"

User Function ml_aum1()        // incluido pelo assistente de conversao do AP5 IDE em 12/04/00


SetPrvt("CPERG,NOPC,_ARQ1,LINHA_STR,CALIAS,AREGS")
SetPrvt("I,J,")

cPerg   := Padr("ML_AUM",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.F.)

#IFDEF WINDOWS
   @ 100, 000 TO 350, 500 DIALOG oDlg1 TITLE "Ajusta SR3"
   @ 015, 002 To 080, 248
   @ 025, 023 Say "Este Programa Tem Como Objetivo Realizar o Ajuste na tabela SR3             "
   @ 040, 023 Say "                                                                            "
   @ 100, 138 BMPBUTTON TYPE 5 ACTION Pergunte("ML_AUM")
   @ 100, 167 BMPBUTTON TYPE 1 ACTION IntOK()// Substituido pelo assistente de conversao do AP5 IDE em 12/04/00 ==>    @ 100, 167 BMPBUTTON TYPE 1 ACTION Execute(IntOK)
   @ 100, 196 BMPBUTTON TYPE 2 ACTION Close(oDlg1)
   ACTIVATE DIALOG oDlg1
#ELSE
   DrawAdvWindow("",03,00,22,79)
   DrawAdvWindow("Ajusta SR3",05,07,18,72)
   @ 007, 010 Say "Este Programa Tem Como Objetivo Realizar o Ajuste na Tabela SR3"
   @ 008, 010 Say "                                                               "
   Do While .T.
      Pergunte("ML_AUM",.T.)
      nOpc:=Menuh({"Confirma","Abandona"},18,15,"b/w,w+/n,r/w","CA","",1)
      Set Color To b/w,w+/n,r/w
      @ 18, 02 Say Space(50)
      Set Color To
      Do Case
         Case nOpc==1
            IntOK()
            Exit
         Case nOpc==2
            Exit
         Otherwise
            Exit
      EndCase
   Enddo
#ENDIF


Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 12/04/00

// Substituido pelo assistente de conversao do AP5 IDE em 12/04/00 ==> Function IntOK
Static Function IntOK()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo texto Ponto                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF WINDOWS
    Processa({||ML_TXT0()},"Processando ...")// Substituido pelo assistente de conversao do AP5 IDE em 12/04/00 ==>     Processa({|| Execute(ML_TXT0)},"Processando ...")
    Return
// Substituido pelo assistente de conversao do AP5 IDE em 12/04/00 ==>     Function ML_TXT0
Static Function ML_TXT0()
    ProcRegua(RecCount())
#ELSE
    SetRegua(LastRec())
#ENDIF
#IFDEF WINDOWS
    Processa({||ML_TXT1()},"Processando ...")// Substituido pelo assistente de conversao do AP5 IDE em 12/04/00 ==>     Processa({|| Execute(ML_TXT1)},"Processando ...")
    Return
// Substituido pelo assistente de conversao do AP5 IDE em 12/04/00 ==>     Function ML_TXT1
Static Function ML_TXT1()
    ProcRegua(RecCount())
#ELSE
    SetRegua(LastRec())
#ENDIF
//------------------------------------------------------- ARQ. ALMOCO
_xSal:=0
_xAum:=0
_xValor:=0


cQuery := "SELECT * FROM " + RetSqlName('SRA') +" SRA"
cQuery += " WHERE D_E_L_E_T_  <> '*'
cQuery += " AND RA_FILIAL = '0103'
cQuery += " AND RA_PROCES = '00005'
cQuery += " AND RA_ADMISSA BETWEEN '20170201' AND '20170228' 
cQuery += " AND RA_CATFUNC = 'H'

TCQUERY cQuery NEW ALIAS "_TRB3"

_trb3 -> (dbgoTop ())

Do While ! Eof() 

_xmatr:=_TRB3->RA_MAT
_xSalario:=_TRB3->RA_SALARIO
_xCatfunc:=SRA->RA_CATFUNC
_xTipopgt:=SRA->RA_TIPOPGT    
_xcodfunc:=SRA->RA_CODFUNC

          
        DbSelectArea("SR3")
        DbSetOrder(1)
        DbSeek(_trb3->ra_filial+_trb3->ra_mat+_trb3->ra_admissa+"001")
        If Found()
     	Reclock("SR3",.F.)
//     	  SR3->R3_FILIAL:=_TRB3->RA_FILIAL
//     	  SR3->R3_MAT   :=_TRB3->RA_MAT
//     	  SR3->R3_DATA  :=CTOD("01/02/2017")
//     	  SR3->R3_TIPO  :="001"
//     	  SR3->R3_PD    :="000"
//     	  SR3->R3_DESCPD:="SALARIO BASE"
     	  SR3->R3_VALOR :=_TRB3->RA_SALARIO
        MsUnLock()
        Endif


	DbSelectArea("_TRB3")
	DbSkip()
Enddo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
Local j
LOcal i
cAlias := Alias()
aRegs  := {}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Filial De          ?","","","mv_ch1","C",4,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Filial Ate         ?","","","mv_ch2","C",4,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Matricula De        ?","","","mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})
AADD(aRegs,{cPerg,"04","Matricula Ate       ?","","","mv_ch4","C",6,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SRA",""})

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
