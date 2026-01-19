#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_MARPRD³ Autor ³ Eleandro Casagrande   ³ Data ³ Mar/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Margem de contribuicao por rota/grupo/subgpo/produto       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom Ltda                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

user function ml_marprd()

cString := "SD2"
titulo  := "Relatorio Margem de Contribuicao p/Rota e produto" 
cDesc1  := "Este programa ira emitir relatorio de margem de contribuicao conforme "
cDesc2  := "os parametros estabelecidos                                        "
cDesc3  := "Especifico para a distribuidora Divibom."
tamanho := "G"
aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
cPerg   := Padr("MLMPRD",Len(SX1->X1_GRUPO))
nTipo   := 0
cCancel := "*** Cancelado Pelo Operador ***"
lAbortPrint := .F.
oText := " "
cbcont  :=0
cbtext  := space(10)
li      := 80
m_pag   :=1
nomeprog:= wnrel :="ML_MARPRD"
nLastKey:= 0
                                                     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()
Pergunte(cPerg,.F.)

titulo := "Margem p/Rota/Grp/Sub/Prod. "+dtoc(mv_par03) + " a " +dtoc(mv_par04)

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
                    

// vendedores 
cQuery  := "SELECT A3.A3_COD, A3.A3_NOME"
cQuery := cQuery + "FROM "
cQuery := cQuery + RetSQLName("SA3") + " A3 "
cQuery := cQuery + "WHERE A3.A3_FILIAL = '" + xfilial("SA3") + "' "
cQuery := cQuery + "  AND A3.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "  AND A3.A3_COD BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cQuery := cQuery + "ORDER BY A3.A3_COD"
cQuery := ChangeQuery(cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"VEN",.f.,.f.)      

DbSelectArea("VEN")




// realizado
cQuery := ""
cQuery := "SELECT A1.A1_VEND, D2.D2_GRUPO, B1.B1_SUBGPO, D2.D2_COD, "
cQuery := cQuery + " B1.B1_VLR_IPI, B1.B1_IPI, B1.B1_VLR_ICM, B1.B1_UPRC, "
cQuery := cQuery + " B1.B1_UPRC + ( ((B1.B1_VLR_ICM * 17)/100) - ((B1.B1_UPRC * 12)/100) ) + "
cQuery := cQuery + " CASE B1.B1_VLR_IPI WHEN 0 THEN (B1.B1_UPRC * B1.B1_IPI)/100 ELSE B1.B1_VLR_IPI END AS CUSTOUNI, "
cQuery := cQuery + " SUM(D2.D2_QUANT) AS QUANTI, SUM(D2.D2_TOTAL) AS VLRMER, "
cQuery := cQuery + " SUM(CASE WHEN D2.D2_TES IN ('504','508','529') THEN D2.D2_TOTAL ELSE 0 END) AS VLRBON "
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
cQuery := cQuery + " AND D2.D2_QTDEDEV = 0 "     // apenas o que foi realmente vendido
cQuery := cQuery + " AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"'"
cQuery := cQuery + " AND A1.A1_VEND    BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
cQuery := cQuery + " AND B1.B1_GRUPO   BETWEEN '0001' AND '0006' "	
cQuery := cQuery + " GROUP BY A1.A1_VEND, D2.D2_GRUPO, B1.B1_SUBGPO, D2.D2_COD, B1.B1_VLR_IPI, B1.B1_IPI, B1.B1_VLR_ICM, B1.B1_UPRC "
cQuery := cQuery + " ORDER BY A1.A1_VEND, D2.D2_GRUPO, B1.B1_SUBGPO, D2.D2_COD "

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"REA",.f.,.f.)      

DbSelectArea("REA")



// devolucoes
/*
cQuery := "SELECT A3.A3_COD, D1.D1_GRUPO, B1.B1_SUBGPO, D1.D1_COD, "
cQuery := cQuery + " B1.B1_VLR_IPI, B1.B1_IPI, B1.B1_VLR_ICM, B1.B1_UPRC, "
cQuery := cQuery + " CASE B1.B1_VLR_IPI WHEN 0 THEN (B1.B1_UPRC * B1.B1_IPI)/100 ELSE B1.B1_VLR_IPI END AS CUSTOUNI, "
cQuery := cQuery + " SUM(D1.D1_QUANT) AS DEVOLU, SUM(D1.D1_TOTAL) AS VLRMER "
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
cQuery := cQuery + " GROUP BY A3.A3_COD, D1.D1_GRUPO , B1.B1_SUBGPO, D1.D1_COD, B1.B1_VLR_IPI, B1.B1_IPI, B1.B1_VLR_ICM, B1.B1_UPRC "
cQuery := cQuery + " ORDER BY A3.A3_COD, D1.D1_GRUPO , B1.B1_SUBGPO, D1.D1_COD "
cQuery := ChangeQuery(cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"DEV",.f.,.f.)      

MemoWrit("C:\QUERYA",cQuery)
*/


Return


  

//-----------------------
static function rptdetail 

//------------------------
// Cria arquivo temporario 
aCampos := {}

// venda
AADD(aCampos,{"TRB_CODROT" ,"C",03,0})     // Codigo da rota
AADD(aCampos,{"TRB_DESROT" ,"C",30,0})     // Descricao da rota
AADD(aCampos,{"TRB_CODGRU" ,"C",04,0})     // Codigo do grupo
AADD(aCampos,{"TRB_DESGRU" ,"C",20,0})     // Descricao do grupo
AADD(aCampos,{"TRB_CODSUB" ,"C",02,0})     // Codigo do subgrupo
AADD(aCampos,{"TRB_DESSUB" ,"C",20,0})     // Descricao do subgrupo
AADD(aCampos,{"TRB_CODPRO" ,"C",15,0})     // Codigo do produto
AADD(aCampos,{"TRB_DESPRO" ,"C",30,0})     // Descricao do produto
AADD(aCampos,{"TRB_QUANTI" ,"N",12,2})     // Quantidade vendida  
AADD(aCampos,{"TRB_CUSMAT" ,"N",12,2})     // Custo de materiais vendidos       
AADD(aCampos,{"TRB_VLRMER" ,"N",12,2})     // Valor da mercadoria revendida OU devolvida
AADD(aCampos,{"TRB_VLRPIS" ,"N",12,2})     // Valor do pis
AADD(aCampos,{"TRB_VLRCOF" ,"N",12,2})     // Valor do cofins
AADD(aCampos,{"TRB_VLRBON" ,"N",12,2})     // Valor das bonificacoes
// devolucoes
//AADD(aCampos,{"TRB_CUSDEV" ,"N",12,2})     // Custo das devolucoes
//AADD(aCampos,{"TRB_QTDDEV" ,"N",12,2})     // Quantidade devolvida 
//AADD(aCampos,{"TRB_VLRDEV" ,"N",12,2})     // Valor devolvido        
//AADD(aCampos,{"TRB_PISDEV" ,"N",12,2})     // Valor do pis credito
//AADD(aCampos,{"TRB_COFDEV" ,"N",12,2})     // Valor do cofins credito

//
cAlias  := "TRBPRO"
cArqTRB := CriaTrab(aCampos,.T.)

dbUseArea(.T.,,cArqTRB,cAlias,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mesmo em processadores velozes, a CriaTrab nunca provocar  erros:³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IndRegua("TRBPRO",cArqTrb,"TRB_CODROT+TRB_CODGRU+TRB_CODSUB+TRB_CODPRO")


// --------------------------------------
// inclui registros no arquivo temporario


dbselectarea("VEN")
dbgotop()
do while ! eof ()

   _cVend := ven -> a3_cod
        

   // inclui o realizado do vendedor_____________________________________________________________________  
   dbselectarea("REA")
   dbgotop()
   do while ! eof ()
           
      if rea -> a1_vend <> _cVend
         dbskip()
         loop
      endif                                    

      //
      dbselectarea("TRBPRO")
      if dbseek(_cVend + rea -> d2_grupo + rea -> b1_subgpo + rea -> d2_cod  )
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            
      TRB_CODROT := _cVend
      TRB_DESROT := posicione("SA3",1,xFilial("SA3") + rea -> a1_vend, "A3_NOME")
      TRB_CODGRU := rea -> d2_grupo
      TRB_DESGRU := posicione("SBM",1,xFilial("SBM") + rea -> d2_grupo, "BM_DESC")
      TRB_CODSUB := rea -> b1_subgpo
      TRB_DESSUB := posicione("SX5",1,xFilial("SX5") + "Z6" + rea -> b1_subgpo, "X5_DESCRI") 
      TRB_CODPRO := rea -> d2_cod
      TRB_DESPRO := posicione("SB1",1,xFilial("SB1") + rea -> d2_cod, "B1_DESC")
      TRB_CUSMAT := TRB_CUSMAT + ( rea -> quanti * round( rea -> custouni * 0.9075 , 2 ) )
      TRB_QUANTI := TRB_QUANTI + rea -> quanti
      TRB_VLRMER := TRB_VLRMER + rea -> vlrmer                                  
      TRB_VLRPIS := TRB_VLRPIS + round( ( rea -> vlrmer * 0.0165 ) , 2 )
      TRB_VLRCOF := TRB_VLRCOF + round( ( rea -> vlrmer * 0.0760 ) , 2 )
      TRB_VLRBON := TRB_VLRBON + rea -> vlrbon
      msunlock()              
            
      //          
      dbselectarea("REA")                          
      dbskip()      

   enddo      
        
                                         

   // inclui as devolucoes do vendedor e grupo_____________________________________________________________
   /*
   dbselectarea("DEV")
   dbgotop()
   do while ! eof () 
      if dev -> a3_cod <> _cVend
         dbskip()
         loop
      endif                                    
      //
      dbselectarea("TRBPRO")
      if dbseek(alltrim(_cVend) + dev -> d1_grupo + dev -> b1_subgpo + dev -> d1_cod)
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            
      TRB_CODROT := _cVend
      TRB_DESROT := posicione("SA3",1,xFilial("SA3") + dev -> a3_cod, "A3_NOME")
      TRB_CODGRU := dev -> d1_grupo
      TRB_DESGRU := posicione("SBM",1,xFilial("SBM") + dev -> d1_grupo, "BM_DESC")
      TRB_CODSUB := dev -> b1_subgpo
      TRB_DESSUB := posicione("SX5",1,xFilial("SX5") + "Z6" + dev -> b1_subgpo, "X5_DESCRI") 
      TRB_CODPRO := dev -> d1_cod
      TRB_DESPRO := posicione("SB1",1,xFilial("SB1") + dev -> d1_cod, "B1_DESC")
      //
      TRB_CUSDEV := TRB_CUSDEV + ( dev -> devolu * round( dev -> custouni * 0.9075 , 2 ) )
      TRB_QTDDEV := TRB_QTDDEV + dev -> devolu
      TRB_VLRDEV := TRB_VLRDEV + dev -> vlrmer                                  
      TRB_PISDEV := TRB_PISDEV + round( ( dev -> vlrmer * 0.0165 ) , 2 )
      TRB_COFDEV := TRB_COFDEV + round( ( dev -> vlrmer * 0.0760 ) , 2 )
      msunlock() 
      // 
      dbselectarea("DEV")
      dbskip()               

   enddo      
   */  
      
   //
       
   dbselectarea("VEN")
   dbskip()

enddo
   


titulo := "Margem p/Rota/Grp/Sub/Prod. "+dtoc(mv_par03) + " a " +dtoc(mv_par04)

// ------------------------------------------------------------------------------------------------  
// inicio da impressao
// ------------------------------------------------------------------------------------------------

//                   1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2         
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
cabec1 := "GRUPO  DESCRICAO   SUBG  DESCRICAO           PRODUTO    DESCRICAO                    QTD VEN     QTD DEV    VLR MEDIO     FATURAMENTO LIQ.     IMPOSTOS/COMISSAO/CPMF    CUSTO PROD. VENDIDO        M A R G E M    % MARG"
cabec2 := ""

_cVend  := "###"
_cGrupo := "####"
_cSubgp := "##"
_t01    := 0            
_t02    := 0
nvez    := 1
      
dbselectarea("TRBPRO")
dbgotop()                              
setregua(lastrec())
do while ! eof ()

   incregua()

   if _cVend <> trb_codrot
      li:=60
   endif   

   if li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
   endif            

   if _cVend <> trb_codrot
      @ li, 000 psay trb_codrot + " - " + trb_desrot 
      li++
      li++
      _cVend := trb_codrot
   endif   
                
   _encar  := ( 1.65 + 7.60 + 0.35 + 0.38 ) 
   _ftliq  := TRB_VLRMER 
   _margem := (_ftliq - round (( _ftliq * _encar )/100 , 2 ) - trb_cusmat )
                
   if _cGrupo <> trb_codgru
      @ li, 000 psay trb_codgru                          picture "@!"
      @ li, 007 psay left(trb_desgru , 11 )              picture "@!"
      _cGrupo := trb_codgru
   endif   
        
   if _cSubgp <> trb_codsub
      @ li, 020 psay trb_codsub                          picture "@!"
      @ li, 026 psay left(trb_dessub , 15 )              picture "@!" 
      _cSubgp = trb_codsub
   endif     
   
   @ li, 046 psay alltrim(trb_codpro)                    picture "@!"
   @ li, 056 psay left(trb_despro , 29)                  picture "@!"
   @ li, 086 psay trb_quanti                             picture "@E 9,999.99"
   //@ LI, 097 psay trb_qtddev                             picture "@E 9,999.99"
   @ li, 107 psay round(_ftliq / trb_quanti, 2)          picture "@E 999,999.99"
   @ li, 125 psay _ftliq                                 picture "@E 999,999.99"
   @ li, 146 psay round (( _ftliq * _encar )/100 , 2 )   picture "@E 999,999.99"
   @ li, 175 psay trb_cusmat                             picture "@E 999,999.99"        
   @ li, 196 psay _margem                                picture "@E 999,999.99"
   @ li, 210 psay round((_margem / _ftliq)*100 , 2)      picture "@E 999.99"

   _t01 := _t01 + _ftliq
   _t02 := _t02 + _ftliq

   li:=li+1
           
   dbselectarea("TRBPRO")
   dbskip() 

   if _cGrupo <> trb_codgru
      li++
      @ li, 007 psay "*** Total do grupo -> "
      @ li, 125 psay _t01  picture "@E 999,999.99"      
      li++
      li++     
      _t01:=0       
   endif   
   

enddo
li++
if li > 58
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
endif            
@ li, 007 psay "*** Total geral ----> "
@ li, 123 psay _t02  picture "@E 9,999,999.99"      

roda(cbCont,cbText,Tamanho)

// Deleta e fecha os arquivos temporarios
dbselectarea("VEN")
dbCloseArea()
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