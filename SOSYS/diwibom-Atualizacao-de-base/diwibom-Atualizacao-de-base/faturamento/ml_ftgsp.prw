#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³ ML_FTGSP ³ Autor ³ Eleandro Casagrande   ³ Data ³ Abr/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faturamento por vendedor/grupo/subgpo/produto               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ML_FTGSP()

//ÚÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro    ³
//³ mv_par01      Vendedor de              ³
//³ mv_par02      Vendedor ate             ³
//³ mv_par03      Grupo  de                ³
//³ mv_par04      Grupo  ate               ³
//³ mv_par05      Subgrupo de              ³
//³ mv_par06      Subgrupo ate             ³
//³ mv_par07      Produto  de              ³
//³ mv_par08      Produto  ate             ³
//³ mv_par09      Data inicial             ³
//³ mv_par10      Data final               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cPerg := Padr("MLFTGS",Len(SX1->X1_GRUPO))
ValidPerg()
pergunte(cPerg,.F.)

aLinha  := aOrd  :={}
cbcont  := 0
cbtxt   := space(10)
cabec1  := " GRUPO   DESCRICAO                SUBG   NOME DO SUBGPO          PRODUTO      NOME DO PRODUTO                      QTD CX          LITROS           VALOR"
cabec2  := cabec3  :=""
li      := 80
m_pag   := 1
cString := "SD2"
cDesc1  := OemToAnsi("Este programa tem como objetivo, demostrar o faturamento por")
cDesc2  := OemToAnsi("Vendedor/grupo/sub-gpo/produto")
cDesc3  := ""
tamanho := "G"
aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog:= wnrel   :="ML_FTGSP"
nLastKey:= 0
titulo  := "Fat Vend/Grupo/Subgpo/Produto"
cCancel := "***** CANCELADO PELO OPERADOR *****"
SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,tamanho)

If nLastKey == 27
   Set Filter To
   Return
Endif

SetDefault(aReturn,cString)                             

If nLastKey == 27
   Set Filter To
   Return
Endif


// gera os registro do arquivo temporario
Processa( { ||_CriaDADOS() } )	

titulo  := "Fat por Vendedor/Grupo/Subgrupo/Produto " + dtoc(mv_par09) + ' a ' + dtoc(mv_par10)

// imprime os registros do arquivo temporario
DbSelectArea("TMP")
RptStatus({|| RptDetail() })

Return





// -----------------------------------------------------------  
static Function _CriaDADOS

aCampos := {}
AADD(aCampos,{"_CODVEN" ,"C", 06, 00})
AADD(aCampos,{"_DESVEN" ,"C", 20, 00})
AADD(aCampos,{"_CODGRU" ,"C", 04, 00})
AADD(aCampos,{"_DESGRU" ,"C", 20, 00})
AADD(aCampos,{"_CODSUB" ,"C", 02, 00})
AADD(aCampos,{"_DESSUB" ,"C", 20, 00})
AADD(aCampos,{"_CODPRO" ,"C", 15, 00})
AADD(aCampos,{"_DESPRO" ,"C", 35, 00})
AADD(aCampos,{"_QTDCXS" ,"N", 12, 02})
AADD(aCampos,{"_QTDLIT" ,"N", 12, 02})
AADD(aCampos,{"_VLRTOT"	,"N", 12, 02})
cArq := CriaTrab(aCampos,.t.)
DbUseArea(.t.,,cArq,"TMP",.f.,.f.)

cArqInd	 	:= CriaTrab(NIL,.f.)
cChaveInd 	:= "_CODVEN+_CODGRU+_CODSUB+_CODPRO"
IndRegua("TMP",cArqInd,cChaveInd,,,"Selecionando registros... ")


dbselectarea("SA3")
ProcRegua(LastRec())
dbsetorder(1)
dbseek(xFilial("SA3") + mv_par01 , .t. )
do while ! eof() .and. sa3->a3_cod <=  mv_par02
   IncProc("Processando vendedor - " +sa3->a3_cod)
                    
   _cVendedor := sa3 -> a3_cod

   DbSelectArea("SA1")
   cQuery :=          "SELECT A1_COD, A1_LOJA, A1_NOME, A1_NREDUZ, A1_END, A1_CONTATO, A1_BAIRRO, "
   cQuery := cQuery + "A1_MUN, A1_EST, A1_TEL, A1_INSCR, A1_CGC, A1_COND, A1_LC, A1_RISCO, A1_TABELA, "
    //cQuery := cQuery + "A1_ULTCOM, A1_DTCAD, A1_DTCANC, A1_POTENCI, A1_EMAIL, A1_EXCLUSI, A1_POSFREG, "
   cQuery := cQuery + "A1_ULTCOM, A1_DTCAD, A1_DTCANC, A1_EMAIL, A1_EXCLUSI, A1_POSFREG, "
   cQuery := cQuery + "A1_METR, A1_CEP, A1_CODCAN "
   cQuery := cQuery + "FROM " + RetSqlName("SA1") + " A1 "
   cQuery := cQuery + "WHERE A1.A1_FILIAL   = '" + xFilial("SA1") + "' "
   cQuery := cQuery + "AND   A1.A1_VEND     = '" + _cVendedor     + "' "
   if mv_par11 == 1
      // ativos
      cQuery := cQuery + "AND   A1.A1_POSFREG <> 'N' "
   endif   
   if mv_par11 == 2
      // inativos
      cQuery := cQuery + "AND   A1.A1_POSFREG == 'N' "              
   endif            
   cQuery := cQuery + "AND   A1.D_E_L_E_T_ <> '*' "
   cQuery := cQuery + "ORDER BY A1_COD"

   cQuery := changequery(cquery)
   TCQuery cQuery NEW ALIAS "TMPIND"
   
   processa ({|| regua()},"Processando...")
     
   do while ! eof()    
   
      incproc("Processando..."+a1_nome)

      // buscando nos itens das notas fiscais o cliente   
      
      _cCliente := a1_cod
      _cLoja    := a1_loja
      
      dbselectarea("SD2")
      dbsetorder(9)
      dbseek(xFilial("SD2") + _cCliente + _cLoja )
      do while ! eof() .and. d2_filial+d2_cliente+d2_loja == xFilial("SD2") + _cCliente + _cLoja
         // seleciona vendedor (sf2)
         dbselectarea("SF2")
         dbsetorder(1)
         if dbseek(xFilial("SF2")+sd2->d2_doc+sd2->d2_serie)
            if sf2->f2_vend1 < mv_par01 .or. sf2->f2_vend1 > mv_par02
               dbselectarea("SD2")
               dbskip()
               loop
            endif
         endif     

         // seleciona grupo do produto
         if sd2 -> d2_grupo < mv_par03 .or. sd2 -> d2_grupo > mv_par04
            dbselectarea("SD2")
            dbskip()
            loop
         endif

         // seleciona o produto
         if sd2 -> d2_cod < mv_par07 .or. sd2 -> d2_cod > mv_par08
            dbselectarea("SD2")
            dbskip()
            loop
         endif

         // seleciona subgrupo (sb1)
         dbselectarea("SB1")
         dbsetorder(1)
         if dbseek(xFilial("SB1")+sd2->d2_cod )
            if sb1->b1_subgpo < mv_par05 .or. sb1->b1_subgpo > mv_par06
               dbselectarea("SD2")
               dbskip()
               loop
            endif
         endif

         // seleciona tipo da nota
         if sd2 -> d2_tipo <> "N"
            dbselectarea("SD2")
            dbskip()
            loop
         endif                    
         
         // seleciona data da emissao
         if sd2 -> d2_emissao < mv_par09 .or. sd2 -> d2_emissao > mv_par10
            dbselectarea("SD2")
            dbskip()
            loop
         endif                       
                                                                     
         dbselectarea("TMP")
         if !dbseek(sa3->a3_cod + sd2->d2_grupo + sb1->b1_subgpo + sd2->d2_cod)
            reclock("TMP",.T.)
         else                    
            reclock("TMP",.F.)
         endif      
         tmp -> _codven  := sa3 -> a3_cod
         tmp -> _desven  := sa3 -> a3_nome
         tmp -> _codgru  := sb1 -> b1_grupo
         tmp -> _desgru  := posicione("SBM",1,xFilial("SBM")+sb1->b1_grupo,"BM_DESC")
         tmp -> _codsub  := sb1 -> b1_subgpo 
         tmp -> _dessub  := posicione("SX5",1,xFilial("SX5")+"Z6"+sb1->b1_subgpo,"X5_DESCRI")
         tmp -> _codpro  := sd2 -> d2_cod
         tmp -> _despro  := sb1 -> b1_desc
         tmp -> _qtdcxs  := tmp -> _qtdcxs + sd2 -> d2_quant
         tmp -> _qtdlit  := tmp -> _qtdlit + sd2 -> d2_qtsegum
         tmp -> _vlrtot  := tmp -> _vlrtot + sd2 -> d2_total 
      
         dbselectarea("SD2")
         dbskip()    
         
      enddo 

      dbselectarea("tmpind")
      dbskip()
      
   enddo   
   
   dbselectarea("tmpind")
   DbCloseArea()
   
   dbselectarea("SA3")
   dbskip()

enddo

return




// -----------------------------------------------------------  
static Function RptDetail

// GRUPO   NOME DO GRUPO          SUBGPO   NOME DO SUBGPO         PRODUTO           NOME DO PRODUTO                 QTD CX       LITROS       VALOR"
// X---X   X------------------X   X----X   X------------------X   X-------------X   X-----------------------X   XXX,XXX.XX   XXX,XXX.XX   XXX,XXX.XX
// 0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//           1         2         3         4         5         6         7         8         9        10        11        12        13        14

_cCodVen := "####"
_cCodGru := "####"
_cCodSub := "##"
_nTot1   := 0
_nTot2   := 0
_nTot3   := 0
//20190205 - Criação de totais por linha de produto
nTotCxs  := 0
nTotLts  := 0
nTotVlr  := 0

dbselectarea("TMP")
count to _lastrec
dbgotop()
setregua(_lastrec)

do while ! eof ()

   incproc()

   if li>=60
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
   endif
                
   if _CODVEN <> _cCodVen  
      @ li, 000 psay " *** Vendedor : "  + trim(_CODVEN) + " - " + _DESVEN 
      li:=li+2 
      _cCodVen := _CODVEN
   endif
     
   if _CODGRU <> _cCodGru   
   	  //20190205 - Total por linha de produto
   	  @ li, 001 psay "TOTAL" 
	  @ li, 108 psay nTotCxs  picture  "99,999,999.99"
	  @ li, 124 psay nTotLts  picture  "99,999,999.99"
	  @ li, 140 psay nTotVlr  picture  "99,999,999.99"
	  
	  nTotCxs  := 0
	  nTotLts  := 0
	  nTotVlr  := 0
	  	  
      li++
      li++
      @ li, 001 psay _CODGRU
      @ li, 009 psay left(_DESGRU , 20)
      _cCodGru := _CODGRU
   endif
   
   if _CODSUB <> _cCodSub   
      @ li, 036 psay _CODSUB
      @ li, 041 psay left(_DESSUB , 20)
      _cCodSub := _CODSUB
   endif   
   
   @ li, 066 psay TRIM(_CODPRO)
   @ li, 079 psay left(_DESPRO , 25)
   @ li, 111 psay _QTDCXS  picture "999,999.99"
   @ li, 127 psay _QTDLIT  picture "999,999.99"
   @ li, 143 psay _VLRTOT  picture "999,999.99"
   
   li++
   
   //20190205
   nTotCxs  += _QTDCXS
   nTotLts  += _QTDLIT
   nTotVlr  += _VLRTOT
   
   _nTot1 := _nTot1 + _QTDCXS
   _nTot2 := _nTot2 + _QTDLIT
   _nTot3 := _nTot3 + _VLRTOT
   
   dbskip() 

enddo
    
li++

@ li, 090 psay "Total ->"
@ li, 108 psay _nTot1  picture  "99,999,999.99"
@ li, 124 psay _nTot2  picture  "99,999,999.99"
@ li, 140 psay _nTot3  picture  "99,999,999.99"

dbselectarea("TMP")
dbclosearea()

if ( aReturn[5]==1 )
   Set Print to
   dbCommitall()
   ourspool(wnrel)
endif

MS_Flush()

return                        


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static Function ValidPerg
cAlias := Alias()
aRegs  :={}

AADD(aRegs,{cPerg,"01","Vendedor de        ?","Vendedor de        ?","Vendedor de        ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"02","Vendedor ate       ?","Vendedor ate       ?","Vendedor ate       ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"03","Grupo de           ?","Grupo de           ?","Grupo de           ?","mv_ch3","C",04,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"04","Grupo ate          ?","Grupo ate          ?","Grupo ate          ?","mv_ch4","C",04,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"05","Sub Grupo De       ?","Sub Grupo De       ?","Sub Grupo De       ?","mv_ch5","C",02,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","Z6 ",""})
AADD(aRegs,{cPerg,"06","Sub Grupo Ate      ?","Sup Grupo Ate      ?","Sub Grupo Ate      ?","mv_ch6","C",02,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","Z6 ",""})
AADD(aRegs,{cPerg,"07","Produto de         ?","Produto de         ?","Produto de         ?","mv_ch7","C",15,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(aRegs,{cPerg,"08","Produto ate        ?","Produto ate        ?","Produto ate        ?","mv_ch8","C",15,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(aRegs,{cPerg,"09","Data inicial       ?","Data inicial       ?","Data inicial       ?","mv_ch9","D",08,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"10","Data final         ?","Data final         ?","Data final         ?","mv_cha","D",08,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"11","Selecione          ?","Selecione          ?","Selecione          ?","mv_chb","N",01,0,0,"C","","mv_par11","Ativos","","","","","Inativos","","","","","Todos","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)                                                                                  
For i:=1 to Len(aRegs)
    RecLock('SX1',!DbSeek(cPerg+aRegs[i,2]))
    For j:=1 to FCount()
        If j <= Len(aRegs[i]) .and. !(left(alltrim(FieldName(j)),6) $ 'X1_PRE/X1_CNT')
           FieldPut(j,aRegs[i,j])
        EndIf
    Next
    MsUnlock()
Next
DbSelectArea(cAlias)

Return


*************************
Static Function regua
*************************

procregua(reccount())

return
