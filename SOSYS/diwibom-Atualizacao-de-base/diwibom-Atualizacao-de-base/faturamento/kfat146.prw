#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT146  ³ Autor ³ Marco Canello         ³ Data ³ 28.06.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Emissao de etiquetas de Clientes - Divibom                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³          Manutencao Efetuada               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Dez/2003 ³ Eleandro      ³ Conversao para ap7                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function KFAT146()

cString  := "SA1"
cDesc1   := OemToAnsi("Este programa tem como objetivo, emitir etiquetas de Clientes")
cDesc2   := "" 
cDesc3   := ""
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog := "KFAT146"
tamanho  := "P"
li       := 0
nLastKey := 0
_nOpc    := 0
Private aListBox1 := {}

//Array para montagem da linha 
aLinha1  := {"","",""}
aLinha2  := {"","",""}
aLinha3  := {"","",""}
aLinha4  := {"","",""}

cPerg    := Padr("KFT146",Len(SX1->X1_GRUPO))

_ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro                         ³
//³ mv_par01              Do  Cliente                           ³
//³ mv_par02              Ate Cliente                           ³
//³ mv_par03              Potencial de  --   A,B,C,D,E          ³
//³ mv_par04              Potencial ate --   A,B,C,D,E          ³
//³ mv_par05              Linha inicial da pagina               ³
//³ mv_par06              Total de etiquetas na horizontal      ³
//³ mv_par07              Coluna inicial etiqueta esquerda      ³
//³ mv_par08              Coluna inicial etiqueta centro        ³
//³ mv_par09              Coluna inicial etiqueta direita       ³
//³ mv_par10              Numero de linhas entre etiquetas      ³
//³ mv_par11              Posicao Freguesia                     ³
//³ mv_par12              Canal De                              ³
//³ mv_par13              Canal Ate                             ³
//³ mv_par14              Vendedor de                           ³
//³ mv_par15              Vendedor ate                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

titulo  := "Emissao de Etiquetas de Clientes"
cCancel := "***** CANCELADO PELO OPERADOR *****"

wnrel   := nomeprog
aOrd    := {"Cliente","Potencial"}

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

RptStatus({|| RptDetail(@_nOpc,@aListBox1)})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  29/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function RptDetail(_nOpc)

SetRegua(LastRec())

GeraArq(@_nOpc,@aListBox1)

ImpEtq(_nOpc,aListBox1)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera as informacoes solicitadas nos parametros selecionados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function GeraArq(_nOpc,aListBox1)

Local _aArea   	:= {}
Local _aAlias  	:= {}
Local _sQuery     := ""
Local oOk 	      := LoadBitmap( GetResources(), "LBOK" )
Local oNo 	      := LoadBitmap( GetResources(), "LBNO" )

Private _oDlg

Private VISUAL    := .F.                        
Private INCLUI    := .F.                        
Private ALTERA    := .F.                        
Private DELETA    := .F.                        

Private aListBox1 := {}
Private oListBox1

_sQuery := ""
_sQuery += " SELECT A1.A1_NOME, "
_sQuery += "        A1.A1_COD, "
_sQuery += "        A1.A1_LOJA, "
_sQuery += "        A1.A1_END, "
_sQuery += "        A1.A1_BAIRRO, "
_sQuery += "        A1.A1_CEP, "
_sQuery += "        A1.A1_MUN, "
_sQuery += "        A1.A1_EST, "
_sQuery += "        A1.A1_POTENCI, "
_sQuery += "        A1.A1_CODCAN, "
_sQuery += "        A1.A1_VEND, "
_sQuery += "        A1.A1_POSFREG "
_sQuery += "  FROM "+RetSqlName("SA1")+" A1 "
_sQuery += " WHERE A1.D_E_L_E_T_  = '' "
_sQuery += "   AND A1.A1_FILIAL   = '"+xFilial("SA1")+"' "
_sQuery += "   AND A1.A1_COD      BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
_sQuery += "   AND A1.A1_POTENCI  BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' "
_sQuery += "   AND A1.A1_CODCAN    BETWEEN '"+mv_par12+"' AND '"+mv_par13+"' "
_sQuery += "   AND A1.A1_POSFREG  = '"+mv_par11+"' "
_sQuery += "   AND A1.A1_VEND     BETWEEN '"+mv_par14+"' AND '"+mv_par15+"' "
If ( aReturn[8] == 1 )
   _sQuery += " ORDER BY A1.A1_NOME "
Elseif ( aReturn[8] == 2 )
   _sQuery += " ORDER BY A1.A1_POTENCI "
EndIf
TCQUERY _sQuery NEW ALIAS "TMP"

//ALIMENTA O ARRAY
DbSelectArea("TMP")
Do While !EOF()
   
   AADD(aListBox1,{.F.,TMP->A1_COD,;
	                    TMP->A1_NOME,;
	                    TMP->A1_END,;
	                    TMP->A1_MUN,;
	                    TMP->A1_CEP,;
	                    TMP->A1_EST })
	
   TMP->(DbSkip())
EndDo

//JOGA OS DADOS DA QUERY EM UMA LISTBOX
DEFINE MSDIALOG _oDlg TITLE "Selecao de Clientes" FROM 202,196 TO 589,980 PIXEL
	
@ 181,308 Button "Cancelar" Size 037,012 PIXEL OF _oDlg Action(_nOpc := 2, _oDlg:End())
@ 181,350 Button "OK"       Size 037,012 PIXEL OF _oDlg Action(_nOpc := 1, _oDlg:End())
@ 003,004 ListBox oListBox1 Fields ;
		HEADER "","Codigo","Razao Social","Endereco","Municipio","CEP","Estado";
		Size 384,173 Of _oDlg Pixel;
		ColSizes 50,50,50,50,50,50;
	On DBLCLICK ( aListBox1[oListBox1:nAt,1] := !(aListBox1[oListBox1:nAt,1]), oListBox1:Refresh() )
	oListBox1:SetArray(aListBox1)
		
oListBox1:bLine := {|| {;
	If(aListBox1[oListBox1:nAT,1],oOk,oNo),;
		aListBox1[oListBox1:nAT,02],;
		aListBox1[oListBox1:nAT,03],;
		aListBox1[oListBox1:nAT,04],;
		aListBox1[oListBox1:nAT,05],;
		aListBox1[oListBox1:nAT,06],;
		aListBox1[oListBox1:nAT,07]}}

ACTIVATE MSDIALOG _oDlg CENTERED

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime as etiquetas selecionadas na QUERY³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function IMPETQ(_nOpc,aListBox1)

If _nOpc == 1
	For i:=1 To Len(aListBox1)
	   If aListBox1[i][1]
	   
			If ( mv_par06 == 1 )
			   _Netiq := 2
			Else	
			   _Netiq := 3
			EndIf
			
			li:=li+mv_par05
			
		   Incregua()
		   
		   For j:=1 to _Netiq
		       aLinha1[j] := aListBox1[i][3]
		       aLinha2[j] := aListBox1[i][4]
		       aLinha3[j] := aListBox1[i][6]+"   "+aListBox1[i][5]+"   "+aListBox1[i][7] 
		       aLinha4[j] := aListBox1[i][2]
		   Next j
		   
		   @ li, mv_par07 psay Left(aLinha1[1],32)
		   @ li, mv_par08 psay Left(aLinha1[2],32)
		   If ( mv_par06 == 2 )
		      @ li,mv_par09 psay Left(aLinha1[3],32)
		   EndIf
		   li := li+1
			
		   @ li,mv_par07 psay Left(aLinha2[1],32)
		   @ li,mv_par08 psay Left(aLinha2[2],32)
		   If ( mv_par06 == 2 )
		      @ li,mv_par09 psay Left(aLinha2[3],32)
			EndIf
		   li := li+1
			
		   @ li,mv_par07 psay aLinha3[1]
		   @ li,mv_par08 psay aLinha3[2]
		   If ( mv_par06 == 2 )
		      @ li,mv_par09 psay aLinha3[3]
		   EndIf
		   li := li+1 
			
		   @ li,mv_par07 psay aLinha4[1]
		   @ li,mv_par08 psay aLinha4[2]
		   If ( mv_par06 == 2 )
		      @ li,mv_par09 psay aLinha4[3]
		   EndIf
		   li := li+mv_par10
	   EndIf
	Next i
EndIf

DbCloseArea("TMP") 

If ( aReturn[5]==1 )
	Set Print to
	dbCommitall()
	ourspool(wnrel)
EndIf

MS_Flush()

Return NIL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg()

	local _aArea  := GetArea ()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
   //           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3    GRPSXG
	AADD(_aRegs,{cPerg, "01", "Cliente de                   ?", "",    "",	  "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA1", ""})
	AADD(_aRegs,{cPerg, "02", "Cliente ate                  ?", "",	 "",	  "mv_ch2", "C", 06, 0,	 0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SA1", ""})
	AADD(_aRegs,{cPerg, "03", "Do potencial       			  ?", "",	 "",	  "mv_ch3", "C", 01, 0,	 0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "",	  ""})
	AADD(_aRegs,{cPerg, "04", "Ate o potencial    			  ?", "",	 "",	  "mv_ch4", "C", 01, 0,  0,     "G", "",   "mv_par04", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",	 "",	  ""})
	AADD(_aRegs,{cPerg, "05", "Linha inicial pag  			  ?", "",	 "",	  "mv_ch5", "N", 02, 0,  0,     "G", "",   "mv_par05", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",	 "",	  ""})
	AADD(_aRegs,{cPerg, "06", "Total etiq horizon 			  ?", "",	 "",	  "mv_ch6", "N", 01, 0,  0,     "C", "",   "mv_par06", "Duas",       "",           "",           "",   "",   "Tres",       "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",	 "",	  ""})
	AADD(_aRegs,{cPerg, "07", "Col inic etiq esq. 			  ?", "",	 "",	  "mv_ch7", "N", 03, 0,  0,     "G", "",   "mv_par07", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",	 "",	  ""})
	AADD(_aRegs,{cPerg, "08", "Col inic etiq cen. 			  ?", "",	 "",	  "mv_ch8", "N", 03, 0,  0,     "G", "",   "mv_par08", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",	 "",	  ""})
	AADD(_aRegs,{cPerg, "09", "Col inic etiq dir. 			  ?", "",	 "",	  "mv_ch9", "N", 03, 0,  0,     "G", "",   "mv_par09", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",	 "",	  ""})
	AADD(_aRegs,{cPerg, "10", "Linhas entre etiq.           ?", "",	 "",	  "mv_cha", "N", 02, 0,  0,     "G", "",   "mv_par10", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",	 "",	  ""})
	AADD(_aRegs,{cPerg, "11", "Posic fregues S/N  			  ?", "",	 "",	  "mv_chb", "C", 01, 0,  0,     "G", "",   "mv_par11", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",	 "",	  ""})
	AADD(_aRegs,{cPerg, "12", "Do canal           		     ?", "",	 "",	  "mv_chc", "C", 06, 0,  0,     "G", "",   "mv_par12", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",	 "Z5",  ""})
	AADD(_aRegs,{cPerg, "13", "Ate o canal        			  ?", "",	 "",	  "mv_chd", "C", 06, 0,  0,     "G", "",   "mv_par13", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",	 "Z5",  ""})
	AADD(_aRegs,{cPerg, "14", "Vendedor de        			  ?", "",	 "",	  "mv_che", "C", 06, 0,  0,     "G", "",   "mv_par14", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",	 "SA3", ""})
	AADD(_aRegs,{cPerg, "15", "Vendedor ate       			  ?", "",	 "",	  "mv_chf", "C", 06, 0,  0,     "G", "",   "mv_par15", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",	 "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",	 "SA3", ""})
	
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
   DbSeek(cPerg, .T.)
   Do While !EOF() .and. x1_grupo == cPerg
      If ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      DbSkip()
   EndDo
   
   restarea(_aArea)
   
Return
