#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ DV_FT001 ³ Autor ³ Eleandro Casagrande   ³ Data ³ Mar/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de frequencia de visita por cliente              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³          Manutencao Efetuada               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

user function dv_ft001()

cString  := "SA1"
cDesc1   := OemToAnsi("Este programa tem como objetivo, emitir o relatorio de Clientes p/ frequencia")
cDesc2   := "" 
cDesc3   := ""
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "DV_FT001"
tamanho  := "M"
li       := 0
nLastKey := 0

cPerg    := Padr("DVFT01",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro                         ³
//³ mv_par01              Mes litragem de                       ³
//³ mv_par02              Ano litragem de                       ³
//³ mv_par03              Mes litragem ate                      ³
//³ mv_par04              Ano litragem ate                      ³
//³ mv_par05              Potencial de  --   (A,B,C,D,E)        ³
//³ mv_par06              Potencial ate --   (A,B,C,D,E)        ³
//³ mv_par07              Posicao Freguesia  (S,N)              ³
//³ mv_par08              Canal De                              ³
//³ mv_par09              Canal Ate                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

titulo  := "Relatorio de frequencia de visitas"
cCancel := "***** CANCELADO PELO OPERADOR *****"

wnrel   := nomeprog
aOrd    := {"Codigo","Descricao","Frequencia"}

SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,tamanho)

If nLastKey == 27
    Set Filter To
    Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
    Set Filter To
    Return
Endif

RptStatus({|| RptDetail()})
return
Static function RptDetail()
SetRegua(LastRec())


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera as informacoes solicitadas nos parametros selecionados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GeraArq()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime as informacoes geradas pelo arquivo                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Imprime()

Return .T.



************************
static Function GeraArq 
************************
aCampos := {}
AADD(aCampos, { "XCLI","C", 6,0 })
AADD(aCampos, { "XLOJ","C", 2,0 })
AADD(aCampos, { "XNOM","C",35,0 })
AADD(aCampos, { "XMUN","C",25,0 })
AADD(aCampos, { "XPOT","C",01,0 })
AADD(aCampos, { "XP01","N",14,0 })
AADD(aCampos, { "XP02","N",14,0 })
AADD(aCampos, { "XTOT","N",14,0 })
AADD(aCampos, { "XFRQ","C",01,0 })

cArq    := CriaTrab(aCampos,.T.)
cArqInd := CriaTrab(NIL,.f.)
dbUseArea (.T., , cArq, "TMP", .F., .F.)
IndRegua("TMP",cArqInd,"XCLI",,,"Selecionando Registros...")
DbGoTop()


cQuery := "SELECT A1.A1_NOME,A1.A1_COD,A1.A1_LOJA,A1.A1_MUN,A1.A1_POTENCI,A1.A1_CODCAN,A1.A1_POSFREG,"
cQuery := cQuery + "A1.A1_FREQUEN " 
cQuery := cQuery + " FROM "+RetSqlName("SA1")+" A1 "
cQuery := cQuery + "WHERE A1.D_E_L_E_T_ <> '*'" 
cQuery := cQuery + " AND A1.A1_FILIAL     = '"+xFilial("SA1")+"'"
cQuery := cQuery + " AND A1.A1_POTENCI   >= '"+mv_par05+"' AND A1.A1_POTENCI <= '"+mv_par06+"'"
cQuery := cQuery + " AND A1.A1_CODCAN     >= '"+mv_par08+"' AND A1.A1_CODCAN   <= '"+mv_par09+"'"
cQuery := cQuery + " AND A1.A1_POSFREG    = '"+mv_par07+"'"

If ( aReturn[8] == 1 )
   cQuery := cQuery + " ORDER BY A1.A1_COD"
Elseif ( aReturn[8] == 2 )
   cQuery := cQuery + " ORDER BY A1.A1_COD"
Elseif ( aReturn[8] == 3 )
   cQuery := cQuery + " ORDER BY A1.A1_FREQUEN"
EndIf

cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "TEM"

dbgotop()
do While !Eof()
   RecLock("TMP",.t.)
   XCLI := TEM->A1_COD
   XLOJ := TEM->A1_LOJA
   XNOM := TEM->A1_NOME
   XMUN := TEM->A1_MUN
   XPOT := TEM->A1_POTENCI
   XFRQ := TEM->A1_FREQUEN

   DbSelectArea("TEM")
   DbSkip()
enddo

//  periodo 1
cQuery :=          "SELECT ZY_CLI, ZY_ANO, ZY_MES, "
cQuery := cQuery + " SUM(ZY_LITROS) AS LITROS "
cQuery := cQuery + " FROM "
cQuery := cQuery +   RetSqlName("SZY")+" ZY, "
cQuery := cQuery +   RetSqlName("SA1")+" A1 "
cQuery := cQuery + " WHERE ZY.ZY_CLI = A1.A1_COD "
cQuery := cQuery + " AND ZY.ZY_LOJA  = A1.A1_LOJA "
cQuery := cQuery + " AND ZY.ZY_MES   = '"+mv_par01+"'"
cQuery := cQuery + " AND ZY.ZY_ANO   = '"+mv_par02+"'"
cQuery := cQuery + " AND A1.A1_FILIAL  = '"+xFilial("SA1")+"'"
cQuery := cQuery + " AND ZY.ZY_FILIAL  = '"+xFilial("SZY")+"'"
cQuery := cQuery + " AND ZY.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND A1.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND A1.A1_POTENCI >= '"+mv_par05+"' AND A1.A1_POTENCI <= '"+mv_par06+"'"
cQuery := cQuery + " AND A1.A1_CODCAN   >= '"+mv_par08+"' AND A1.A1_CODCAN   <= '"+mv_par09+"'"
cQuery := cQuery + " AND A1.A1_POSFREG  = '"+mv_par07+"'"
cQuery := cQuery + " GROUP BY ZY_CLI, ZY_ANO, ZY_MES"
cQuery := cQuery + " ORDER BY ZY_CLI, ZY_ANO, ZY_MES"

cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "P01"

dbgotop()
do While !Eof()

   dbselectarea("TMP")
   if !dbseek(P01->ZY_CLI)
      RecLock("TMP",.t.)
   else
      RecLock("TMP",.f.)
      XP01 := P01->LITROS
   endif
   msunlock()
     
   dbselectarea("P01")
   dbskip()

enddo


//  periodo 2
cQuery :=          "SELECT ZY_CLI, ZY_ANO, ZY_MES, "
cQuery := cQuery + " SUM(ZY_LITROS) AS LITROS "
cQuery := cQuery + " FROM "
cQuery := cQuery +   RetSqlName("SZY")+" ZY, "
cQuery := cQuery +   RetSqlName("SA1")+" A1 "
cQuery := cQuery + " WHERE ZY.ZY_CLI = A1.A1_COD"
cQuery := cQuery + " AND ZY.ZY_LOJA  = A1.A1_LOJA"
cQuery := cQuery + " AND ZY.ZY_MES   = '"+mv_par03+"'"
cQuery := cQuery + " AND ZY.ZY_ANO   = '"+mv_par04+"'"
cQuery := cQuery + " AND A1.A1_FILIAL  = '"+xFilial("SA1")+"'"
cQuery := cQuery + " AND ZY.ZY_FILIAL  = '"+xFilial("SZY")+"'"
cQuery := cQuery + " AND ZY.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND A1.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND A1.A1_POTENCI >= '"+mv_par05+"' AND A1.A1_POTENCI <= '"+mv_par06+"'"
cQuery := cQuery + " AND A1.A1_CODCAN   >= '"+mv_par08+"' AND A1.A1_CODCAN   <= '"+mv_par09+"'"
cQuery := cQuery + " AND A1.A1_POSFREG  = '"+mv_par07+"'"
cQuery := cQuery + " GROUP BY ZY_CLI, ZY_ANO, ZY_MES"
cQuery := cQuery + " ORDER BY ZY_CLI, ZY_ANO, ZY_MES"
cQuery := changequery(cquery)
TCQuery cQuery NEW ALIAS "P02"

dbgotop()
do While !Eof()

   dbselectarea("TMP")
   if !dbseek(P02->ZY_CLI)
      RecLock("TMP",.t.)
   else
      RecLock("TMP",.f.)
      XP02 := P02->LITROS
   endif
   msunlock()
     
   dbselectarea("P02")
   dbskip()

enddo



Return NIL




***********************
static Function IMPRIME 
***********************
li     := 132
m_pag  := 1
cabec1 := "CODIGO  NOME DO CLIENTE                     CIDADE                  POT         "+MV_PAR01+"/"+MV_PAR02 + "          "+MV_PAR03+"/"+MV_PAR04 +"         TOTAL        FREQ"
cabec2 := ""
//			            1	       2			  3		   4		    5			  6		   7		    8			  9			0			 1			  2			3			 4			  5		   6
//		     01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890


_nTotcli:=0
DbSelectArea("TMP")
DbGoTop()

Do While !eof()

   Incregua()

	If ( Li>58 )
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	EndIf

   @ li,000 psay XCLI
	@ li,008 psay left(XNOM,32)
   @ li,044 psay left(XMUN,23)
	@ li,069 psay XPOT
   @ li,073 psay XP01        PICTURE "@E 999,999,999.99"     
   @ li,090 psay XP02        PICTURE "@E 999,999,999.99"     
   @ li,104 psay (XP01+XP02) PICTURE "@E 999,999,999.99"     

   do case
      case XFRQ=="1"
           @ li,128 psay "S"
      case XFRQ=="2"
           @ li,128 psay "BS"
      case XFRQ=="3"
           @ li,128 psay "Q0"
      case XFRQ=="4"
           @ li,128 psay "Q1"
   endcase        
       
   li:=li+1   
           
   _nTotCli:=_nTotCli+1
   dbselectarea("TMP") 
   dbskip()
	
Enddo

li++
@ li, 008 PSAY "Total de clientes selecionados --> "+transform(_nTotCli,"99999")

DbCloseArea("TMP") 

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()

Return NIL


*************************
static Function ValidPerg
*************************
cAlias := Alias()
aRegs  :={}

cAlias := Alias()
aRegs  :={}

AADD(aRegs,{cPerg,"01","Mes litragem de    ?","Mes litragem de    ?","Mes litragem de    ?","mv_ch1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Ano litragem de    ?","Ano litragem de    ?","Ano litragem de    ?","mv_ch2","C",04,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Mes litragem ate   ?","Mes litragem ate   ?","Mes litragem ate   ?","mv_ch3","C",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Ano litragem ate   ?","Ano litragem ate   ?","Ano litragem ate   ?","mv_ch4","C",04,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Potencial de       ?","Potencial de       ?","Potencial de       ?","mv_ch5","C",01,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Potencial ate      ?","Potencial ate      ?","Potencial ate      ?","mv_ch6","C",01,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Posic fregues S/N  ?","Posic fregues S/N  ?","Posic fregues S/N  ?","mv_ch7","C",01,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Canal de           ?","Canal de           ?","Canal de           ?","mv_ch8","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","Z5",""})
AADD(aRegs,{cPerg,"09","Canal ate          ?","Canal ate          ?","Canal ate          ?","mv_ch9","C",06,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","Z5",""})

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
