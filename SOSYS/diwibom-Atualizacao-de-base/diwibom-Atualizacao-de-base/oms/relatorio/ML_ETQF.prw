#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ML_ETQF  ³ Autor ³ Jose Vergani          ³ Data ³ 03.07.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Emissao de etiquetas de Fornecedores - Divibom             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ML_ETQF()

cString := "SA2"
cDesc1  := OemToAnsi("Este programa tem como objetivo, emitir etiquetas de Clientes")
cDesc2  := "" 
cDesc3  := ""
aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nomeprog:= "MLETQF"
tamanho := "P"
li      := 0
nLastKey:= 0
_nOpc    := 0
Private aListBox1 := {}

//Array para montagem da linha 
aLinha1 := {"","",""}
aLinha2 := {"","",""}
aLinha3 := {"","",""}
aLinha4 := {"","",""}

cPerg    := Padr("MLETQF",Len(SX1->X1_GRUPO))

_ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametro                         ³
//³ mv_par01              Do  Cliente                           ³
//³ mv_par02              Ate Cliente                           ³
//³ mv_par05              Linha inicial da pagina               ³
//³ mv_par06              Total de etiquetas na horizontal      ³
//³ mv_par07              Coluna inicial etiqueta esquerda      ³
//³ mv_par08              Coluna inicial etiqueta centro        ³
//³ mv_par09              Coluna inicial etiqueta direita       ³
//³ mv_par10              Numero de linhas entre etiquetas      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

titulo  := "Emissao de Etiquetas de Clientes"
cCancel := "***** CANCELADO PELO OPERADOR *****"

wnrel   := nomeprog
aOrd    := {"Fornecedor","Potencial"}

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

Return .T.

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

_sQuery := " SELECT A2.A2_NOME, "
_sQuery += "        A2.A2_COD,  "
_sQuery += "        A2.A2_LOJA,  "
_sQuery += "        A2.A2_END,  "
_sQuery += "        A2.A2_BAIRRO,  "
_sQuery += "        A2.A2_CEP,  "
_sQuery += "        A2.A2_MUN,  "
_sQuery += "        A2.A2_EST  "
_sQuery += "  FROM "+RetSqlName("SA2")+" A2 "
_sQuery += " WHERE A2.D_E_L_E_T_ <> '*'"
_sQuery += "   AND A2.A2_FILIAL   = '"+xFilial("SA2")+"' "
_sQuery += "   AND A2.A2_COD     >= '"+mv_par01+"' AND A2.A2_COD     <= '"+mv_par02+"' "
_sQuery += " ORDER BY A2.A2_NOME "
_sQuery := ChangeQuery(_sQuery)
TCQUERY _sQuery NEW ALIAS "TMP"

//ALIMENTA O ARRAY
DbSelectArea("TMP")
Do While !EOF()
   
   AADD(aListBox1,{.F.,TMP->A2_COD,;
	                    TMP->A2_NOME,;
	                    TMP->A2_END,;
	                    TMP->A2_MUN,;
	                    TMP->A2_CEP,;
	                    TMP->A2_EST })
	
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

Return NIL


//Imprime as etiquetas selecionadas na QUERY
Static Function IMPETQ()

If _nOpc == 1
	For i:=1 To Len(aListBox1)
	   If aListBox1[i][1]

			_Netiq := 2
			
			li:=li+mv_par05
		
		   Incregua()
		   
		   For j:=1 to _Netiq
		       aLinha1[j] := aListBox1[i][3]
		       aLinha2[j] := aListBox1[i][4]
		       aLinha3[j] := aListBox1[i][6]+"   "+aListBox1[i][5]+"   "+aListBox1[i][7] 
		       aLinha4[j] := aListBox1[i][2]
		   Next j
		   
		   @ li, mv_par05 psay Left(aLinha1[1],32)
		   @ li, mv_par06 psay Left(aLinha1[2],32)
		   If ( mv_par04 == 2 )
		      @ li,mv_par07 psay Left(aLinha1[3],32)
		   EndIf
		   li := li+1
			
		   @ li,mv_par05 psay Left(aLinha2[1],32)
		   @ li,mv_par06 psay Left(aLinha2[2],32)
		   If ( mv_par04 == 2 )
		      @ li,mv_par07 psay Left(aLinha2[3],32)
			EndIf
		   li := li+1
			
		   @ li,mv_par05 psay aLinha3[1]
		   @ li,mv_par06 psay aLinha3[2]
		   If ( mv_par04 == 2 )
		      @ li,mv_par07 psay aLinha3[3]
		   EndIf
		   li := li+1 
			
		   @ li,mv_par05 psay aLinha4[1]
		   @ li,mv_par06 psay aLinha4[2]
		   If ( mv_par04 == 2 )
		      @ li,mv_par07 psay aLinha4[3]
		   EndIf
		   li := li+mv_par08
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

	_aRegs  := {}

	AADD(_aRegs,{cPerg,"01","Fornecedor de      ?","Fornecedor de      ?","Fornecedor de      ?","mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA2",""})
	AADD(_aRegs,{cPerg,"02","Fornecedor ate     ?","Fornecedor ate     ?","Fornecedor ate     ?","mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA2",""})
	AADD(_aRegs,{cPerg,"03","Linha inicial pag  ?","Linha inicial pag  ?","Linha inicial pag  ?","mv_ch3","N",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"04","Total etiq horizon ?","Total etiq horizon ?","Total etiq horizon ?","mv_ch4","N",01,0,0,"C","","mv_par04","Duas","","","","","Tres","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"05","Col inic etiq esq. ?","Col inic etiq esq. ?","Col inic etiq esq. ?","mv_ch5","N",03,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"06","Col inic etiq cen. ?","Col inic etiq cen. ?","Col inic etiq cen. ?","mv_ch6","N",03,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"07","Col inic etiq dir. ?","Col inic etiq dir. ?","Col inic etiq dir. ?","mv_ch7","N",03,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(_aRegs,{cPerg,"08","Linhas entre etiq. ?","Linhas entre etiq. ?","Linhas entre etiq. ?","mv_ch8","N",02,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})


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