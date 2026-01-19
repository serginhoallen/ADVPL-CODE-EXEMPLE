#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_MARCON³ Autor ³ Eleandro Casagrande   ³ Data ³ Mar/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Margem de contribuicao                                     ³±±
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

USER FUNCTION ML_MARCON()

cString := "SD2"
titulo  := "Relatorio Margem de Contribuicao" 
cDesc1  := "Este programa ira emitir relatorio de margem de contribuicao conforme "
cDesc2  := "os parametros estabelecidos                                        "
cDesc3  := "Especifico para a distribuidora Divibom."
tamanho := "G"
aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
cPerg   := Padr("MLMCON",Len(SX1->X1_GRUPO))
nTipo   := 0
cCancel := "*** Cancelado Pelo Operador ***"
lAbortPrint := .F.
oText := " "
cbcont  :=0
cbtext  := space(10)
li      := 80
m_pag   :=1
nomeprog:= wnrel :="ML_MARCON"
nLastKey:= 0
_deb01  := 0
_cre01  := 0
_deb02  := 0
_cre02  := 0
                                                     

//Verifica as perguntas selecionadas
_ValidPerg()
Pergunte(cPerg,.F.)

titulo := "Margem de Contribuicao por Rota "+dtoc(mv_par03) + " a " +dtoc(mv_par04)

//Envia controle para a funcao SETPRINT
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
cQuery := "SELECT A1.A1_VEND, D2.D2_GRUPO, D2.D2_COD, "
cQuery := cQuery + " B1.B1_VLR_IPI, B1.B1_IPI, B1.B1_VLR_ICM, B1.B1_UPRC, "
cQuery := cQuery + " B1.B1_UPRC + ( ((B1.B1_VLR_ICM * 17)/100) - ((B1.B1_UPRC * 12)/100) ) + "
cQuery := cQuery + " CASE B1.B1_VLR_IPI WHEN 0 THEN (B1.B1_UPRC * B1.B1_IPI)/100 ELSE B1.B1_VLR_IPI END AS CUSTOUNI, "
cQuery := cQuery + " SUM(D2.D2_QUANT-D2.D2_QTDEDEV) AS QUANT, SUM(D2.D2_TOTAL) AS VLRMER, "
cQuery := cQuery + " SUM(CASE WHEN D2.D2_TES IN ('504','508','529','551') THEN D2.D2_TOTAL ELSE 0 END) AS VLRBON "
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
If !Empty(mv_par05)
	cQuery := cQuery + " AND A1.A1_COD     = '"+MV_PAR05+"' " //alterado em 22/11/2008
	cQuery := cQuery + " AND A1.A1_LOJA    = '"+MV_PAR06+"' " //alterado em 22/11/2008
EndIf
cQuery := cQuery + " AND B1.B1_GRUPO   BETWEEN '0001' AND '0006' "
If !Empty(mv_par07)
	cQuery := cQuery + " AND B1.B1_COD     = '"+MV_PAR07+"'" //alterado em 22/11/2008
EndIf
cQuery := cQuery + " GROUP BY A1.A1_VEND, D2.D2_GRUPO, D2.D2_COD, B1.B1_VLR_IPI, B1.B1_IPI, B1.B1_VLR_ICM, B1.B1_UPRC "
cQuery := cQuery + " ORDER BY A1.A1_VEND, D2.D2_GRUPO, D2.D2_COD "
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"REA",.f.,.f.)      

DbSelectArea("REA")


// devolucoes
cQuery := "SELECT A3.A3_COD, SUM(D1.D1_TOTAL) AS VLRDEV "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName("SA3") + " A3, "
cQuery := cQuery + RetSqlName("SD1") + " D1, "
cQuery := cQuery + RetSqlName("SA1") + " A1  "
cQuery := cQuery + " WHERE A3.A3_FILIAL  = '"+XFILIAL("SA3")+"' "
cQuery := cQuery + "   AND D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "  
cQuery := cQuery + "   AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
cQuery := cQuery + "   AND A3.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "   AND D1.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "   AND A1.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "   AND D1.D1_FORNECE = A1.A1_COD "
cQuery := cQuery + "   AND D1.D1_LOJA    = A1.A1_LOJA "
cQuery := cQuery + "   AND A1.A1_VEND    = A3.A3_COD "
cQuery := cQuery + "   AND D1.D1_TIPO    = 'D' "
cQuery := cQuery + "   AND D1.D1_CF      = '1411' "
cQuery := cQuery + "   AND A1.A1_VEND BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
If !Empty(mv_par05)
	cQuery := cQuery + " AND A1.A1_COD     = '"+MV_PAR05+"' " //alterado em 22/11/2008
	cQuery := cQuery + " AND A1.A1_LOJA    = '"+MV_PAR06+"' " //alterado em 22/11/2008
EndIf
cQuery := cQuery + "   AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
If !Empty(mv_par07)
	cQuery := cQuery + "   AND D1.D1_COD   = '"+MV_PAR07+"' "//alterado em 22/11/2008
EndIf
cQuery := cQuery + " GROUP BY A3.A3_COD "
cQuery := cQuery + " ORDER BY A3.A3_COD "
cQuery := ChangeQuery(cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"DEV",.f.,.f.)      

DbSelectArea("DEV")



// despesas na contabilidade centro de custo a debito
cQuery := "SELECT CT2.CT2_CCD, CT2.CT2_DEBITO, SUM(CT2.CT2_VALOR) AS VLRDEB "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName("CT2") + " CT2 "
cQuery := cQuery + " WHERE CT2.CT2_FILIAL  = '"+XFILIAL("CT2")+"' "
cQuery := cQuery + "   AND CT2.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "   AND CT2.CT2_CCD BETWEEN '12101' AND '12199' "
cQuery := cQuery + "   AND CT2.CT2_DATA BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery := cQuery + " GROUP BY CT2.CT2_CCD, CT2.CT2_DEBITO "
cQuery := cQuery + " ORDER BY CT2.CT2_CCD, CT2.CT2_DEBITO "
cQuery := ChangeQuery(cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"DEB",.f.,.f.)      

DbSelectArea("DEB")




// despesas na contabilidade centro de custo a credito
cQuery := "SELECT CT2.CT2_CCC, CT2.CT2_CREDIT, SUM(CT2.CT2_VALOR) AS VLRCRE "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName("CT2") + " CT2 "
cQuery := cQuery + " WHERE CT2.CT2_FILIAL  = '"+XFILIAL("CT2")+"' "
cQuery := cQuery + "   AND CT2.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "   AND CT2.CT2_CCC  BETWEEN '12101' AND '12199' "
cQuery := cQuery + "   AND CT2.CT2_DATA BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery := cQuery + " GROUP BY CT2.CT2_CCC, CT2.CT2_CREDIT "
cQuery := cQuery + " ORDER BY CT2.CT2_CCC, CT2.CT2_CREDIT "
cQuery := ChangeQuery(cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"CRE",.f.,.f.)      

DbSelectArea("CRE")


// apuracao do custo fixo administrativo e indireto a DEBITO
cQuery := "SELECT SUM(CT2.CT2_VALOR) AS VLRDEB "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName("CT2") + " CT2 "
cQuery := cQuery + " WHERE CT2.CT2_FILIAL  = '"+XFILIAL("CT2")+"' "
cQuery := cQuery + "   AND CT2.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "   AND CT2.CT2_CCD BETWEEN '11101' AND '11199' "
cQuery := cQuery + "   AND CT2.CT2_DATA BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery := ChangeQuery(cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"AID",.f.,.f.)      

DbSelectArea("AID")
           
_deb01 := 0
if ! eof() 

   _deb01 := aid -> vlrdeb
   
endif


// apuracao do custo fixo administrativo e indireto a CREDITO
cQuery := "SELECT SUM(CT2.CT2_VALOR) AS VLRCRE "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName("CT2") + " CT2 "
cQuery := cQuery + " WHERE CT2.CT2_FILIAL  = '"+XFILIAL("CT2")+"' "
cQuery := cQuery + "   AND CT2.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "   AND CT2.CT2_CCC BETWEEN '11101' AND '11199' "
cQuery := cQuery + "   AND CT2.CT2_DATA BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery := ChangeQuery(cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"AIC",.f.,.f.)      

DbSelectArea("AIC")
           
_cre01 := 0
if ! eof ()
     
   _cre01 := aic -> vlrcre

endif



// apuracao do custo fixo administrativo e indireto a DEBITO
cQuery := "SELECT SUM(CT2.CT2_VALOR) AS VLRDEB "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName("CT2") + " CT2 "
cQuery := cQuery + " WHERE CT2.CT2_FILIAL  = '"+XFILIAL("CT2")+"' "
cQuery := cQuery + "   AND CT2.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "   AND CT2.CT2_CCD BETWEEN '12201' AND '12299' "
cQuery := cQuery + "   AND CT2.CT2_DATA BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery := ChangeQuery(cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"DDD",.f.,.f.)      

DbSelectArea("DDD")
           
_deb02 := 0
if ! eof() 

   _deb02 := ddd -> vlrdeb
   
endif


// apuracao do custo fixo administrativo e indireto a CREDITO
cQuery := "SELECT SUM(CT2.CT2_VALOR) AS VLRCRE "
cQuery := cQuery + " FROM "
cQuery := cQuery + RetSqlName("CT2") + " CT2 "
cQuery := cQuery + " WHERE CT2.CT2_FILIAL  = '"+XFILIAL("CT2")+"' "
cQuery := cQuery + "   AND CT2.D_E_L_E_T_ = ' ' "
cQuery := cQuery + "   AND CT2.CT2_CCC BETWEEN '12201' AND '12299' "
cQuery := cQuery + "   AND CT2.CT2_DATA BETWEEN '"+dtos(mv_par03)+"' AND '"+dtos(mv_par04)+"'"
cQuery := ChangeQuery(cQuery)

DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"CCC",.f.,.f.)      

DbSelectArea("CCC")

_cre02 := 0
if ! eof ()
     
   _cre02 := ccc -> vlrcre

endif




Return


  

//-----------------------
static function rptdetail 

//------------------------
// Cria arquivo temporario 
aCampos := {}

AADD(aCampos,{"TRB_CODROT" ,"C",03,0})     // Codigo da rota
AADD(aCampos,{"TRB_DESROT" ,"C",30,0})     // Descricao da rota
AADD(aCampos,{"TRB_CUSMAT" ,"N",12,2})     // Custo de materiais       
AADD(aCampos,{"TRB_VLRMER" ,"N",12,2})     // Valor da mercadoria revendida
AADD(aCampos,{"TRB_VLRPIS" ,"N",12,2})     // Valor do pis
AADD(aCampos,{"TRB_VLRCOF" ,"N",12,2})     // Valor do cofins
AADD(aCampos,{"TRB_VLRDEV" ,"N",12,2})     // Valor das devolucoes
AADD(aCampos,{"TRB_VLRBON" ,"N",12,2})     // Valor das bonificacoes
AADD(aCampos,{"TRB_VLRCRE" ,"N",12,2})     // Valor das despesas a credito
AADD(aCampos,{"TRB_VLRDEB" ,"N",12,2})     // Valor das despesas a debito 

//
cAlias  := "TRBPRO"
cArqTRB := CriaTrab(aCampos,.T.)

dbUseArea(.T.,,cArqTRB,cAlias,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mesmo em processadores velozes, a CriaTrab nunca provocar  erros:³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IndRegua("TRBPRO",cArqTrb,"TRB_CODROT")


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
      if dbseek(_cVend)
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            
      TRB_CODROT := _cVend
      TRB_DESROT := posicione("SA3",1,xFilial("SA3") + rea -> a1_vend, "A3_NOME")
      TRB_CUSMAT := TRB_CUSMAT + ( rea -> quant * round( rea -> custouni * 0.9075 , 2 ) )
      TRB_VLRMER := trb_vlrmer + rea -> vlrmer
      TRB_VLRBON := TRB_VLRBON + rea -> vlrbon
      msunlock()              
            
      //          
      dbselectarea("REA")
      dbskip()      

   enddo      


   // inclui as devolucoes do vendedor_____________________________________________________________________  
   dbselectarea("DEV")
   dbgotop()
   do while ! eof () 
     
      if dev -> a3_cod <> _cVend
         dbskip()
         loop
      endif                                    

      dbselectarea("TRBPRO")
      if dbseek(_cVend)
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            

      TRB_CODROT := _cVend               
      TRB_DESROT := posicione("SA3",1,xFilial("SA3") + dev -> a3_cod, "A3_NOME")
      TRB_VLRDEV := TRB_VLRDEV + dev -> vlrdev
      
      dbselectarea("DEV")
      dbskip()
   enddo  


   // inclui as despesas a debito_____________________________________________________________________  
   dbselectarea("DEB")
   dbgotop()
   do while ! eof () 

      _var := "0" + substr(deb -> ct2_ccd, 4, 2) + space(03)

      if _cVend <> _var  
         dbskip()
         loop
      endif   

      dbselectarea("TRBPRO")
      if dbseek(_cVend)
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            

      TRB_VLRDEB := trb_vlrdeb + deb -> vlrdeb

      dbselectarea("DEB")
      dbskip()
   enddo  



   // inclui as despesas a credito_____________________________________________________________________  
   dbselectarea("CRE")
   dbgotop()
   do while ! eof () 

      _var := "0" + substr(cre -> ct2_ccc, 4, 2) + space(03)

      if _cVend <> _var  
         dbskip()
         loop
      endif   

      dbselectarea("TRBPRO")
      if dbseek(_cVend)
         reclock("TRBPRO", .f. )
      else
         reclock("TRBPRO", .t. )
      endif            

      TRB_VLRCRE := trb_vlrcre + cre -> vlrcre
      dbselectarea("CRE")
      dbskip()
   enddo  
    
    
   dbselectarea("VEN")
   dbskip()

enddo
   




// ------------------------------------------------------------------------------------------------  
// inicio da impressao
// ------------------------------------------------------------------------------------------------

titulo := "Margem de Contribuicao por Rota "+dtoc(mv_par03) + " a " +dtoc(mv_par04)

//                   1         2         3         4         5         6         7         8         9         0         1          2        3         4         5         6         7         8         9         0         1         2         
//         0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
cabec1 := "ROTA   FATURAM. BRUTO      (-) DEVOLUCOES         FATURAM. - DEVOL.       (-) PIS S/FATURAM.     (-) COFINS S/FATURAM.      (-) CUSTO PROD VEND       (-) BONIFICACOES        (-) DESPESAS        M A R G E M      % MARGEM"
cabec2 := ""
      
_tot01 := _tot02 := _tot03 := _tot04 := _tot05:= _tot06 := _tot07 := _tot08 := _tot09 := 0
dbselectarea("TRBPRO")
dbgotop()                              
setregua(lastrec())
do while ! eof ()

   incregua()

   if li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)   
   endif            
 
   _ftdev := ( TRB_VLRMER - TRB_VLRDEV )
   _pis   := round( _ftdev * 0.0165 , 2 )  
   _cof   := round( _ftdev * 0.0760 , 2 )
   
   @ li, 000 psay TRB_CODROT                 picture "@!"
   @ li, 009 psay TRB_VLRMER                 picture "@E 9,999,999.99"  
   @ li, 029 psay TRB_VLRDEV                 picture "@E 9,999,999.99"  
   @ li, 054 psay _ftdev                     picture "@E 9,999,999.99"  
   @ li, 076 psay _pis                       picture "@E 9,999,999.99"  
   @ li, 102 psay _cof                       picture "@E 9,999,999.99"  
   @ li, 129 psay TRB_CUSMAT                 picture "@E 9,999,999.99"
   @ li, 152 psay TRB_VLRBON                 picture "@E 9,999,999.99"  
   @ li, 174 psay TRB_VLRDEB-TRB_VLRCRE      picture "@E 9,999,999.99"  

   _margem := ( _ftdev - _pis - _cof - TRB_CUSMAT - TRB_VLRBON - ( TRB_VLRDEB - TRB_VLRCRE) )
   @ li, 192 psay _margem                    picture "@E 9,999,999.99"    
   _permar := round ( ( _margem / _ftdev ) * 100 , 2 ) 
   @ li, 211 psay _permar                    picture "@E 999.99" 
           
   // total geral
   _tot01 := _tot01 + trb_vlrmer
   _tot02 := _tot02 + trb_vlrdev
   _tot03 := _tot03 + _ftdev
   _tot04 := _tot04 + _pis
   _tot05 := _tot05 + _cof
   _tot06 := _tot06 + trb_cusmat
   _tot07 := _tot07 + trb_vlrbon  
   _tot08 := _tot08 + ( trb_vlrdeb - trb_vlrcre )
   _tot09 := _tot09 + _margem

   li:=li+1
           
   dbselectarea("TRBPRO")
   dbskip() 

enddo

li++
@ li, 000 psay "Total"
@ li, 009 psay _tot01 picture "@E 9,999,999.99"
@ li, 029 psay _tot02 picture "@E 9,999,999.99"
@ li, 054 psay _tot03 picture "@E 9,999,999.99"
@ li, 076 psay _tot04 picture "@E 9,999,999.99"
@ li, 102 psay _tot05 picture "@E 9,999,999.99"
@ li, 129 psay _tot06 picture "@E 9,999,999.99"
@ li, 152 psay _tot07 picture "@E 9,999,999.99"
@ li, 174 psay _tot08 picture "@E 9,999,999.99"
@ li, 192 psay _tot09 picture "@E 9,999,999.99"
@ li, 211 psay round((_tot09 / _tot03)*100,2) picture "@E 999.99"

li:=li+5
@ li, 076 psay "==============================================="
li++
@ li, 076 psay "              R  E  S  U  M  O                 "
li++
@ li, 076 psay "==============================================="
li++
@ li, 076 psay "MARGEM DE CONTRIBUICAO"
@ li, 106 psay _tot09 picture "@E 99,999,999.99"
li++
@ li, 076 psay "(-) CUSTO FIXO"
@ li, 106 psay (_deb01 - _cre01) + (_deb02 - _cre02)    picture "@E 99,999,999.99"
li++
@ li, 076 psay "PROJECAO LUCRO"
@ li, 106 psay _tot09 - ((_deb01 - _cre01) + (_deb02 - _cre02)) picture "@E 99,999,999.99"

roda(cbCont,cbText,Tamanho)

// Deleta e fecha os arquivos temporarios
dbselectarea("VEN")
dbCloseArea()
dbselectarea("REA")
dbCloseArea()    
dbselectarea("DEV")
dbCloseArea()
dbselectarea("CRE")
dbCloseArea()
dbselectarea("DEB")
dbCloseArea()
dbselectarea("AID")
dbCloseArea()
dbselectarea("AIC")
dbCloseArea()
dbselectarea("CCC")
dbCloseArea()
dbselectarea("DDD")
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

Return

//Cria Perguntas no SX1
static Function _ValidPerg()

	local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3  GRPSXG
	AADD(_aRegs,{cPerg, "01", "Vendedor de                  ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",				"",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA3", ""})
	AADD(_aRegs,{cPerg, "02", "Vendedor ate                 ?", "",    "",    "mv_ch2", "C", 06, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA3", ""})
	AADD(_aRegs,{cPerg, "03", "Periodo  de                  ?", "",    "",    "mv_ch3", "D", 08, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",	 "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "04", "Periodo ate                  ?", "",    "",    "mv_ch4", "D", 08, 0,  0,     "G", "",   "mv_par04", "",           "",           "",           "",   "",   "",           "",           "",           "",	 "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "05", "Cliente                      ?", "",    "",    "mv_ch5", "C", 06, 0,  0,     "G", "",   "mv_par05", "",           "",           "",           "",   "",   "",           "",           "",           "",	 "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA1", ""})
	AADD(_aRegs,{cPerg, "06", "Loja                         ?", "",    "",    "mv_ch6", "C", 02, 0,  0,     "G", "",   "mv_par06", "",           "",           "",           "",   "",   "",           "",           "",           "",	 "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",    ""})
	AADD(_aRegs,{cPerg, "07", "Produto Igual a              ?", "",    "",    "mv_ch7", "C", 15, 0,  0,     "G", "",   "mv_par07", "",           "",           "",           "",   "",   "",           "",           "",           "",	 "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SB1", ""})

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
   
   restarea(_aArea)
Return   