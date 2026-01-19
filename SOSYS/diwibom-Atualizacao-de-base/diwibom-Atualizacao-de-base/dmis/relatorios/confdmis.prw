#INCLUDE "RWMAKE.CH" 
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³ CONFDMIS ³ Autor ³ Evandro Mugnol        ³ Data ³ 02/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Faturamento para conferência DMIS             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 03/2006  ³ Eleandro      ³Reformulacao informacoes                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function DW_CONFDMIS()

//ÚÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro    ³
//³ mv_par01      Data Inicio              ³
//³ mv_par02      Data Fim                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cPerg := Padr("CONFDM",Len(SX1->X1_GRUPO))
_ValidPerg()
Pergunte(cPerg,.F.)

aLinha  := aOrd  :={}
cbcont  := 0
cbtxt   := space(10)
cabec1  := "GRUPO  PRODUTO   NOME DO PRODUTO                          VENDA LITROS  DEVOLUCOES  BONIFICACOES   QTD_SALDO    Qtd_Entradas"
cabec2  := cabec3  := ""
li      := 80
m_pag   := 1
cString := "SD2"
cDesc1  := OemToAnsi("Este programa tem como objetivo, demostrar o faturamento por")
cDesc2  := OemToAnsi("Grupo de Produto para conferencia com DMIS")
cDesc3  := ""
tamanho := "M"
aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
cPerg   := Padr("CONFDM",Len(SX1->X1_GRUPO))
nomeprog:= wnrel   :="CONFDMI"
nLastKey:= 0
titulo  := "Faturamento por Grupo de Produto DMIS"
cCancel := "***** CANCELADO PELO OPERADOR *****"
_aArqTrb := {}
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

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

//Processa( { ||_ApendDB() } )	

titulo  := "Faturamento por Grupo de Produto DMIS - De: " + dtoc(mv_par01) + ' a ' + dtoc(mv_par02)

//DbSelectArea("VEN")

RptStatus({|| RptDetail() })

u_ArqTrb ("FechaTodos",,,,_aArqTrb)

Return

//FUNCAO DE IMPRESSAO
Static Function RptDetail()

Local _sQuery   := ""
Local _aAliasT   := {}
Local _aAreaTmp  := {}
Local _aAreaTmp2 := {}
Local cAliasTrb := GetNextAlias()
Local cAliasV   := GetNextAlias()
Local cAliasD   := GetNextAlias()


//CRIA ARQUIVO TEMPORARIO
u_ArqTrb ("Cria", cAliasTrb, {{"TRB_CODGRU" ,"C", 04,0},;   // Codigo do grupo
										{"TRB_CODPRO" ,"C", 15,0},;   // Codigo do produto
										{"TRB_DESPRO" ,"C", 45,0},;   // Descricao do produto  
										{"TRB_QTD" ,"N", 12,2},;   // Quantidade
										{"TRB_LITROS" ,"N", 12,2},;   // Quantidade em litros   
										{"TRB_DEVOLU" ,"N", 12,2},;   // Devolucoes                
										{"TRB_BONIFI" ,"N", 12,2},;   // Bonificacoes            
										{"TRB_INDENI" ,"N", 12,2},;  // Indenizacoes
										{"TRB_ENT" ,"N", 12,2}},;  // Indenizacoes
										{"TRB_CODGRU+TRB_CODPRO"}, ; //INDICE
	                           _aArqTrb)
	                           
// vendas
_aAreaTmp := GetArea()
cQuery := "SELECT D2.D2_LOCAL AS ALX, "
cQuery += "       D2.D2_GRUPO AS GRUPO, "
cQuery += "       D2.D2_COD AS CODPROD, "
cQuery += "       B1.B1_DESC NOMPROD, "
cQuery += "       SUM(D2.D2_QUANT) AS QTD, "
//cQuery += "       SUM(D2.D2_QTSEGUM) AS LITROS, "
cQuery += "       SUM(CASE WHEN D2.D2_TES IN ('504','508','529') THEN 0 ELSE D2.D2_QTSEGUM END) AS LITROS, "
cQuery += "       SUM(D2.D2_DESIND) AS INDENI, "
cQuery += "       SUM(CASE WHEN D2.D2_TES IN ('504','508','529') THEN D2.D2_QTSEGUM ELSE 0 END) AS BONIFI "
cQuery += "  FROM "+RetSqlName("SD2")+" D2 (nolock), "
cQuery += "       "+RetSqlName("SB1")+" B1 (nolock), "
cQuery += "       "+RetSqlName("SB2")+" B2 (nolock), "
cQuery += "       "+RetSqlName("SA1")+" A1 (nolock), "
cQuery += "       "+RetSqlName("SF2")+" F2 (nolock), "
cQuery += "       "+RetSqlName("SF4")+" F4 (nolock), "
cQuery += "       "+RetSqlName("SFT")+" FT (nolock) "
cQuery += " WHERE D2.D_E_L_E_T_ = '' "
cQuery += "   AND B1.D_E_L_E_T_ = '' "
cQuery += "   AND B2.D_E_L_E_T_ = '' "
cQuery += "   AND A1.D_E_L_E_T_ = '' "
cQuery += "   AND F2.D_E_L_E_T_ = '' "
cQuery += "   AND F4.D_E_L_E_T_ = '' " 
cQuery += "   AND FT.D_E_L_E_T_ = '' "
cQuery += "   AND D2.D2_FILIAL = '"+XFILIAL("SD2")+"' "
cQuery += "   AND B1.B1_FILIAL = '"+XFILIAL("SB1")+"' "
cQuery += "   AND B2.B2_FILIAL = '"+XFILIAL("SB2")+"' "
cQuery += "   AND A1.A1_FILIAL = '"+XFILIAL("SA1")+"' "
cQuery += "   AND F2.F2_FILIAL = '"+XFILIAL("SF2")+"' "
cQuery += "   AND F4.F4_FILIAL = '"+XFILIAL("SF4")+"' "
cQuery += "   AND FT.FT_FILIAL = '"+XFILIAL("SFT")+"' "
cQuery += "   AND D2.D2_COD     = B1.B1_COD "
cQuery += "   AND B2.B2_COD     = B1.B1_COD "
cQuery += "   AND B2.B2_LOCAL   = D2.D2_LOCAL "
cQuery += "   AND D2.D2_CLIENTE = A1.A1_COD "
cQuery += "   AND D2.D2_LOJA    = A1.A1_LOJA "
cQuery += "   AND D2.D2_TES     = F4.F4_CODIGO "
cQuery += "   AND D2.D2_CLIENTE = F2.F2_CLIENTE "
cQuery += "   AND D2.D2_LOJA    = F2.F2_LOJA "
cQuery += "   AND D2.D2_DOC     = F2.F2_DOC "
cQuery += "   AND D2.D2_SERIE   = F2.F2_SERIE "
cQuery += "   AND D2.D2_TIPO    = 'N' " // tipo de venda normal
cQuery += "   AND D2.D2_LOCAL   = '01' "
cQuery += "   AND D2.D2_TES     = F4.F4_CODIGO "
cQuery += "   AND F4.F4_CALCLIT = 'S' "
cQuery += "   AND D2.D2_GRUPO IN ('0001','0002','0003','0005','0006','0007') " //RETIRADO GRUPO 004
cQuery += "   AND D2.D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
cQuery += "   AND D2.D2_SERIE   = FT.FT_SERIE "
cQuery += "   AND D2.D2_DOC     = FT.FT_NFISCAL "
cQuery += "   AND D2.D2_ITEM    = FT.FT_ITEM "
cQuery += "   AND FT_ESTOQUE = 'S' "
cQuery += "   AND FT_OBSERV <> 'NF CANCELADA' "
cQuery += " GROUP BY D2.D2_GRUPO, "
cQuery += "          B1.B1_DESC, "
cQuery += "          D2.D2_COD, "
cQuery += "          D2.D2_LOCAL "
cQuery += " ORDER BY D2.D2_GRUPO, "
cQuery += "          D2.D2_COD "
DbUseArea(.t.,'TOPCONN',TCGenQry(,,cQuery),"VEN",.f.,.f.)
DbSelectArea("VEN")
DbGoTop()
Do While !EOF()
   
   _aAreaT := GetArea()
   DbSelectArea(cAliasTrb)
   If DbSeek(ven->grupo+ven->codprod)
      RecLock(cAliasTrb, .F. )
	   //(cAliasTrb)->TRB_QTD    += ven -> QTD
	   (cAliasTrb)->TRB_LITROS += ven -> litros
	   (cAliasTrb)->TRB_BONIFI += ven -> bonifi 
	   (cAliasTrb)->TRB_INDENI += ven -> indeni
   Else
      RecLock(cAliasTrb, .T. )
      (cAliasTrb)->TRB_CODGRU := ven -> grupo
	   (cAliasTrb)->TRB_CODPRO := ven -> codprod
	   (cAliasTrb)->TRB_DESPRO := ven -> nomprod
	   //(cAliasTrb)->TRB_QTD    := ven -> QTD
	   (cAliasTrb)->TRB_LITROS := ven -> litros
	   (cAliasTrb)->TRB_BONIFI := ven -> bonifi 
	   (cAliasTrb)->TRB_INDENI := ven -> indeni
   Endif            
   
   dDataFec := DaySub(mv_par01,1)   
   dbSelectArea("SB1")
   dbSeek(xFilial("SB1")+ven->codprod)
   dbSelectArea("SB9")
   If dbSeek(xFilial("SB9")+SB1->B1_COD+SB1->B1_LOCPAD+DTOS(dDataFec) )
     (cAliasTrb)->TRB_QTD := SB9->B9_QISEGUM  
   Endif
   
   MsUnlock(cAliasTrb)
   
   RestArea(_aAreaT)
   
   DbSelectArea("VEN")
   DbSkip()
EndDo
RestArea(_aAreaTmp)

_aAreaTmp2 := GetArea()
// devolucoes
cQuery := ""
cQuery := " SELECT D1.D1_GRUPO AS GRUPO, "
cQuery += "        D1.D1_COD AS CODPROD, "
cQuery += "        D1.D1_DESCRI AS NOMPROD, "
cQuery += "        SUM(D1.D1_QTSEGUM) AS DEVOLU "
cQuery += " FROM "+RetSqlName("SD1")+" D1, "
cQuery += "      "+RetSqlName("SB1")+" B1, "
cQuery += "      "+RetSqlName("SA1")+" A1,  "
cQuery += "      "+RetSqlName("SFT")+" FT  "
cQuery += " WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "  
cQuery += "   AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
cQuery += "   AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
cQuery += "   AND FT.FT_FILIAL  = '"+XFILIAL("SFT")+"' "  
cQuery += "   AND D1.D_E_L_E_T_ = '' "
cQuery += "   AND A1.D_E_L_E_T_ = '' "
cQuery += "   AND B1.D_E_L_E_T_ = '' "
cQuery += "   AND FT.D_E_L_E_T_ = '' "
cQuery += "   AND D1.D1_FORNECE = A1.A1_COD "
cQuery += "   AND D1.D1_LOJA    = A1.A1_LOJA "
cQuery += "   AND D1.D1_TIPO    = 'D' "
cQuery += "   AND D1.D1_CF      IN ('1411','1949') "
cQuery += "   AND D1.D1_COD     = B1.B1_COD "
cQuery += "   AND D1.D1_LOCAL   = '01' "
cQuery += "   AND D1.D1_SERIE   = FT.FT_SERIE "
cQuery += "   AND D1.D1_DOC   = FT.FT_NFISCAL "
cQuery += "   AND D1.D1_ITEM  = FT.FT_ITEM "
cQuery += "   AND FT_ESTOQUE = 'S' "
cQuery += "   AND FT_OBSERV <> 'NF CANCELADA' "
cQuery += "   AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par01)+"' AND '"+dtos(mv_par02)+"' "
cQuery += " GROUP BY D1.D1_GRUPO, "
cQuery += "          D1.D1_COD, " 
cQuery += "          D1.D1_DESCRI "
cQuery += " ORDER BY D1.D1_GRUPO, 
cQuery += "          D1.D1_COD "
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"DEV",.F.,.F.)
dbselectarea("DEV")
dbgotop()
do while !EOF()

   _aAreaT := GetArea()
   dbselectarea(cAliasTrb)
   If DbSeek(dev->grupo+dev->codprod)
      reclock(cAliasTrb, .F.)
	   (cAliasTrb)->TRB_DEVOLU += dev -> devolu
   Else
      reclock(cAliasTrb, .T.)
      (cAliasTrb)->TRB_CODGRU := dev -> grupo
	   (cAliasTrb)->TRB_CODPRO := dev -> codprod
	   (cAliasTrb)->TRB_DESPRO := dev -> nomprod
	   (cAliasTrb)->TRB_DEVOLU := dev -> devolu
   EndIf            
   msunlock(cAliasTrb)
   RestArea(_aAreaT)
   
   dbselectarea("DEV")
   dbskip()
enddo
RestArea(_aAreaTmp2)

_aAreaTmp3 := GetArea()
// entrada
cQuery := ""
cQuery := " SELECT D1.D1_GRUPO AS GRUPO, "
cQuery += "        D1.D1_COD AS CODPROD, "
cQuery += "        D1.D1_DESCRI AS NOMPROD, "
cQuery += "        SUM(D1.D1_QTSEGUM) AS QTD  "  //SUM(D1.D1_QUANT) AS QTD "
cQuery += " FROM "+RetSqlName("SD1")+" D1, "
cQuery += "      "+RetSqlName("SB1")+" B1, "
cQuery += "      "+RetSqlName("SA1")+" A1,  "
cQuery += "      "+RetSqlName("SFT")+" FT  "
cQuery += " WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "  
cQuery += "   AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "  
cQuery += "   AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "  
cQuery += "   AND FT.FT_FILIAL  = '"+XFILIAL("SFT")+"' "
cQuery += "   AND D1.D_E_L_E_T_ = '' "
cQuery += "   AND A1.D_E_L_E_T_ = '' "
cQuery += "   AND B1.D_E_L_E_T_ = '' "
cQuery += "   AND FT.D_E_L_E_T_ = '' "
cQuery += "   AND D1.D1_FORNECE = A1.A1_COD "
cQuery += "   AND D1.D1_LOJA    = A1.A1_LOJA "
cQuery += "   AND D1.D1_TIPO    = 'N' "
cQuery += "   AND D1.D1_CF      = '2403' "
cQuery += "   AND D1.D1_COD     = B1.B1_COD "
cQuery += "   AND D1.D1_LOCAL   = '01' "
cQuery += "   AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par01)+"' AND '"+dtos(mv_par02)+"' "
cQuery += "   AND D1.D1_SERIE = FT.FT_SERIE "
cQuery += "   AND D1.D1_DOC   = FT.FT_NFISCAL "
cQuery += "   AND D1.D1_ITEM  = FT.FT_ITEM "
cQuery += "   AND FT_ESTOQUE = 'S' "
cQuery += "   AND FT_OBSERV <> 'NF CANCELADA' "
cQuery += " GROUP BY D1.D1_GRUPO, "
cQuery += "          D1.D1_COD, " 
cQuery += "          D1.D1_DESCRI "
cQuery += " ORDER BY D1.D1_GRUPO, 
cQuery += "          D1.D1_COD "
DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery),"ENT",.F.,.F.)
dbselectarea("ENT")
dbgotop()
do while !EOF()

   _aAreaT := GetArea()
   dbselectarea(cAliasTrb)
   If DbSeek(dev->grupo+dev->codprod)
      reclock(cAliasTrb, .F.)
	   (cAliasTrb)->TRB_Ent += ENT -> QTD
   Else
      reclock(cAliasTrb, .T.)
      (cAliasTrb)->TRB_CODGRU := ENT -> grupo
	   (cAliasTrb)->TRB_CODPRO := ENT -> codprod
	   (cAliasTrb)->TRB_DESPRO := ENT -> nomprod
	   (cAliasTrb)->TRB_Ent := ENT -> QTD
   EndIf            
   msunlock(cAliasTrb)
   RestArea(_aAreaT)
   
   dbselectarea("ENT")
   dbskip()
enddo
RestArea(_aAreaTmp2)


DbSelectArea(cAliasTrb)
DbGoTop()
SetRegua(LastRec())

DbSelectArea(cAliasTrb)
DbGoTop()
_cGrupo := Space(04)

_ntotlitT := _ntotdevT := _ntotbonT := _ntotindT := 0
_ntotlitG := _ntotdevG := _ntotbonG := _ntotindG := 0

_nQtdG := 0
_nEntG := 0
_nqtdT := 0
_nEntT := 0

do while !eof()

	If .T. //MV_PAR03 == 1 Desativao parametro.

	   incproc()
	
	   if li >= 60
	      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
	      @ prow() + 1 , 000 psay 'Data de: ' + dtoc(mv_par01) + ' ate '  + dtoc(mv_par02)
	      li := li + 1
	   endif
	
	   if (cAliasTrb)->trb_codgru <> _cGrupo
	      li := li + 1
	      @ Li,000 Psay "Grupo  : "+(cAliasTrb)->trb_codgru +" - "+;
	                    AllTrim(fBuscaCpo("SBM",1,xFilial("SBM")+(cAliasTrb)->trb_codgru,"BM_DESC"))
	      li := li + 1
	      _cGrupo := (cAliasTrb)->trb_codgru
	   endif
	
	      
	   @ li, 000 psay (cAliasTrb)->trb_codgru 
	   @ li, 008 psay left((cAliasTrb)->trb_codpro,8)
	   @ li, 017 psay (cAliasTrb)->trb_despro
	   @ li, 060 psay (cAliasTrb)->trb_litros    picture "@E 999,999.99"
	   @ li, 072 psay (cAliasTrb)->trb_devolu    picture "@E 999,999.99"
	   @ li, 088 psay (cAliasTrb)->trb_bonifi    picture "@E 999,999.99"
	 //  @ li, 111 psay (cAliasTrb)->trb_indeni    picture "@E 999,999.99"
	   @ li, 100 psay (cAliasTrb)->trb_QTD       picture "@E 999,999.99"
	   @ li, 112 psay (cAliasTrb)->trb_Ent       picture "@E 999,999.99"
	
	   _ntotlitG += (cAliasTrb)->trb_litros
	   _ntotdevG += (cAliasTrb)->trb_devolu
	   _ntotbonG += (cAliasTrb)->trb_bonifi
	   _ntotindG += (cAliasTrb)->trb_indeni
	   
	   _nqtdG += (cAliasTrb)->trb_qtd
	   _nEntG += (cAliasTrb)->trb_ent
	   
	   li := li + 1 
	 
	   dbskip()
	
	   incregua()                    // Termometro de Impressao
	   
	   if (cAliasTrb)->trb_codgru <> _cGrupo
	      li := li + 1
	      @ li, 000 psay "Total do grupo -->"
	      @ li, 055 psay _ntotlitG     picture "@E 999,999,999.99"
	      @ li, 070 psay _ntotdevG     picture "@E 999,999,999.99"
	      @ li, 085 psay _ntotbonG     picture "@E 999,999,999.99"
	      //@ li, 110 psay _ntotindG     picture "@E 999,999,999.99"
	      @ li, 097 psay _nqtdG     picture "@E 999,999,999.99"
	      @ li, 109 psay _nEntG     picture "@E 999,999,999.99"
	      li := li + 1
	      //
	      _ntotlitT += _ntotlitG
	      _ntotdevT += _ntotdevG
	      _ntotbonT += _ntotbonG
	      _ntotindT += _ntotindG
	      //
	      _nqtdT += _nqtdG
	      _nEntT += _nEntG	      
	      
	      _ntotlitG := _ntotdevG := _ntotbonG := _ntotindG := 0  
	      _nEntG := 0
	      _nqtdG := 0     
	   endif
  	Else
	 //	alert('2')
	EndIf
   
enddo

if li >= 60
   cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
   @ prow() + 1 , 000 psay 'Data de: ' + dtoc(mv_par01) + ' ate '  + dtoc(mv_par02)
   li := li + 1
endif
li := li + 2
@ li, 000 psay "Total geral -------------------------------->"
@ li, 055 psay _ntotlitT                 picture "@E 999,999,999.99"
@ li, 070 psay _ntotdevT                 picture "@E 999,999,999.99"
@ li, 085 psay _ntotbonT                 picture "@E 999,999,999.99"
//@ li, 110 psay _ntotindT                 picture "@E 999,999,999.99"
@ li, 097 psay _nqtdT                    picture "@E 999,999,999.99"
@ li, 109 psay _nEntT                    picture "@E 999,999,999.99"
li++
@ li, 000 psay "Litragem - Devolucao  ---------------------->"
@ li, 059 psay ( _ntotlitT - _ntotdevT ) picture "@E 999,999,999.99"
li++
@ li, 000 psay "( Litragem + Bonificacao ) - Devolucao  ---->"
@ li, 059 psay (( _ntotlitT + _ntotbonT ) - _ntotdevT ) picture "@E 999,999,999.99"


// Deleta e fecha os arquivos temporarios
DbSelectArea("VEN")
DbCloseArea()
DbSelectArea("DEV")
DbCloseArea()

If ( aReturn[5]==1 )
   Set Print to
   dbCommitall()
   ourspool(wnrel)
EndIf

MS_Flush()

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static Function _ValidPerg()
	
	local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3  GRPSXG
	AADD(_aRegs,{cPerg, "01", "Data inicio                  ?", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",					 "",	 "",	 "",					"",				  "",					 "",	 "",	 "",		 "",	    "",		 "",	 "", ""})
	AADD(_aRegs,{cPerg, "02", "Data final                   ?", "",    "",    "mv_ch2", "D", 08, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",					 "",	 "",	 "",					"",				  "",					 "",	 "",	 "",		 "",		 "",		 "",	 "", ""})
//	AADD(_aRegs,{cPerg, "03", "Tipo                         ?", "",    "",    "mv_ch3", "N", 01, 0,  0,     "C", "",   "mv_par03", "Normal",     "",           "",           "",   "",   "",    "",           "",           "",   "",   "",              "",              "",					 "",	 "",	 "",					"",				  "",					 "",	 "",	 "",		 "",		 "",		 "",	 "", ""})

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