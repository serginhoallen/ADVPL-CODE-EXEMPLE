#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_CUSGRP ³ Autor ³ Eleandro Casagrande  ³ Data ³ Mar/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de custo por grupo de produtos vendidos          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdeÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

user function ml_cusgrp()

cString := "SD2"
titulo  := "Relatorio Custo por Grupo de Produtos Vendidos" 
cDesc1  := "Este programa ira emitir relatorio do custo por grupo de produtos vendidos conforme "
cDesc2  := "os parametros estabelecidos                                        "
cDesc3  := "Especifico para a distribuidora Divibom."
tamanho := "M"
aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
cPerg   := Padr("MLCGRP",Len(SX1->X1_GRUPO))
nTipo   := 0
cCancel := "*** Cancelado Pelo Operador ***"
lAbortPrint := .F.
oText := " "
cbcont  :=0
cbtext  := space(10)
li      := 80
m_pag   :=1
nomeprog:= wnrel :="ML_CUSGRP"
nLastKey:= 0
                                                     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()
Pergunte(cPerg,.F.)

titulo := "Custo p/Rota/Grupo/Produtos vendidos "+dtoc(mv_par03) + " a " +dtoc(mv_par04) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey==27
   Return
Endif

SetDefault(aReturn,cString)

If nLastKey==27
   Return
Endif


                                      
//----------------------  
// Processa querys 
Processa({|| ApenDB() })
                        

//----------------------------------
// Gera arquivo temporario e imprime
RptStatus({|| RptDetail() })


Return

                                                    




// ----------------------
// Querys 
Static function ApenDB ()
                    


// realizado
cQuery := ""
cQuery := "SELECT A1.A1_VEND, D2.D2_GRUPO, D2.D2_COD, "
cQuery := cQuery + " B1.B1_VLR_IPI, B1.B1_IPI, B1.B1_VLR_ICM, B1.B1_UPRC, "
cQuery := cQuery + " B1.B1_UPRC + ( ((B1.B1_VLR_ICM * 17)/100) - ((B1.B1_UPRC * 12)/100) ) + "
cQuery := cQuery + " CASE B1.B1_VLR_IPI WHEN 0 THEN (B1.B1_UPRC * B1.B1_IPI)/100 ELSE B1.B1_VLR_IPI END AS CUSTOUNI, "
cQuery := cQuery + " SUM(D2.D2_QUANT) AS QUANT "
cQuery := cQuery + " FROM " 
cQuery := cQuery + RetSqlName("SD2") + " D2 ,"
cQuery := cQuery + RetSqlName("SB1") + " B1 ,"
cQuery := cQuery + RetSqlName("SA1") + " A1 ,"
cQuery := cQuery + RetSqlName("SF4") + " F4 "
cQuery := cQuery + " WHERE D2.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND B1.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND A1.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND F4.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND D2.D2_FILIAL = '"+XFILIAL("SD2")+"'"
cQuery := cQuery + " AND B1.B1_FILIAL = '"+XFILIAL("SB1")+"'"
cQuery := cQuery + " AND A1.A1_FILIAL = '"+XFILIAL("SA1")+"'"
cQuery := cQuery + " AND F4.F4_FILIAL = '"+XFILIAL("SF4")+"'"
cQuery := cQuery + " AND D2.D2_COD = B1.B1_COD "
cQuery := cQuery + " AND D2.D2_CLIENTE = A1.A1_COD "
cQuery := cQuery + " AND D2.D2_TES     = F4.F4_CODIGO "
cQuery := cQuery + " AND F4.F4_CALCLIT = 'S' "    
cQuery := cQuery + " AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"'"
cQuery := cQuery + " AND A1.A1_VEND    BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
cQuery := cQuery + " AND B1.B1_GRUPO   BETWEEN '0001' AND '0007' "	
cQuery := cQuery + " GROUP BY A1.A1_VEND, D2.D2_GRUPO, D2.D2_COD, B1.B1_VLR_IPI, B1.B1_IPI, B1.B1_VLR_ICM, B1.B1_UPRC "
cQuery := cQuery + " ORDER BY A1.A1_VEND, D2.D2_GRUPO, D2.D2_COD "

//MemoWrit("C:\QUERY1",cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"REA",.f.,.f.)      

DbSelectArea("REA")




// devolucoes
cQuery := "SELECT A3.A3_COD, D1.D1_GRUPO AS GRUPO, D1.D1_COD, SUM(D1.D1_QUANT) AS DEVOLU "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName("SD1") + " D1, "
cQuery := cQuery + RetSqlName("SA1") + " A1, "
cQuery := cQuery + RetSqlName("SB1") + " B1, "
cQuery := cQuery + RetSqlName("SA3") + " A3  "
cQuery := cQuery + " WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "  
cQuery := cQuery + "   AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
cQuery := cQuery + "   AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "  
cQuery := cQuery + "   AND A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "  
cQuery := cQuery + "   AND D1.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "   AND A1.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "   AND B1.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "   AND A3.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "   AND D1.D1_FORNECE = A1.A1_COD "
cQuery := cQuery + "   AND D1.D1_LOJA    = A1.A1_LOJA "
cQuery := cQuery + "   AND A1.A1_VEND    = A3.A3_COD "
cQuery := cQuery + "   AND D1.D1_TIPO    = 'D' "
cQuery := cQuery + "   AND D1.D1_CF      = '1411' "
cQuery := cQuery + "   AND D1.D1_COD     = B1.B1_COD "
cQuery := cQuery + "   AND D1.D1_LOCAL   = '01' "
cQuery := cQuery + "   AND B1.B1_ENVDMIS = 'S' "
cQuery := cQuery + "   AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery := cQuery + "   AND A1.A1_VEND    BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
cQuery := cQuery + " GROUP BY A3.A3_COD, D1.D1_GRUPO, D1.D1_COD "
cQuery := cQuery + " ORDER BY A3.A3_COD, D1.D1_GRUPO, D1.D1_COD "
cQuery := ChangeQuery(cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"DEV",.f.,.f.)      

DbSelectArea("DEV")



Return


  

//-----------------------
static function rptdetail 

//------------------------
// Cria arquivo temporario 
aCampos := {}

AADD(aCampos,{"TRB_CODROT" ,"C",03,0})     // Codigo da rota
AADD(aCampos,{"TRB_DESROT" ,"C",30,0})     // Descricao da rota
AADD(aCampos,{"TRB_CODGRU" ,"C",04,0})     // Codigo do grupo       
AADD(aCampos,{"TRB_DESGRU" ,"C",30,0})     // Descricao do grupo         
AADD(aCampos,{"TRB_CODPRO" ,"C",15,0})     // Codigo do produto          
AADD(aCampos,{"TRB_DESPRO" ,"C",40,0})     // Descricao do produto  
AADD(aCampos,{"TRB_CUSUNI" ,"N",12,2})     // Custo unitario           
AADD(aCampos,{"TRB_QTDVEN" ,"N",12,2})     // Quantidade vendida na primeira unidade medida       
AADD(aCampos,{"TRB_QTDDEV" ,"N",12,2})     // Quantidade devolvida 

//

cAlias  := "TRBPRO"
cArqTRB := CriaTrab(aCampos,.T.)
cArq1   := Substr(cArqTRB,1,7) + "1"

DbUseArea(.T.,,cArqtrb,cAlias,.T.,.F.)

//dbUseArea(.T.,,cArqTRB,cAlias,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mesmo em processadores velozes, a CriaTrab nunca provocar  erros:³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//IndRegua("TRBPRO",cArqTrb,"TRB_CODROT+TRB_CODGRU+TRB_CODPRO",,,"Selecionando registros..." )

index on TRB_CODROT + TRB_CODGRU + TRB_CODPRO TO &cArq1
set index to &cArq1

// ------------------------------------------------
// inclui registros no arquivo temporario REALIZADO

dbselectarea("REA")
dbgotop()
do while ! eof ()

   _cVend := rea -> a1_vend

   //
   dbselectarea("TRBPRO")
   if dbseek(_cVend + rea -> d2_grupo + rea -> d2_cod )
      reclock("TRBPRO", .f. )
   else
      reclock("TRBPRO", .t. )
   endif            
   TRB_CODROT := _cVend
   TRB_DESROT := posicione("SA3",1,xFilial("SA3") + rea -> a1_vend,"A3_NOME")
   TRB_CODGRU := rea -> d2_grupo
   TRB_DESGRU := posicione("SBM",1,xFilial("SBM") + rea -> d2_grupo,"BM_DESC")
   TRB_CODPRO := rea -> d2_cod
   TRB_DESPRO := posicione("SB1",1,xFilial("SB1") + rea -> d2_cod,"B1_DESC")
   TRB_CUSUNI := round( rea -> custouni * 0.9075 , 2 )
   TRB_QTDVEN := trb_qtdven + rea -> quant
   msunlock() 
   //          
   dbselectarea("REA")
   dbskip()      

enddo      



// ------------------------------------------------------
// inclui registros no arquivo temporario DEVOLUCOES

dbselectarea("DEV")
dbgotop()
do while ! eof ()

   _cVend := alltrim(dev -> a3_cod)

   //
   dbselectarea("TRBPRO")
   if dbseek(_cVend + dev -> grupo + dev -> d1_cod )
      reclock("TRBPRO", .f. )
   else
      reclock("TRBPRO", .t. )
   endif            
   TRB_CODROT := _cVend
   TRB_DESROT := posicione("SA3",1,xFilial("SA3") + dev -> a3_cod,"A3_NOME")
   TRB_CODGRU := dev -> grupo
   TRB_DESGRU := posicione("SBM",1,xFilial("SBM") + dev -> grupo,"BM_DESC")
   TRB_CODPRO := dev -> d1_cod
   TRB_DESPRO := posicione("SB1",1,xFilial("SB1") + dev -> d1_cod,"B1_DESC")
   TRB_QTDDEV := trb_qtddev + dev -> DEVOLU     
   msunlock() 
   //          
   dbselectarea("DEV")
   dbskip()      

enddo      


// ------------------------------------------------------------------------------------------------  
// inicio da impressao
// ------------------------------------------------------------------------------------------------

titulo := "Custo p/Rota/Grupo/Produtos vendidos "+dtoc(mv_par03) + " a " +dtoc(mv_par04) 

//                   1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2         
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
cabec1 := "PRODUTO      DESCRICAO DO PRODUTO                  TOTAL VENDA 1a UM       TOTAL DEVOL 1a UM      CUSTO UNITARIO     CUSTO LIQUIDO"
cabec2 := ""

_xRota  := "###"
_xGrup  := "####"
_ntotr  := 0   
_ntotg  := 0    
_ntotge := 0
dbselectarea("TRBPRO")
dbgotop()
setregua(lastrec())
do while ! eof ()
   incregua()
   if li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
   endif            
   if _xRota <> trb_codrot        
      li++
      @ li, 001 psay "** Rota: " + trb_codrot + " - " + trb_desrot
      li++                                   
      _xRota := trb_codrot
   endif
   if _xGrup <> trb_codgru
      li++
      @ li, 013 psay "Grupo: " + trb_codgru + " - " + trb_desgru
      li++                
      _xGrup := trb_codgru
   endif             

   @ li, 000 psay left(TRB_CODPRO , 10)
   @ li, 013 psay left(TRB_DESPRO , 35)
   @ li, 058 psay TRB_QTDVEN                            picture "999,999.99"
   @ li, 078 psay TRB_QTDDEV                            picture "999,999.99"
   @ li, 100 psay TRB_CUSUNI                            picture "999,999.99"
   @ li, 120 psay Round((TRB_QTDVEN-TRB_QTDDEV)*TRB_CUSUNI , 2 )   picture "999,999.99"
   li:=li+1
           
   // totais do relatorio
   _ntotr  := _ntotr  + Round((TRB_QTDVEN-TRB_QTDDEV) * TRB_CUSUNI , 2 )
   _ntotg  := _ntotg  + Round((TRB_QTDVEN-TRB_QTDDEV) * TRB_CUSUNI , 2 )
   _ntotge := _ntotge + Round((TRB_QTDVEN-TRB_QTDDEV) * TRB_CUSUNI , 2 )

   dbselectarea("TRBPRO")
   dbskip() 
   
   if _xGrup <> trb_codgru
      li++
      @ li, 013 psay "Total do grupo"
      @ li, 116 psay _ntotg picture "999,999,999.99"
      li++ 
      _ntotg := 0
   endif      

   if _xRota <> trb_codrot 
   
      li++       
      @ li, 001 psay "** Total da rota " + _xRota
      @ li, 116 psay _ntotr picture "999,999,999.99"
      li++
      _ntotr := 0
      
      if !eof ()
         li:=80
      endif   
       
   endif

enddo

li++
@ li, 001 psay "** Total geral "
@ li, 116 psay _ntotge picture "999,999,999.99"

roda(cbCont,cbText,Tamanho)


// Deleta e fecha os arquivos temporarios
dbselectarea("REA")
dbCloseArea()
dbSelectArea("TRBPRO")
dbCloseArea()
Ferase(cArqTRB+".DBF")
Ferase(cArqTRB+".IDX")

Set Device To Screen
Set Printer To

If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()



return                                         




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static Function ValidPerg 

cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Vendedor de        ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"02","Vendedor ate       ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"03","Periodo  de        ?","","","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Periodo ate        ?","","","mv_ch4","D",08,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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

