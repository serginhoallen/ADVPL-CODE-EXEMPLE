#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ DV_FT002 ³ Autor ³ Eleandro Casagrande   ³ Data ³ Abr/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de avaliacao do vendedor                         ³±±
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

user function dv_ft002()

cString  := "SZF"
cDesc1   := OemToAnsi("Este programa tem como objetivo, emitir o relatorio de avaliacao do vendedor")
cDesc2   := "" 
cDesc3   := ""
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "DV_FT002"
tamanho  := "G"
li       := 0
nLastKey := 0

cPerg    := Padr("DVFT02",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro                         ³
//³ mv_par01              Vendedor de                           ³
//³ mv_par02              Vendedor ate                          ³
//³ mv_par03              Data de avalicao de                   ³
//³ mv_par04              Data de avaliacao ate                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

titulo  := "Relatorio de avaliacao vendedor"
cCancel := "***** CANCELADO PELO OPERADOR *****"

wnrel   := nomeprog
aOrd    := {"Cliente"}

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




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DV_FT002  ºAutor  ³Microsiga           º Data ³  06/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GeraArq()

cQuery := " SELECT ZF.ZF_CODVEN, "
cQuery += "        ZF.ZF_DATA, "
cQuery += "        ZF.ZF_CLIENTE, "
cQuery += "        ZF.ZF_LOJA, "
cQuery += "        ZF.ZF_NOMCLI, "
cQuery += "        ZF.ZF_TABELA, "
cQuery += "        ZF.ZF_FIFO, "
cQuery += "        ZF.ZF_MIX, "
cQuery += "        ZF.ZF_ATEND, "
cQuery += "        ZF.ZF_POSICAO, "
cQuery += "        ZF.ZF_HASTE, " 
cQuery += "        ZF.ZF_MOBILE, "
cQuery += "        ZF.ZF_LIMPINT, "
cQuery += "        ZF.ZF_LIMPEXT, "
cQuery += "        ZF.ZF_IMPULSO, "
cQuery += "        ZF.ZF_TAKEH, " 
cQuery += "        ZF.ZF_SCOOPIN, "
cQuery += "        ZF.ZF_PRDESTR, "
cQuery += "        ZF.ZF_VISITA, "
cQuery += "        ZF.ZF_MANPREV, "
cQuery += "        ZF.ZF_MANCOR, " 
cQuery += "        ZF.ZF_INDENIZ, "
cQuery += "        ZF.ZF_CONSEST, "
cQuery += "        ZF.ZF_KIBON, "
cQuery += "        ZF.ZF_OUTROS, "
cQuery += "        ZF.ZF_YOPA, " 
cQuery += "        ZF.ZF_VENCIDO, "
cQuery += "        ZF.ZF_OBSERV " 
cQuery += "   FROM "+RetSqlName("SZF")+" ZF "
cQuery += "  WHERE ZF.D_E_L_E_T_ = '' "
cQuery += "    AND ZF.ZF_FILIAL  = '"+xFilial("SZF")+"' "
cQuery += "    AND ZF.ZF_CODVEN  BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
cQuery += "    AND ZF.ZF_DATA    BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"' "
cQuery += " ORDER BY ZF.ZF_CODVEN, "
cQuery += "          ZF.ZF_DATA "
cQuery := ChangeQuery(cQuery)
TCQUERY cQuery NEW ALIAS "TEM"
TcSetField("TEM","ZF_DATA","D")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DV_FT002  ºAutor  ³Microsiga           º Data ³  06/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IMPRIME()

li     := 132
m_pag  := 1
cabec1 := "RAZAO SOCIAL / CIDADE                     TABELA  FIFO  MIX  ATEND  POSICAO  HASTE  MOBILE  LIMP INT  LIMP EXT  IMPULSO  TAKEH  SCOOPI  PRDESTR  VISITA  MANPREV  MANCOR  INDENIZ  CONSEST  KIBON  OUTROS  YOPA  VENCIDO"
cabec2 := ""
//			            1	       2			  3		   4		    5			  6		   7		    8			  9			0			 1			  2			3			 4			  5		   6         7         8         9         0         1         2
//		     01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

_nTotcli:=0
DbSelectArea("TEM")
DbGoTop()

_xCodVend := "###"
_dData    := CriaVar("ZF_DATA")
_xVez := 1

_nT01S:=_nT02S:=_nT03S:=_nT04BO:=_nT04RU:=_nT04BR:=_nT12S:=_nT12N:=_nT12B:=_nT13S:=_nT13N:=_nT13B:=0
_nT01N:=_nT02N:=_nT03N:=_nT05FR:=_nT05FU:=_nT05BR:=_nT10S:=_nT10N:=_nT10B:=_nT11S:=_nT11N:=_nT11B:=0
_nT01B:=_nT02B:=_nT03B:=_nT06S:=_nT06N:=_nT06B:=_nT07S:=_nT07N:=_nT07B:=_nT08S:=_nT08N:=_nT08B:=_nT09S:=_nT09N:=_nT09B:=0
_nT14S:=_nT14Q:=_nT14M:=_nT14B:=0
_nT15S:=_nT15N:=_nT15B:=0
_nT16B:=_nT16R:=_nT16BR:=0
_nT17S:=_nT17N:=_nT17B:=0
_nT18B:=_nT18R:=_nT18BR:=0
_nT19S:=_nT19N:=_nT19B:=0
_nT20S:=_nT20N:=_nT20B:=0
_nT21S:=_nT21N:=_nT21B:=0
_nT22S:=_nT22N:=_nT22B:=0

//variaveis para a analise de desempenho dos vendedores
_nTotVisit := 0
_nContCli  := 0
_nTotTabl  := 0
_nTotFifo  := 0
_nTotMix   := 0
_nTotAtend := 0
_nTotPosic := 0
_nTotHaste := 0
_nTotMobil := 0
_nTotLimpI := 0
_nTotLimpE := 0
_nTotVisit := 0
_nTotManPr := 0
_nTotManc  := 0
_nTotInden := 0
_nTotConse := 0
_nValMed   := 0.00

SetRegua(LastRec())

Do While !eof()

   Incregua()

	If ( Li>58 )
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	EndIf
                  
   if ZF_CODVEN <> _xCodVend
   
      if _xVez==2    
   		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
   	endif 	
         
      busca := ZF_CODVEN
      _cDes := ""
      dbselectarea("SA3")
      dbsetorder(1)
      if dbseek(xFilial("SA3")+busca)
         _cDes := SA3->A3_NOME
      endif                   
      DbSelectArea("TEM")
      @ li, 000 PSAY "Vendedor -> "+busca + " - "+ _cDes      
      li:=li+1
     _xCodVend := ZF_CODVEN
     _xVez:=2
      
   Endif
   
   //QUEBRA POR DATAS
   If TEM->ZF_DATA <> _dData
      li++
      @li,000 PSAY "Dia :"+DTOC(TEM->ZF_DATA)
      li++
      @li,000 PSAY __PrtThinLine()
      li++
      
      _dData := TEM->ZF_DATA
      
   EndIf
     
   chave     := ZF_CLIENTE+ZF_LOJA
   _cCidcli  := ""
   _cPotenci := ""
   dbselectarea("SA1")
   dbsetorder(1)
   if dbseek(xFilial("SA1")+chave) 
      _cCidcli := SA1->A1_MUN
      _cPotenci := Iif( SA1->A1_KPOTEN1 == '', SA1->A1_KPOTEN2, SA1->A1_KPOTEN1)
   endif   
   dbselectarea("TEM")

   @ li,000 psay left( trim(ZF_NOMCLI) + " / " + trim(_cCidCli), 43 )
   @ li,045 psay ZF_TABELA
   @ li,051 psay ZF_FIFO
   @ li,057 psay ZF_MIX
   @ li,063 psay ZF_ATEND
   @ li,070 psay ZF_POSICAO
   @ li,079 psay ZF_HASTE
   @ li,086 psay ZF_MOBILE
   @ li,094 psay ZF_LIMPINT
   @ li,105 psay ZF_LIMPEXT
   @ li,115 psay ZF_IMPULSO
   @ li,124 psay ZF_TAKEH
   @ li,130 psay ZF_SCOOPIN
   @ li,139 psay ZF_PRDESTR
   @ li,148 psay ZF_VISITA
   @ li,156 psay ZF_MANPREV
   @ li,165 psay ZF_MANCOR   
   @ li,174 psay ZF_INDENIZ
   @ li,183 psay ZF_CONSEST
   @ li,190 psay ZF_KIBON   
   @ li,198 psay ZF_OUTROS
   @ li,205 psay ZF_YOPA
   @ li,213 psay ZF_VENCIDO

   // tabela
   do case
      case ZF_TABELA == "S"
           _nT01S     := _nT01S + 1
           _nTotTabl  := _nTotTabl + 10 //variavel para analise do desempenho
      case ZF_TABELA == "N"
           _nT01N     := _nT01N + 1
           _nTotTabl  := _nTotTabl + 0
      case ZF_TABELA == " "
           _nT01B     := _nT01B + 1
   endcase                  
   // fifo
   do case
      case ZF_FIFO == "S"
           _nT02S     := _nT02S + 1
           _nTotFifo  := _nTotFifo + 10 //variavel para analise do desempenho
      case ZF_FIFO == "N"
           _nT02N     := _nT02N + 1
           _nTotFifo  := _nTotFifo + 0
      case ZF_FIFO == " "
           _nT02B     := _nT02B + 1
   endcase                  
   // mix
   do case
      case ZF_MIX == "S"
           _nT03S     := _nT03S + 1
           _nTotMix   := _nTotMix + 10 //variavel para analise do desempenho
      case ZF_MIX == "N"
           _nT03N     := _nT03N + 1
           _nTotMix   := _nTotMix + 0
      case ZF_MIX == " "
           _nT03B     := _nT03B + 1
   endcase                  
   // atendimento
   do case
      case ZF_ATEND == "B"
           _nT04BO    := _nT04BO + 1
           _nTotAtend := _nTotAtend + 10 //variavel para analise do desempenho
      case ZF_ATEND == "R"
           _nT04RU    := _nT04RU + 1
           _nTotAtend := _nTotAtend + 0
      case ZF_ATEND == " "
           _nT04BR    := _nT04BR + 1
   endcase                  
   // posicao
   do case
      case ZF_POSICAO == "FR"
           _nT05FR    := _nT05FR + 1
           _nTotPosic := _nTotPosic + 10 //variavel para analise do desempenho
      case ZF_POSICAO == "FU"
           _nT05FU    := _nT05FU + 1
           _nTotPosic := _nTotPosic + 0
      case ZF_POSICAO == "  "
           _nT05BR    := _nT05BR + 1
   endcase                  
   // haste      
   do case
      case ZF_HASTE == "S"
           _nT06S     := _nT06S + 1
           _nTotHaste := _nTotHaste + 10 //variavel para analise do desempenho
      case ZF_HASTE == "N"
           _nT06N     := _nT06N + 1
           _nTotHaste := _nTotHaste + 0
      case ZF_HASTE == " "
           _nT06B     := _nT06B + 1
   endcase                  
   // mobile
   do case
      case ZF_MOBILE == "S"
           _nT07S     := _nT07S + 1
           _nTotMobil := _nTotMobil + 10 //variavel para analise do desempenho
      case ZF_MOBILE == "N"
           _nT07N     := _nT07N + 1
           _nTotMobil := _nTotMobil + 0
      case ZF_MOBILE == " "
           _nT07B     := _nT07B + 1
   endcase                  
   // limpeza interna
   do case
      case ZF_LIMPINT == "S"
           _nT08S     := _nT08S + 1
           _nTotLimpI := _nTotLimpI + 10 //variavel para analise do desempenho
      case ZF_LIMPINT == "N"
           _nT08N     := _nT08N + 1
           _nTotLimpI := _nTotLimpI + 0
      case ZF_LIMPINT == " "
           _nT08B     := _nT08B + 1
   endcase                  
   // limpeza externa
   do case
      case ZF_LIMPEXT == "S"
           _nT09S     := _nT09S + 1
           _nTotLimpE := _nTotLimpE + 10 //variavel para analise do desempenho
      case ZF_LIMPEXT == "N"
           _nT09N     := _nT09N + 1
           _nTotLimpE := _nTotLimpE + 0
      case ZF_LIMPEXT == " "
           _nT09B     := _nT09B + 1
   endcase                  
   // impulso
   do case
      case ZF_IMPULSO == "S"
           _nT10S     := _nT10S + 1
      case ZF_IMPULSO == "N"
           _nT10N     := _nT10N + 1
      case ZF_IMPULSO == " "
           _nT10B     := _nT10B + 1
   endcase                  
   // take home
   do case
      case ZF_TAKEH == "S"
           _nT11S     := _nT11S + 1
      case ZF_TAKEH == "N"
           _nT11N     := _nT11N + 1
      case ZF_TAKEH == " "
           _nT11B     := _nT11B + 1
   endcase                  
   // scooping
   do case
      case ZF_SCOOPIN == "S"
           _nT12S     := _nT12S + 1
      case ZF_SCOOPIN == "N"
           _nT12N     := _nT12N + 1
      case ZF_SCOOPIN == " "
           _nT12B     := _nT12B + 1
   endcase                  
   // produto estranho
   do case
      case ZF_PRDESTR == "S"
           _nT13S     := _nT13S + 1
      case ZF_PRDESTR == "N"
           _nT13N     := _nT13N + 1
      case ZF_PRDESTR == " "
           _nT13B     := _nT13B + 1
   endcase                  
   // Visitacao
   do case
      case ZF_VISITA == "S"
           _nT14S     := _nT14S + 1
           If _cPotenci == "D"
              _nTotVisit := _nTotVisit + 0
           Else
              _nTotVisit := _nTotVisit + 10
           EndIf
      case ZF_VISITA == "Q"
           _nT14Q     := _nT14Q + 1
           If _cPotenci $ "A/B/E"
              _nTotVisit := _nTotVisit + 0
           Else
              _nTotVisit := _nTotVisit + 10
           EndIf
      case ZF_VISITA == "M"
           _nT14M     := _nT14M + 1
           If _cPotenci $ "A/B/E"
              _nTotVisit := 0
           Else
              _nTotVisit := _nTotVisit + 10
           EndIf
      case ZF_VISITA == " "
           _nT14B     := _nT14B + 1
   endcase                  
   // Manutencao preventiva
   do case
      case ZF_MANPREV == "S"
           _nT15S     := _nT15S + 1
           _nTotManPr := _nTotManPr + 10
      case ZF_MANPREV == "N"
           _nT15N     := _nT15N + 1
           _nTotManPr := _nTotManPr + 0
      case ZF_MANPREV == " "
           _nT15B     := _nT15B + 1
   endcase                  
   // Manutencao corretiva
   do case
      case ZF_MANCOR == "B"
           _nT16B     := _nT16B + 1
           _nTotManc  := _nTotManc +  10
      case ZF_MANCOR == "R"
           _nT16R     := _nT16R + 1
           _nTotManc  := _nTotManc + 0
      case ZF_MANCOR == " "
           _nT16BR    := _nT16BR + 1
   endcase                  
   // indenizacao
   do case
      case ZF_INDENIZ == "S"
           _nT17S     := _nT17S + 1
           _nTotInden := _nTotInden + 0
      case ZF_INDENIZ == "N"
           _nT17N     := _nT17N + 1
           _nTotInden := _nTotInden + 10
      case ZF_INDENIZ == " "
           _nT17B     := _nT17B + 1
   endcase                  
   // Conservadora estado
   do case
      case ZF_CONSEST == "B"
           _nT18B     := _nT18B + 1
           _nTotConse := _nTotConse + 10
      case ZF_CONSEST == "R"
           _nT18R     := _nT18R + 1
           _nTotConse := _nTotConse + 0
      case ZF_CONSEST == " "
           _nT18BR    := _nT18BR + 1
   endcase                  
   // kibon
   do case
      case ZF_KIBON == "S"
           _nT19S     := _nT19S + 1
      case ZF_KIBON == "N"
           _nT19N     := _nT19N + 1
      case ZF_KIBON == " "
           _nT19B     := _nT19B + 1
   endcase                  
   // outros
   do case
      case ZF_OUTROS == "S"
           _nT20S     := _nT20S + 1
      case ZF_OUTROS == "N"
           _nT20N     := _nT20N + 1
      case ZF_OUTROS == " "
           _nT20B     := _nT20B + 1
   endcase                  
   // Yopa
   do case
      case ZF_YOPA == "S"
           _nT21S     := _nT21S + 1
      case ZF_YOPA == "N"
           _nT21N     := _nT21N + 1
      case ZF_YOPA == " "
           _nT21B     := _nT21B + 1
   endcase                  
   // Vencido
   do case
      case ZF_VENCIDO == "S"
           _nT22S     := _nT22S + 1
      case ZF_VENCIDO == "N"
           _nT22N     := _nT22N + 1
      case ZF_VENCIDO == " "
           _nT22B     := _nT22B + 1
   endcase

   li:=li+1   
           
   _nTotCli   := _nTotCli + 1
   _nContCli  := _nContCli + 1
   _nTotVisit := _nTotVisit + 1
   dbselectarea("TEM") 
   dbskip()
   
   //IMPRESSAO DO TOTAL DE VISITAS POR DIA
   If TEM->ZF_DATA <> _dData
      li ++
      @ li,000 PSAY "TOTAL DE VISITAS DO DIA ----> "
      @ li,045 PSAY _nTotVisit PICTURE "@E 999999"
      li++
      _nTotVisit := 0
   EndIf
   
   //IMPRESSAO DAS NOTAS E MEDIA ARITMETICA
   If TEM->ZF_CODVEN <> _xCodVend
   
      li ++
      //IMPRIME O TOTAL DO VENDEDOR
      @ li,010 psay "Avaliacao do Vendedor ---> "
      @ li,045 psay Round((_nTotTabl/_nContCli),2)  Picture "@E 99.99" //ZF_TABELA
	   @ li,051 psay Round((_nTotFifo/_nContCli),2)  Picture "@E 99.99" //ZF_FIFO
	   @ li,057 psay Round((_nTotMix/_nContCli),2)   Picture "@E 99.99" //ZF_MIX
	   @ li,063 psay Round((_nTotAtend/_nContCli),2) Picture "@E 99.99" //ZF_ATEND
	   @ li,070 psay Round((_nTotPosic/_nContCli),2) Picture "@E 99.99" //ZF_POSICAO
	   @ li,079 psay Round((_nTotHaste/_nContCli),2) Picture "@E 99.99" //ZF_HASTE
	   @ li,086 psay Round((_nTotMobil/_nContCli),2) Picture "@E 99.99" //ZF_MOBILE
	   @ li,094 psay Round((_nTotLimpI/_nContCli),2) Picture "@E 99.99" //ZF_LIMPINT
	   @ li,105 psay Round((_nTotLimpE/_nContCli),2) Picture "@E 99.99" //ZF_LIMPEXT
	   //@ li,115 psay  //ZF_IMPULSO
	   //@ li,124 psay  //ZF_TAKEH
	   //@ li,130 psay  //ZF_SCOOPIN
	   //@ li,139 psay  //ZF_PRDESTR
	   @ li,148 psay Round((_nTotVisit/_nContCli),2) Picture "@E 99.99" //ZF_VISITA
	   @ li,156 psay Round((_nTotManPr/_nContCli),2) Picture "@E 99.99" //ZF_MANPREV
	   @ li,165 psay Round((_nTotManc/_nContCli),2)  Picture "@E 99.99" //ZF_MANCOR   
	   @ li,174 psay Round((_nTotInden/_nContCli),2)  Picture "@E 99.99" //ZF_INDENIZ
	   @ li,183 psay Round((_nTotConse/_nContCli),2) Picture "@E 99.99" //ZF_CONSEST
	   //@ li,190 psay _nTotKibon //ZF_KIBON
	   //@ li,198 psay _nTotOutro //ZF_OUTROS
	   //@ li,205 psay _nTotYopa //ZF_YOPA
	   //@ li,213 psay _nTotVenci //ZF_VENCIDO
	   
	   //CALCULA A MEDIA
	   _nValMed := _nValMed + Round((_nTotTabl/_nContCli),2)
	   _nValMed := _nValMed + Round((_nTotFifo/_nContCli),2)
	   _nValMed := _nValMed + Round((_nTotMix/_nContCli),2)
	   _nValMed := _nValMed + Round((_nTotAtend/_nContCli),2)
	   _nValMed := _nValMed + Round((_nTotPosic/_nContCli),2)
	   _nValMed := _nValMed + Round((_nTotHaste/_nContCli),2)
	   _nValMed := _nValMed + Round((_nTotMobil/_nContCli),2)
	   _nValMed := _nValMed + Round((_nTotLimpI/_nContCli),2)
	   _nValMed := _nValMed + Round((_nTotLimpE/_nContCli),2)
	   _nValMed := _nValMed + Round((_nTotVisit/_nContCli),2)
	   _nValMed := _nValMed + Round((_nTotManPr/_nContCli),2)
	   _nValMed := _nValMed + Round((_nTotManc/_nContCli),2)
	   _nValMed := _nValMed + Round((_nTotInden/_nContCli),2)
	   _nValMed := _nValMed + Round((_nTotConse/_nContCli),2)
	   
	   li++
	   
	   @li,010 psay "Média Calculada ---> "
	   @li,045 psay Round((_nValMed/14),2) Picture "@E 99.99"
      
      //ZERA AS VARIAVEIS DE SOMATORIO
      _nContCli  := 0
      _nTotTabl  := 0
		_nTotFifo  := 0
		_nTotMix   := 0
		_nTotAtend := 0
		_nTotPosic := 0
		_nTotHaste := 0
		_nTotMobil := 0
		_nTotLimpI := 0
		_nTotLimpE := 0
		_nTotVisit := 0
		_nTotManPr := 0
		_nTotManc  := 0
		_nTotInden := 0
		_nTotConse := 0
		_nValMed   := 0
			
   EndIf
	
Enddo

li++
li++
@ li, 000 PSAY "Total de clientes selecionados --> "+transform(_nTotCli,"99999")
li++
@ li,001 PSAY ""

cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
@ li, 001 PSAY "R E S U M O"
li++
@ li, 001 PSAY "==========="
li++
li++
@ li, 001 PSAY "Tabela de preco -> " 
@ li, 039 PSAY "(SIM) " + transform(_nT01S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT01N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT01B, "99999")
li++
@ li, 001 PSAY "Fifo ------------> " 
@ li, 039 PSAY "(SIM) " + transform(_nT02S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT02N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT02B, "99999")
li++
@ li, 001 PSAY "Mix -------------> " 
@ li, 039 PSAY "(SIM) " + transform(_nT03S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT03N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT03B, "99999")
li++
@ li, 001 PSAY "Atendimento -----> " 
@ li, 039 PSAY "(BOM) " + transform(_nT04BO, "99999" )
@ li, 059 PSAY "(RUIM) " + transform(_nT04RU, "9999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT04RU, "99999")
li++
@ li, 001 PSAY "Posicao Conserv -> " 
@ li, 039 PSAY "(FRENT) " + transform(_nT05FR, "999")
@ li, 059 PSAY "(FUNDO) " + transform(_nT05FU, "999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT05BR, "99999")
li++
@ li, 001 PSAY "Haste -----------> " 
@ li, 039 PSAY "(SIM) " + transform(_nT06S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT06N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT06B, "99999")
li++
@ li, 001 PSAY "Mobile-----------> " 
@ li, 039 PSAY "(SIM) " + transform(_nT07S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT07N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT07B, "99999")
li++
@ li, 001 PSAY "Limpeza interna -> " 
@ li, 039 PSAY "(SIM) " + transform(_nT08S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT08N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT08B, "99999")
li++
@ li, 001 PSAY "Limpeza externa -> " 
@ li, 039 PSAY "(SIM) " + transform(_nT09S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT09N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT09B, "99999")
li++
@ li, 001 PSAY "Impulso ---------> " 
@ li, 039 PSAY "(SIM) " + transform(_nT10S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT10N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT10B, "99999")
li++
@ li, 001 PSAY "Take Home -------> " 
@ li, 039 PSAY "(SIM) " + transform(_nT11S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT11N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT11B, "99999")
li++
@ li, 001 PSAY "Scooping  -------> " 
@ li, 039 PSAY "(SIM) " + transform(_nT12S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT12N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT12B, "99999")
li++
@ li, 001 PSAY "Produto estranho-> " 
@ li, 039 PSAY "(SIM) " + transform(_nT13S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT13N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT13B, "99999")
li++
@ li, 001 PSAY "Visitacao -------> " 
@ li, 039 PSAY "(SEM) " + transform(_nT14S, "99999")
@ li, 059 PSAY "(QUI) " + transform(_nT14Q, "99999")
@ li, 079 PSAY "(MEN) " + transform(_nT14M, "99999999")
@ li, 099 PSAY "(BRANCO) " + transform(_nT14B, "99999")
li++
@ li, 001 PSAY "Manut Preven ----> " 
@ li, 039 PSAY "(SIM) " + transform(_nT15S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT15N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT15B, "99999")
li++
@ li, 001 PSAY "Manut Corretiva -> " 
@ li, 039 PSAY "(BOM) " + transform(_nT16B, "99999")
@ li, 059 PSAY "(RUIM) " + transform(_nT16R, "9999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT16BR, "99999")
li++
@ li, 001 PSAY "Indenizacao -----> " 
@ li, 039 PSAY "(SIM) " + transform(_nT17S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT17N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT17B, "99999")
li++
@ li, 001 PSAY "Conserv Estado --> " 
@ li, 039 PSAY "(BOM) " + transform(_nT18B, "99999")
@ li, 059 PSAY "(RUIM) " + transform(_nT18R, "9999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT18BR, "99999")
li++
@ li, 001 PSAY "Kibon -----------> " 
@ li, 039 PSAY "(SIM) " + transform(_nT19S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT19N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT19B, "99999")
li++
@ li, 001 PSAY "Outros ----------> " 
@ li, 039 PSAY "(SIM) " + transform(_nT20S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT20N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT20B, "99999")
li++
@ li, 001 PSAY "Yopa ------------> " 
@ li, 039 PSAY "(SIM) " + transform(_nT21S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT21N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT21B, "99999")
li++
@ li, 001 PSAY "Vencido ---------> " 
@ li, 039 PSAY "(SIM) " + transform(_nT22S, "99999")
@ li, 059 PSAY "(NAO) " + transform(_nT22N, "99999")
@ li, 079 PSAY "(BRANCO) " + transform(_nT22B, "99999")


DbCloseArea("TEM")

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

AADD(aRegs,{cPerg,"01","Vendedor de        ?","Vendedor de        ?","Vendedor de        ?","mv_ch1","C",03,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"02","Vendedor ate       ?","Vendedor ate       ?","Vendedor ate       ?","mv_ch2","C",03,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"03","Avaliacao de       ?","Avaliacao de       ?","Avaliacao de       ?","mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Avaliacao ate      ?","Avaliacao ate      ?","Avaliacao ate      ?","mv_ch4","D",08,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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