#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ DV_FT003 ³ Autor ³ Eleandro Casagrande   ³ Data ³ Abr/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de descontos concedidos por produto              ³±±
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

user function dv_ft003()

cString  := "SD2"
cDesc1   := OemToAnsi("Este programa tem como objetivo, emitir o relatorio de descontos concedidos")
cDesc2   := OemToAnsi("por tabela de preco ") 
cDesc3   := ""
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "DV_FT003"
tamanho  := "M"
li       := 0
nLastKey := 0

cPerg    := Padr("DVFT03",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro                         ³
//³ mv_par01              Data de                               ³
//³ mv_par02              Data ate                              ³
//³ mv_par03              Grupo de                              ³
//³ mv_par04              Grupo ate                             ³
//³ mv_par05              Tabela de                             ³
//³ mv_par06              Tabela ate                            ³
//³ mv_par07              Por tabela ou total                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

titulo  := "Descontos concedidos por tabela+grupo+produto"
cCancel := "***** CANCELADO PELO OPERADOR *****"

wnrel   := nomeprog
aOrd    := {}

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
if mv_par07 == 1
// por tabela
cQuery :=          "SELECT SD2.D2_GRUPO, SD2.D2_COD, SUM(D2_PRCVEN) PRVENDA, SUM (D2_PRUNIT) PRTABELA, SUM (D2_QUANT) QUANT, SC5.C5_TABELA "
cQuery := cQuery + " FROM "+RetSqlName("SD2") + " SD2, "
cQuery := cQuery +          RetSqlName("SF2") + " SF2, "
cQuery := cQuery +          RetSqlName("SC5") + " SC5, "
cQuery := cQuery +          RetSqlName("SF4") + " SF4 "
cQuery := cQuery + "WHERE SD2.D2_FILIAL = '" + xfilial("SD2") + "'"
cQuery := cQuery + " AND   SF2.F2_FILIAL = '" + xfilial("SF2") + "'"
cQuery := cQuery + " AND   SC5.C5_FILIAL = '" + xfilial("SC5") + "'"
cQuery := cQuery + " AND   SF4.F4_FILIAL = '" + xfilial("SF4") + "'"
cQuery := cQuery + " AND   SD2.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND   SF2.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND   SC5.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND   SF4.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND   SD2.D2_EMISSAO between '"+dtos(mv_par01)+"' and '"+dtos(mv_par02) + "'" 
cQuery := cQuery + " AND   SD2.D2_GRUPO between '"+mv_par03+"' and '"+mv_par04+"'" 
cQuery := cQuery + " AND   SC5.C5_TABELA between '"+mv_par05+"' and '"+mv_par06+"'" 
cQuery := cQuery + " AND   SF2.F2_DOC     = SD2.D2_DOC" 
cQuery := cQuery + " AND   SF2.F2_SERIE   = SD2.D2_SERIE" 
cQuery := cQuery + " AND   SF2.F2_CLIENTE = SD2.D2_CLIENTE" 
cQuery := cQuery + " AND   SF2.F2_LOJA    = SD2.D2_LOJA" 
cQuery := cQuery + " AND   SC5.C5_NOTA    = SD2.D2_DOC" 
cQuery := cQuery + " AND   SC5.C5_SERIE   = SD2.D2_SERIE" 
cQuery := cQuery + " AND   SC5.C5_CLIENTE = SD2.D2_CLIENTE" 
cQuery := cQuery + " AND   SC5.C5_LOJACLI = SD2.D2_LOJA" 
cQuery := cQuery + " AND   SF4.F4_CODIGO  = SD2.D2_TES" 
cQuery := cQuery + " AND   SF4.F4_ESTOQUE = 'S'" 
cQuery := cQuery + " group BY SC5.C5_TABELA, SD2.D2_GRUPO, SD2.D2_COD"
cQuery := cQuery + " order BY SC5.C5_TABELA, SD2.D2_GRUPO, SD2.D2_COD"
cQuery := changequery (cquery)
TCQuery cQuery NEW ALIAS "TEM"

else
  // por produto

cQuery :=          "SELECT SD2.D2_COD, SUM(D2_PRCVEN) PRVENDA, SUM (D2_PRUNIT) PRTABELA, SUM (D2_QUANT) QUANT "
cQuery := cQuery + " FROM "+RetSqlName("SD2") + " SD2, "
cQuery := cQuery +          RetSqlName("SF2") + " SF2, "
cQuery := cQuery +          RetSqlName("SC5") + " SC5, "
cQuery := cQuery +          RetSqlName("SF4") + " SF4 "
cQuery := cQuery + "WHERE SD2.D2_FILIAL = '" + xfilial("SD2") + "'" 
cQuery := cQuery + " AND   SF2.F2_FILIAL = '" + xfilial("SF2") + "'" 
cQuery := cQuery + " AND   SC5.C5_FILIAL = '" + xfilial("SC5") + "'" 
cQuery := cQuery + " AND   SF4.F4_FILIAL = '" + xfilial("SF4") + "'" 
cQuery := cQuery + " AND   SD2.D_E_L_E_T_ <> '*'"  
cQuery := cQuery + " AND   SF2.D_E_L_E_T_ <> '*'"  
cQuery := cQuery + " AND   SC5.D_E_L_E_T_ <> '*'" 
cQuery := cQuery + " AND   SF4.D_E_L_E_T_ <> '*'"  
cQuery := cQuery + " AND   SD2.D2_EMISSAO between '"+dtos(mv_par01)+"' and '"+dtos(mv_par02) + "'" 
cQuery := cQuery + " AND   SD2.D2_GRUPO between '"+mv_par03+"' and '"+mv_par04+"'" 
cQuery := cQuery + " AND   SC5.C5_TABELA between '"+mv_par05+"' and '"+mv_par06+"'" 
cQuery := cQuery + " AND   SF2.F2_DOC     = SD2.D2_DOC" 
cQuery := cQuery + " AND   SF2.F2_SERIE   = SD2.D2_SERIE" 
cQuery := cQuery + " AND   SF2.F2_CLIENTE = SD2.D2_CLIENTE" 
cQuery := cQuery + " AND   SF2.F2_LOJA    = SD2.D2_LOJA" 
cQuery := cQuery + " AND   SC5.C5_NOTA    = SD2.D2_DOC" 
cQuery := cQuery + " AND   SC5.C5_SERIE   = SD2.D2_SERIE" 
cQuery := cQuery + " AND   SC5.C5_CLIENTE = SD2.D2_CLIENTE" 
cQuery := cQuery + " AND   SC5.C5_LOJACLI = SD2.D2_LOJA" 
cQuery := cQuery + " AND   SF4.F4_CODIGO  = SD2.D2_TES" 
cQuery := cQuery + " AND   SF4.F4_ESTOQUE = 'S'" 
cQuery := cQuery + " group BY SD2.D2_COD" 
cQuery := cQuery + " order BY SD2.D2_COD" 
cQuery := changequery (cquery)
TCQuery cQuery NEW ALIAS "TEM"

endif

Return 


***********************
static Function IMPRIME 
***********************
li     := 132
m_pag  := 1
cabec1 := "PRODUTO   DESCRICAO                       QTDE VENDIDA         FAT TAB PRECO       FAT QTDE x PRV1 "
cabec2 := ""
//                   1          2        3         4         5         6         7         8         9         0         1         2 
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456

DbSelectArea("TEM")
DbGoTop()
_cTab:="###"
_cGru:="####"
_ntotc1:=_ntotc2:=_ntotqua:=0
SetRegua(LastRec())

Do While !eof()

   Incregua()

	If ( Li>58 )
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	EndIf

   DbSelectArea("TEM")



   if mv_par07 == 1
      // por tabela


      if C5_TABELA <> _cTab
         li++  
         _cCodtab:=C5_TABELA
         _cDestab:=""
         dbselectarea("DA0")
         dbsetorder(1)
         if dbseek(xFilial("DA0")+_cCodtab)
            _cDestab:=DA0->DA0_DESCRI      
         endif
         DbSelectArea("TEM")
         @ li, 000 PSAY "Tabela: "+_cCodtab + " - " + _cDestab
         _cTab:=C5_TABELA
         li++
      endif
     

      if D2_GRUPO <> _cGru
         li++                   
         _cCodgru:=D2_GRUPO
         _cDesgru:=""
         dbselectarea("SBM")
         dbsetorder(1)
         if dbseek(xFilial("SBM")+_cCodgru)
            _cDesgru:=SBM->BM_DESC      
         endif
         DbSelectArea("TEM")
         @ li, 010 PSAY "Grupo: "+_cCodgru + " - " + _cDesgru
         _cGru:=D2_GRUPO
         li++
         li++
      endif


   endif


   DbSelectArea("TEM")
   @ li, 000 PSAY trim(D2_COD)
   _cCodpro:=D2_COD
   _cDespro:=""
   _nPrecov:=0.00
   dbselectarea("SB1")
   dbsetorder(1)
   if dbseek(xFilial("SB1")+_cCodpro)
      _cDespro:=left(SB1->B1_DESC,33)
      _nPrecov:=SB1->B1_PRV1
   endif                                  
   DbSelectArea("TEM")
  
   @ li, 010 PSAY _cDespro         picture "@!"       
   @ li, 047 PSAY QUANT            picture "99999"
   @ li, 066 PSAY PRTABELA         picture "@E 999,999.99"
   @ li, 088 PSAY (QUANT*_nPrecov) picture "@E 999,999.99"                   

   _ntotqua := _ntotqua+QUANT
   _ntotc1  := _ntotc1+PRTABELA
   _ntotc2  := _ntotc2+(QUANT*_nPrecov)
  
   li:=li+1   
           
   dbselectarea("TEM") 
   dbskip()
	
Enddo
li++
@ li, 010 PSAY "Total geral --> "
@ li, 046 PSAY _ntotqua picture "999999"
@ li, 064 PSAY _ntotc1  picture "@E 9,999,999.99"
@ li, 086 PSAY _ntotc2  picture "@E 9,999,999.99"

DbCloseArea("TEM") 

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()

Return NIL


*************************
Static Function ValidPerg
*************************
cAlias := Alias()
aRegs  :={}

AADD(aRegs,{cPerg,"01","Emissao  de        ?","Emissao  de        ?","Emissao  de        ?","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Emissao ate        ?","Emissao ate        ?","Emissao ate        ?","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Grupo    de        ?","Grupo    de        ?","Grupo    de        ?","mv_ch3","C",04,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"04","Grupo   ate        ?","Grupo   ate        ?","Grupo   ate        ?","mv_ch4","C",04,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"05","Tabela   de        ?","Tabela   de        ?","Tabela   de        ?","mv_ch5","C",03,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Tabela  ate        ?","Tabela  ate        ?","Tabela  ate        ?","mv_ch6","C",03,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Selecione opcao    ?","Selecione opcao    ?","Selecione opcao    ?","mv_ch7","N",01,0,0,"C","","mv_par07","Por tabela","","","","","Por produto","","","","","","","","","","","","","","","","","","","",""})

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
