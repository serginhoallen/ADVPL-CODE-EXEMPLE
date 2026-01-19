#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT094  ³ Autor ³ Silvio Cazela         ³ Data ³ 22.10.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Cliente Com Ultima Compra                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³10/06/03  ³ Eleandro      ³ Revisao para o ap7                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

user function kfat094()

cPerg    := Padr("KFT094",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.F.)

cbcont   := 0
m_pag    := 01
tamanho  :="M"
cString  := "SA1"
cbtxt    := space(10)
wnrel    := "KFAT094"
nomeprog := wnrel
titulo   := "Relatorio de Clientes Com Ultima Compra"
cDesc1   := "Emite relacao de clientes com dados da ultima compra efetuada."
cDesc2   := "Especifico Kibon."
cDesc3   := ""

aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
aOrd    := {"Data ultima compra", "Potencial + Data ultima compra"}

_cComprime := getmv("MV_NORM")
//SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.)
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

RptStatus({|| _RCli() })

DbSelectArea("TMP")
DbCloseArea()

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()

Return .T.

*********************
static Function _RCli
*********************

cQuery := "SELECT "
cQuery := cQuery + " A1.A1_COD, A1.A1_LOJA, A1.A1_NOME, A1.A1_DTCAD, A1.A1_ULTCOM,"
cQuery := cQuery + " A1.A1_DTCANC, A1.A1_NROCOM, A1.A1_MCOMPRA, A1.A1_METR, "
cQuery := cQuery + " A1.A1_POTENCI, A1.A1_VEND, A1.A1_MUN, A1.A1_FREQUEN, A1.A1_CODCAN "
cQuery := cQuery + " FROM " 

cQuery := cQuery + RetSqlName("SA1") + " A1 "
cQuery := cQuery + " WHERE A1.D_E_L_E_T_ <> '*'"

cQuery := cQuery + " AND A1.A1_FILIAL = '"+xFilial("SA1")+"'"
cQuery := cQuery + " AND A1.A1_COD BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
cQuery := cQuery + " AND A1.A1_VEND BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
cQuery := cQuery + " AND A1.A1_POTENCI BETWEEN '"+mv_par12+"' AND '"+mv_par13+"'"

if mv_par06 <> 3
   cQuery := cQuery + " AND A1.A1_POSFREG = '" + iif(mv_par06==1,"S","N") + "' "
EndIf

cQuery := cQuery + " AND A1.A1_ULTCOM <= '" + dtos(mv_par05) + "' "
cQuery := cQuery + " AND A1.A1_DTCAD <= '" + dtos(mv_par07) + "' "

If aReturn[8] == 1
   // data da ultima compra
   cQuery := cQuery + " ORDER BY A1.A1_VEND, A1.A1_ULTCOM, A1.A1_COD, A1.A1_LOJA "
else
   // potencial + data ultima compra
   cQuery := cQuery + " ORDER BY A1.A1_VEND, A1.A1_POTENCI, A1.A1_ULTCOM, A1.A1_COD, A1.A1_LOJA "
endif

cquery := changequery(cquery)

dbSelectArea("SX1")
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TMP", .T., .F.)
TCSetField("TMP","A1_DTCAD","D")
TCSetField("TMP","A1_DTCANC","D")
TCSetField("TMP","A1_ULTCOM","D")




DbSelectArea("TMP")
Processa( { || _Imprime() } )

Return(.T.)

************************
static Function _Imprime
************************

//                   1         2         3         4         5         6         7         8         9         0         1          2        3         4                3                        4                        5                     6
//         01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
cabec1 := "Codigo  Nome do cliente             Cidade          Frequencia   Cons   Dt Cadas  Motivo            Ult Compr  Pot  Med Atr  Volumes"
cabec2 := ""

DbSelectArea("TMP")

_cQuebra := Space(06)
COUNT TO _nLastRec
ProcRegua(_nLastRec)
DbGoTop()
Do While !eof()

   IncProc()
	
   If prow()+1 > 63
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,_cComprime)
   EndIf

   If TMP->A1_VEND !=_cQuebra
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,_cComprime)
      @ prow()+1,000 Psay "Rota: " + TMP->A1_VEND
      @ prow()+1,000 Psay replicate('-',132)
      _cQuebra := TMP->A1_VEND
      _nQtCli := 0
	Endif                       	
                                             
    //-----------------------------------------
	// Calculo da Quantidade de Conservadoras
	//-----------------------------------------
	cQuery := "SELECT COUNT(Z8.Z8_CLIENTE) AS TOTCONS "
	cQuery := cQuery + " FROM "+RetSqlName("SZ8") + " Z8 "
	cQuery := cQuery + " WHERE Z8.D_E_L_E_T_ <> '*'"
	cQuery := cQuery + " AND   Z8.Z8_FILIAL = '"+XFILIAL("SZ8")+"' "
	cQuery := cQuery + " AND   Z8.Z8_CLIENTE = '"+TMP->A1_COD+"'  "
	cQuery := cQuery + " AND   Z8.Z8_LOJA    = '"+TMP->A1_LOJA+"' "  
    cQuery := ChangeQuery(cQuery)
    dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TMP2", .T., .F.)
    _nCons := TMP2->TOTCONS
    dbclosearea("TMP2")
	
    //---------------------------------------
	// Calculo da Quantidade de Volumes      
	//---------------------------------------
	cQuery := "SELECT SUM(ZY.ZY_LITROS) AS TOTLIT "
	cQuery := cQuery + " FROM "+RetSqlName("SZY") + " ZY "
	cQuery := cQuery + " WHERE ZY.D_E_L_E_T_ <> '*'"
	cQuery := cQuery + " AND   ZY.ZY_FILIAL = '"+XFILIAL("SZY")+"' "
	cQuery := cQuery + " AND   ZY.ZY_CLI     = '"+TMP->A1_COD+"'  "
	cQuery := cQuery + " AND   ZY.ZY_LOJA    = '"+TMP->A1_LOJA+"' "  
   cQuery := cQuery + " AND   ZY.ZY_MES BETWEEN '"+MV_PAR08+"' AND '"+MV_PAR10+"'"
   cQuery := cQuery + " AND   ZY.ZY_ANO BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR11+"'"

   cQuery := ChangeQuery(cQuery)
   dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TMP3", .T., .F.)
   _nTotlit := TMP3->TOTLIT
   dbclosearea("TMP3")

                                           
   //-----------------------------------------
	// Motivos de nao atendimento             

	//-----------------------------------------
	cQuery := "SELECT ZT.ZT_MOTIVO, X5.X5_DESCRI AS DESCRI "
	cQuery := cQuery + " FROM "
	cQuery := cQuery + RetSqlName("SZT") + " ZT, "
	cQuery := cQuery + RetSqlName("SX5") + " X5 "
	cQuery := cQuery + " WHERE ZT.D_E_L_E_T_ <> '*'"
	cQuery := cQuery + " AND   X5.D_E_L_E_T_ <> '*'"
	cQuery := cQuery + " AND   ZT.ZT_FILIAL = '"+XFILIAL("SZT")+"' "
	cQuery := cQuery + " AND   X5.X5_FILIAL = '"+XFILIAL("SX5")+"' "
	cQuery := cQuery + " AND   X5.X5_TABELA = 'A5' "
	cQuery := cQuery + " AND   ZT.ZT_MOTIVO = X5.X5_CHAVE "
	cQuery := cQuery + " AND   ZT.ZT_CLIENTE = '"+TMP->A1_COD+"'  "
	cQuery := cQuery + " AND   ZT.ZT_LOJA    = '"+TMP->A1_LOJA+"' "  
   cQuery := cQuery + " AND   ZT.ZT_DATA    >= '"+dtos(TMP->A1_ULTCOM)+"' "  
	cQuery := cQuery + " AND   ZT.ZT_PEDIDO = SPACE(06) "

   cQuery := ChangeQuery(cQuery)
   dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TMP4", .T., .F.)
   dbgobottom()
   _cMotivo:=TMP4->DESCRI
   dbclosearea("TMP4")

   dbselectarea("TMP")
   @ prow()+1, 000 PSAY TMP->A1_COD + "  " + Substr(TMP->A1_NOME,1,25) 
   @ prow()+0, 036 PSAY TMP->A1_MUN      
   @ prow()+0, 052 PSAY TMP->A1_FREQUEN
   do case
      case TMP->A1_FREQUEN=="1"
           @ prow()+0, 54 PSAY "-" + "Semanal"      
      case TMP->A1_FREQUEN=="2"
           @ prow()+0, 54 PSAY "-" + "Bisemanal"      
      case TMP->A1_FREQUEN=="3"
           @ prow()+0, 54 PSAY "-" + "Quinz. 0"      
      case TMP->A1_FREQUEN=="4"
           @ prow()+0, 54 PSAY "-" + "Quinz. 1"
      case TMP->A1_FREQUEN=="7" //20180510
           @ prow()+0, 54 PSAY "-" + "Mensal"                 
   endcase     
   dbselectarea("TMP")
   @ prow()+0, 065 PSAY transform(_nCons,"9999")
   @ prow()+0, 072 PSAY TMP->A1_DTCAD
   @ prow()+0, 082 PSAY left(_cMotivo,17)
   @ prow()+0, 101 PSAY TMP->A1_ULTCOM
   @ prow()+0, 112 PSAY TMP->A1_POTENCI 
   @ prow()+0, 116 PSAY transform(TMP->A1_METR,"9999")
   @ prow()+0, 121 PSAY transform(_nTotlit,"999,999.99")

   _nQtCli := _nQtCli + 1

   DbSkip()

   If TMP->A1_VEND !=_cQuebra
      @ prow()+2,000 pSay "Quantidade de clientes do Vendedor " + alltrim(_cQuebra) + ': ' + tran(_nQtCli,'@E 99,999')
      @ prow()+1,000 pSay ' '
   Endif

EndDo

@ prow()+2,000 pSay "Quantidade Total de clientes listados: " + tran(_nLastRec,'@E 99,999')

//roda(0,'',tamanho)

Return



*************************
static Function ValidPerg
*************************
cAlias := Alias()
aRegs  :={}

cAlias := Alias()
aRegs  :={}

AADD(aRegs,{cPerg,"01","Cliente de         ?","Cliente de         ?","Cliente de         ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"02","Cliente ate        ?","Cliente ate        ?","Cliente ate        ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"03","Do vendedor        ?","Do vendedor        ?","Do vendedor        ?","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"04","Ate o vendedor     ?","Ate o vendedor     ?","Ate o vendedor     ?","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"05","Ultima compra      ?","Ultima compra      ?","Ultima compra      ?","mv_ch5","D",08,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Posicao freguesia  ?","Posicao freguesia  ?","Posicao freguesia  ?","mv_ch6","N",01,0,0,"C","","mv_par06","Sim","","","","","Nao","","","","","Ambos","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Data Cadastramento ?","Data Cadastramento ?","Data Cadastramento ?","mv_ch7","D",08,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Mes De Ref Volumes ?","Mes De Ref Volumes ?","Mes De Ref Volumes ?","mv_ch8","C",02,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"09","Ano De Ref Volumes ?","Ano De Ref Volumes ?","Ano De Ref Volumes ?","mv_ch9","C",04,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"10","Mes Ate Ref Volumes?","Mes Ate Ref Volumes?","Mes Ate Ref Volumes?","mv_cha","C",02,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"11","Ano Ate Ref Volumes?","Ano Ate Ref Volumes?","Ano Ate Ref Volumes?","mv_chb","C",04,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"12","Potencial de       ?","Potencial de       ?","Potencial de       ?","mv_chc","C",01,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"13","Potencial ate      ?","Potencial ate      ?","Potencial ate      ?","mv_chd","C",01,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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

