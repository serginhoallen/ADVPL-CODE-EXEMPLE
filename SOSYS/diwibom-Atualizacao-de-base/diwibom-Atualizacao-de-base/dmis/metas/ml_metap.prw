#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_METAP ³ Autor ³  Eleandro Casagrande  ³ Data ³ Ago/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressao do comparativo Estimativas X Realizado           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ML_METAP()
   

//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro         ³
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01    Vendedor  de                    ³
//³ mv_par02    Vendedor ate                    ³
//³ mv_par03    Ano/Mes base comparar           ³
//³ mv_par04    Considera grupo de              ³
//³ mv_par05    Considera grupo ate             ³
//³ mv_par06    Considera TES  de               ³
//³ mv_par07    Considera TES ate               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString  := "SZM"
cDesc1   := OemToAnsi("Este programa tem como objetivo, imprimir o comparativo das estimativas")
cDesc2   := OemToAnsi("de vendas X vendas realizadas") 
cDesc3   := ""
tamanho  := "G"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "MLMETAP"
wnrel    := nomeprog
aLinha   := {}
nLastKey := 0
nTipo    := 0
titulo   := "Estimativa Vendas X Realizado"
cCancel  := "***** CANCELADO PELO OPERADOR *****"
cPerg    := Padr("MLMETP",Len(SX1->X1_GRUPO))
aOrd     := {"Por Codigo"}
li       := 80
m_pag    := 1
cArq     := ""
cArqInd  := ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perguntas no arquivo SX1                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,tamanho)

If nLastKey == 27
   Set Filter To
   Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Set Filter To
   Return
Endif

              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Query temporária para impressao do relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa( { ||_ApendDB() } )	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do relatorio                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RptDetail() })
            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ deleta tabelas temporarias                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbclosearea("TMP1")
dbclosearea("TMP2")
dbclosearea("TMP3")
ferase(cArq)
ferase(cArqInd)

RETURN(.T.)





//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Query temporaria                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
STATIC Function _ApendDB


// buscando as informacoes das estimativas de venda 
cQuery := "SELECT ZM.ZM_VEND AS VENDE, B1.B1_GRUPO AS GRUPO, ZM.ZM_COD AS CODPROD, SUM(ZM.ZM_ESTCXS) AS ESTCXS, "
cQuery := cQuery + " SUM(ZM.ZM_ESTDIN) AS ESTDIN, SUM(ZM.ZM_ESTLTS) AS ESTLTS "
cQuery := cQuery + " FROM " 
cQuery := cQuery + RetSqlName("SZM") + " ZM (nolock),"
cQuery := cQuery + RetSqlName("SB1") + " B1 (nolock)"

cQuery := cQuery + " WHERE ZM.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND B1.D_E_L_E_T_ <> '*'"

cQuery := cQuery + " AND ZM.ZM_FILIAL = '"+XFILIAL("SZM")+"'"
cQuery := cQuery + " AND B1.B1_FILIAL = '"+XFILIAL("SB1")+"'"

cQuery := cQuery + " AND ZM.ZM_COD = B1.B1_COD"

cQuery := cQuery + " AND ZM.ZM_ANOMES = '"+MV_PAR03+"' "
cQuery := cQuery + " AND B1.B1_GRUPO BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"'"
cQuery := cQuery + " AND ZM.ZM_VEND  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
		
cQuery := cQuery + " GROUP BY ZM.ZM_VEND, B1.B1_GRUPO, ZM.ZM_COD"

DbUseArea(.t.,'TOPCONN',TCGenQry(,,cQuery),"TMP1",.f.,.f.)



// buscando as informacoes das vendas realizadas
cQuery := "SELECT F2.F2_VEND1 AS VENDE, D2.D2_GRUPO AS GRUPO, D2.D2_COD AS CODPROD, SUM(D2.D2_QUANT) AS QUANT, "
cQuery := cQuery + " SUM(D2.D2_TOTAL) AS VALFAT , SUM(D2.D2_QTSEGUM) AS LITROS "
cQuery := cQuery + " FROM " 
cQuery := cQuery + RetSqlName("SD2") + " D2 (nolock),"
cQuery := cQuery + RetSqlName("SB1") + " B1 (nolock),"
cQuery := cQuery + RetSqlName("SF2") + " F2 (nolock),"
cQuery := cQuery + RetSqlName("SF4") + " F4 (nolock)"

cQuery := cQuery + " WHERE D2.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND B1.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND F2.D_E_L_E_T_ <> '*'"
cQuery := cQuery + " AND F4.D_E_L_E_T_ <> '*'"

cQuery := cQuery + " AND D2.D2_FILIAL = '"+XFILIAL("SD2")+"'"
cQuery := cQuery + " AND B1.B1_FILIAL = '"+XFILIAL("SB1")+"'"
cQuery := cQuery + " AND F2.F2_FILIAL = '"+XFILIAL("SF2")+"'"
cQuery := cQuery + " AND F4.F4_FILIAL = '"+XFILIAL("SF4")+"'"
cQuery := cQuery + " AND F4.F4_CODIGO BETWEEN '" + mv_par06 + "' AND '" + mv_par07 + "'"

cQuery := cQuery + " AND D2.D2_COD = B1.B1_COD"
cQuery := cQuery + " AND D2.D2_TES = F4.F4_CODIGO"
cQuery := cQuery + " AND D2.D2_DOC = F2.F2_DOC"
cQuery := cQuery + " AND D2.D2_SERIE = F2.F2_SERIE"

cQuery := cQuery + " AND LEFT(D2.D2_EMISSAO,6) = '"+MV_PAR03+"' "
cQuery := cQuery + " AND B1.B1_GRUPO BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"'"
cQuery := cQuery + " AND F2.F2_VEND1 BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"
		
cQuery := cQuery + " GROUP BY F2.F2_VEND1, D2.D2_GRUPO, D2.D2_COD"

DbUseArea(.t.,'TOPCONN',TCGenQry(,,cQuery),"TMP2",.f.,.f.)

 

// cria arquivo temporario prepararando os dados para a impressao do relatorio
cInd    := ""
aCampos := {}

aAdd (aCampos, { "VENDE"    ,"C", 06, 0 })
aAdd (aCampos, { "GRUPO"    ,"C", 04, 0 })
aAdd (aCampos, { "CODPRO"   ,"C", 06, 0 })
aAdd (aCampos, { "ESTCXS"   ,"N", 14, 2 })
aAdd (aCampos, { "REACXS"   ,"N", 14, 2 })
aAdd (aCampos, { "ESTLTS"   ,"N", 14, 2 })
aAdd (aCampos, { "REALTS"   ,"N", 14, 2 })
aAdd (aCampos, { "ESTDIN"   ,"N", 14, 2 })
aAdd (aCampos, { "READIN"   ,"N", 14, 2 })

cInd    := "VENDE+GRUPO+CODPRO"
cArq    := CriaTrab(aCampos,.T.)
cArqInd := CriaTrab(NIL,.f.)
dbUseArea (.T., , cArq, "TMP3", .F., .F.)
IndRegua("TMP3",cArqInd,cInd,,,"Selecionando Registros...")
dbgotop()
                 

// as estimativas de venda
dbselectarea("TMP1")    
ProcRegua(LastRec())
dbgotop()
do while ! eof ()
   incproc("Processando Estimativas de Venda..."+strzero(recno(),5) )
              
   dbselectarea("TMP3")
   if dbseek(TMP1->VENDE + TMP1->GRUPO + TMP1->CODPROD)
      reclock("TMP3", .f. )
   else
      reclock("TMP3", .t. )
   endif            
   TMP3->VENDE  := TMP1->VENDE
   TMP3->GRUPO  := TMP1->GRUPO
   TMP3->CODPRO := TMP1->CODPROD
   TMP3->ESTCXS := TMP3->ESTCXS + TMP1->ESTCXS
   TMP3->ESTLTS := TMP3->ESTLTS + TMP1->ESTLTS
   TMP3->ESTDIN := TMP3->ESTDIN + TMP1->ESTDIN  
   msunlock()
   
   dbselectarea("TMP1")    
   dbskip()   
enddo


// as vendas realizadas
dbselectarea("TMP2")    
ProcRegua(LastRec())
dbgotop()
do while ! eof ()
   incproc("Processando Vendas Realizadas..."+strzero(recno(),5) )
              
   dbselectarea("TMP3")
   if dbseek(TMP2->VENDE + TMP2->GRUPO + TMP2->CODPROD)
      reclock("TMP3", .f. )
   else
      reclock("TMP3", .t. )
   endif            
   TMP3->VENDE  := TMP2->VENDE
   TMP3->GRUPO  := TMP2->GRUPO
   TMP3->CODPRO := TMP2->CODPROD
   TMP3->REACXS := TMP3->REACXS + TMP2->QUANT 
   TMP3->REALTS := TMP3->REALTS + TMP2->LITROS
   TMP3->READIN := TMP3->READIN + TMP2->VALFAT  
   msunlock()
   
   dbselectarea("TMP2")    
   dbskip()   
enddo


RETURN(.t.)
		




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao relatorio                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
STATIC Function RptDetail


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa regua de impressao                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)
li    := 80
m_pag := 1
titulo:=titulo + space(01) + right(mv_par03,2)+"/"+left(mv_par03,4)                  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1 :="PRODUTO   DESCRICAO DO PRODUTO                           ESTIM CXS       REAL CXS     % ATING       ESTIM LTS       REAL LTS     % ATING       ESTIM DIN       REAL DIN     % ATING" 
cabec2 :=""
*****     XXXXXXX   X---------------------------------------X     XXX,XXX.XX     XXX,XXX.XX      XXX.XX      XXX,XXX.XX     XXX,XXX.XX      XXX.XX      XXX,XXX.XX     XXX,XXX.XX      XXX.XX
*****               1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6
*****     01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao dos dados gerados                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_vez    := 1
_xVende := "###"
_xGrupo := "####"
_nTGEcxs := 0
_nTGRcxs := 0
_nTGElts := 0
_nTGRlts := 0
_nTGEdin := 0
_nTGRdin := 0
//
_nTg1    := 0
_nTg2    := 0
_nTg3    := 0
_nTg4    := 0
_nTg5    := 0
_nTg6    := 0


dbselectarea("TMP3")
dbgotop()
do while ! eof ()
   incregua()  
   
   if li > 58
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
   endif

   if VENDE <> _xVende
      if _vez==2
         li:=li+1
      endif   
      @ li, 000 psay "VENDEDOR: "+VENDE+" - "+AllTrim(Posicione("SA3",1,xFilial("SA3")+VENDE,"A3_NOME"))
      li:=li+1
      _xVende := VENDE
      _vez    := 2
   endif

   if GRUPO <> _xGrupo
      li:=li+1
      @ li, 005 psay "GRUPO: "+GRUPO+" - "+AllTrim(Posicione("SBM",1,xFilial("SBM")+GRUPO,"BM_DESC"))
      li:=li+2
      _xGrupo := GRUPO
   endif
    
   _cDescri := left(posicione("SB1",1,xFilial("SB1")+codpro, "B1_DESC"),40)
   @ li, 000 psay alltrim(codpro)
   @ li, 010 psay _cDescri               picture "@!"
   @ li, 056 psay estcxs                 picture "@E 999,999.99"
   @ li, 071 psay reacxs                 picture "@E 999,999.99"
   @ li, 086 psay ((reacxs*100)/estcxs)  picture "@E 9999.99"
   @ li, 099 psay estlts                 picture "@E 999,999.99"
   @ li, 114 psay realts                 picture "@E 999,999.99"
   @ li, 129 psay ((realts*100)/estlts)  picture "@E 9999.99"
   @ li, 142 psay estdin                 picture "@E 999,999.99"   
   @ li, 157 psay readin                 picture "@E 999,999.99"  
   @ li, 172 psay ((readin*100)/estdin)  picture "@E 9999.99"
   
   // acumula os totais por grupo
   _nTGEcxs := _nTGEcxs + estcxs
   _nTGRcxs := _nTGRcxs + reacxs
   _nTGElts := _nTGElts + estlts
   _nTGRlts := _nTGRlts + realts
   _nTGEdin := _nTGEdin + estdin
   _nTGRdin := _nTGRdin + readin

   li:=li+1
   
   dbselectarea("TMP3")
   dbskip()

   if GRUPO <> _xGrupo
      li:=li+1
      if li > 58
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
      endif
      @ li, 005 psay "Total do grupo"
      @ li, 056 psay _nTGEcxs            picture "@E 999,999.99"
      @ li, 071 psay _nTGRcxs            picture "@E 999,999.99"
      @ li, 099 psay _nTGElts            picture "@E 999,999.99"
      @ li, 114 psay _nTGRlts            picture "@E 999,999.99"
      @ li, 142 psay _nTGEdin            picture "@E 999,999.99"
      @ li, 157 psay _nTGRdin            picture "@E 999,999.99"
      li:=li+1
      if li > 58
         cabec(titulo,cabec1,cabec2,nomeprog,tamanho,If(aReturn[4]==1,15,18))
      endif      

      do case
         case _XGRUPO == "0001"
              _nTg1 := _nTg1 + _nTGElts
         case _XGRUPO == "0002"
              _nTg2 := _nTg2 + _nTGElts            
         case _XGRUPO == "0003"  
              _nTg3 := _nTg3 + _nTGElts         
         case _XGRUPO == "0004"
              _nTg4 := _nTg4 + _nTGElts
         case _XGRUPO == "0005"
              _nTg5 := _nTg5 + _nTGElts         
         case _XGRUPO == "0006"
              _nTg6 := _nTg6 + _nTGElts
      endcase                 

      //
      _nTGEcxs := 0
      _nTGRcxs := 0
      _nTGElts := 0
      _nTGRlts := 0
      _nTGEdin := 0
      _nTGRdin := 0
   endif
   
enddo

li:=li+2
@ li, 002 psay "** RESUMO **"
li:=li+1
@ li, 001 psay "0001-IMPULSE"
@ li, 030 psay _nTg1  picture "@E 999,999.99"
li:=li+1
@ li, 001 psay "0002-TAKE HOME"
@ li, 030 psay _nTg2  picture "@E 999,999.99"
li:=li+1
@ li, 001 psay "0003-SCOOPING"
@ li, 030 psay _nTg3  picture "@E 999,999.99"
li:=li+1
@ li, 001 psay "0004-SECA"
@ li, 030 psay _nTg4  picture "@E 999,999.99"
li:=li+1
@ li, 001 psay "0005-KIBON EXPRESS"
@ li, 030 psay _nTg5  picture "@E 999,999.99"
li:=li+1
@ li, 001 psay "0006-CART DOR"
@ li, 030 psay _nTg6  picture "@E 999,999.99"
li:=li+1

SetPrc(0,0)

Set Device To Screen

If aReturn[5]==1
   Set Printer TO
   dbcommitAll()
   ourspool(wnrel)
Endif

MS_FLUSH() // Libera fila de relatorios em spool (Tipo Rede Netware)


RETURN



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Vendedor  de        ?","Vendedor  de        ?","Vendedor  de        ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"02","Vendedor ate        ?","Vendedor ate        ?","Vendedor ate        ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"03","Ano/Mes base        ?","Ano/Mes base        ?","Ano/Mes base        ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Considera grupo de  ?","Considera grupo de  ?","Considera grupo de  ?","mv_ch4","C",04,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"05","Considera grupo ate ?","Considera grupo ate ?","Considera grupo ate ?","mv_ch5","C",04,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"06","Considera TES de    ?","Considera TES de    ?","Considera TES de    ?","mv_ch6","C",03,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SF4",""})
AADD(aRegs,{cPerg,"07","Considera TES ate   ?","Considera TES ate   ?","Considera TES ate   ?","mv_ch7","C",03,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SF4",""})
                    
DbSelectArea("SX1")                                             
DbSetOrder(1)
For i:=1 to Len(aRegs)
   If !DbSeek(cPerg+aRegs[i,2])
      RecLock("SX1",.T.)
      For j:=1 to FCount()
         If j<=Len(aRegs[i])
            FieldPut(j,aRegs[i,j])
         EndIf
      Next
      MsUnlock()
   EndIf
Next

Return