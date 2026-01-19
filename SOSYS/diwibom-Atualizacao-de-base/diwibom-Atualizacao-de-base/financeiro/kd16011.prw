#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KD16011  ³ Autor ³                       ³ Data ³24.04.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime e Atualiza Litragem no Cadastro de Clientes        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A - Divibom                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function KD16011()

cPerg :=Padr("KD1611",Len(SX1->X1_GRUPO))
ValidPerg()
Pergunte(cPerg,.f.)

cString    := "SA1"
cDesc1     := OemToAnsi("Este programa tem como objetivo, atualizar a litragem anual")
cDesc2     := OemToAnsi("dos clientes. Ja esta tratado ate 2010.                    ")
cDesc3     := OemToAnsi("Especifico Kibon - Divibom") 
tamanho    := "G"
aReturn    := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog   := "KD16011"
wnrel      := nomeprog
aLinha     := { }
nLastKey   := 0
titulo     := "Atualiza Litragem de Clientes"
cCancel    := "*** CANCELADO PELO OPERADOR ***"
lAbortprin := .F.

cabec1      :="Cliente.. Nome/Razao Social....................... Endereco.................................................... Exc Por Litros..... Valor........."
cabec2      :="" 
cbcont      := 0
li          := 80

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

_GeraInfo()

DbSelectArea("TMP")
ProcRegua(RecCount())

RptStatus({|| RptDet_1() })	

Li := Li + 1

If ( aReturn[5]==1 )
   Set Print to
   dbCommitall()
   ourspool(wnrel)
EndIf

MS_Flush()

DbSelectArea("TMP")
DbCloseArea()

Return .T.


Static Function RptDet_1()

cbtxt       := space(10)
xCompr      := IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM"))
li          := 80
m_pag       := 1
nReg   := 1

cabec1      :="Cliente.. Nome/Razao Social....................... Endereco.................................................... Exc Por Litros..... Valor........."
//                       1         2         3         4         5         6         7         8         9        10        11        12        13        14          
//             012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456

DbGoTop()

While !EOF() .and. !lAbortPrint
   
   If ( li>=58 )
      cabec(titulo,cabec1,cabec2,nomeprog,tamanho,xCompr)
   EndIf
	
   @ li,000 psay A1_COD+"/"+A1_LOJA
   @ li,010 psay A1_NOME
   @ li,051 psay alltrim(A1_END)+"-"+alltrim(A1_BAIRRO)+"-"+alltrim(A1_MUN)
   @ li,113 psay A1_EXCLUSI
   @ li,117 psay A1_POTENCI
   @ li,120 psay LITROS picture "@E 999,999,999"
   @ li,132 psay VALOR  picture "@E 999,999,999.99"

   _xCliente := A1_COD
   _xLoja    := A1_LOJA
   _xLitros  := LITROS

   DbSelectArea("SA1")
   DbSetOrder(1)
   DbSeek(xFilial("SA1")+_xCliente+_xLoja)
   If Found()
      RecLock("SA1",.F.)
      Do Case
         Case Left(mv_par01,4) == "2001"
            SA1->A1_LITRAG5 := _xLitros
         Case Left(mv_par01,4) == "2002"
            SA1->A1_LITRAG6 := _xLitros
         Case Left(mv_par01,4) == "2003"
            SA1->A1_LITRAG7 := _xLitros
         Case Left(mv_par01,4) == "2004"
            SA1->A1_LITRAG8 := _xLitros
         Case Left(mv_par01,4) == "2005"
            SA1->A1_LITRAG9 := _xLitros           
         Case Left(mv_par01,4) == "2006"
            SA1->A1_LITRAGA := _xLitros           
         Case Left(mv_par01,4) == "2007"
            SA1->A1_LITRAGB := _xLitros
         Case Left(mv_par01,4) == "2008"
            SA1->A1_LITRAGC := _xLitros
         Case Left(mv_par01,4) == "2009"
            SA1->A1_LITRAGD := _xLitros
         Case Left(mv_par01,4) == "2010"
            SA1->A1_LITRAGE := _xLitros 
         Case Left(mv_par01,4) == "2011"
            SA1->A1_LITRAGF := _xLitros 
         Case Left(mv_par01,4) == "2012"
            SA1->A1_LITRAGG := _xLitros 
         Case Left(mv_par01,4) == "2013"
            SA1->A1_LITRAGH := _xLitros 
         Case Left(mv_par01,4) == "2014"
            SA1->A1_LITRAGI := _xLitros 
         Case Left(mv_par01,4) == "2015"
            SA1->A1_LITRAGJ := _xLitros 
         Case Left(mv_par01,4) == "2016"
            SA1->A1_LITRAGK := _xLitros                                                             
         Case Left(mv_par01,4) == "2017"
            SA1->A1_LITRAGL := _xLitros
         Case Left(mv_par01,4) == "2018"
            SA1->A1_LITRAGM := _xLitros              
      EndCase
      MsUnlock()
   Endif

   li := Li + 1
   DbSelectArea("TMP")
   DbSkip()
End

Return


Static Function _GeraInfo()

cQuery := "SELECT TOP "+Alltrim(str(mv_par05,6))
cQuery += "       A1_COD, "
cQuery += "       A1_LOJA, "
cQuery += "       A1_NOME, "
cQuery += "       A1_END, "
cQuery += "       A1_BAIRRO, "
cQuery += "       A1_MUN, "
cQuery += "       A1_EXCLUSI, "
cQuery += "       A1_POTENCI, "
cQuery += "       A1_DTCANC, "
cQuery += "       SUM(ZY_LITROS) AS LITROS, "
cQuery += "       SUM(ZY_VALOR) AS VALOR "
cQuery += " FROM "+RetSqlName("SA1") + " A1, "
cQuery += "      "+RetSqlName("SZY") + " ZY "
cQuery += " WHERE A1.D_E_L_E_T_ = '' "
cQuery += "   AND ZY.D_E_L_E_T_ = '' " 
If mv_par07 == 1
   cQuery += "   AND A1.A1_DTCANC  = ' ' "
Endif
cQuery += "   AND A1.A1_FILIAL  = '" + xFilial("SA1") + "'"
cQuery += "   AND ZY.ZY_FILIAL  = '" + xFilial("SZY") + "'"
cQuery += "   AND ZY_CLI        = A1_COD "
cQuery += "   AND ZY_LOJA       = A1_LOJA "
cQuery += "   AND A1_CODCAN      BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
cQuery += "   AND ZY_ANO+ZY_MES BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
cQuery += "   AND A1.A1_VEND    BETWEEN '"+mv_par08+"' AND '"+mv_par09+"'"
cQuery += "   AND A1.A1_COORDE  BETWEEN '"+mv_par10+"' AND '"+mv_par11+"'"
cQuery += " GROUP BY A1_COD, "
cQuery += "          A1_LOJA, "
cQuery += "          A1_NOME, "
cQuery += "          A1_END, "
cQuery += "          A1_BAIRRO, "
cQuery += "          A1_MUN, "
cQuery += "          A1_EXCLUSI, "
cQuery += "          A1_POTENCI, "
cQuery += "          A1_DTCANC "
If mv_par06 == 1
   cQuery += " ORDER BY LITROS DESC"
Else
   cQuery += " ORDER BY VALOR DESC"
Endif
//cQuery  := ChangeQuery(cQuery)
TCQuery cQuery  NEW ALIAS "TMP"

Return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
static Function ValidPerg()
cAlias := Alias()
aRegs  :={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01","Ano/Mes inicial    ?","","","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Ano/Mes final      ?","","","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Canal inicial      ?","","","mv_ch3","C",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","Z5",""})
AADD(aRegs,{cPerg,"04","Canal final        ?","","","mv_ch4","C",02,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","Z5",""})
AADD(aRegs,{cPerg,"05","Qtde clientes      ?","","","mv_ch5","N",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Ordenar por        ?","","","mv_ch6","N",01,0,0,"C","","mv_par06","Litros","","","","","Valor","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Considera inativos ?","","","mv_ch7","N",01,0,0,"C","","mv_par07","Nao","","","","","Sim","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Vendedor de        ?","","","mv_ch8","C",03,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"09","Vendedor ate       ?","","","mv_ch9","C",03,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"10","Coordenador de     ?","","","mv_cha","C",03,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"11","Coordenador ate    ?","","","mv_chb","C",03,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})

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