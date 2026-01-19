#Include "RwMake.ch"
#include "TOPCONN.ch"
#INCLUDE "MSOLE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPS046  ³ Autor ³ Paola                  ³ Data ³ 18.06.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca cliente como inativos,qdocompra for inferiror a XX Mes³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ IPS046                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user Function IPS046()

// Perguntas 1
//..             Grupo     m    Perguntas  Variavel  Tipo Tam Dec  Variavel  GSC   F3    Def01 Def02 Def03 Def04 Def05
Private	cPerg		:="IPS046"
Private aPerg       := {}
aAdd( aPerg , { "01", "Do Cliente?                           "   , "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"SA1", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "02", "Ate o Cliente ?                       "   , "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"SA1", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "03", "Numero de meses a Considerar?         "   , "mv_ch3", "C",  3 , 0 ,"MV_PAR03","G" ,"   ", "  ","  "," ","   ","    "} )


DbSelectArea("SX1"); DbSetOrder(1)
For nn := 1 to Len( aPerg )
	If !DbSeek(cPerg + aPerg[nn,1] )
		RecLock("SX1",.T.)
		Replace ;
		X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
		X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
		X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
		X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
		X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
		X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
		X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
		X1_Def05   With aPerg[nn,14]
		MsUnlock()
	End
Next


Pergunte(cPerg,.f.)

@ 096,042 TO 350,400 DIALOG oDlg TITLE "Desabilita Cliente(cliente Inativo)"
@ 008,010 TO 090,170
@ 018,020 SAY "Grava cliente como INATIVO,conforme meses informados no parametro 3"
@ 030,020 SAY "todos os cliente com XX meses a menos serão informados como INATIVOS"
@ 095,015 BMPBUTTON TYPE 5 					   ACTION Pergunte(cPerg,.t.)
@ 095,045 BUTTON "GRAVA"                       SIZE 50,13 ACTION fCalc(1)
@ 095,095 BUTTON "Estorno"                     SIZE 50,13 ACTION fEst(1)
@ 095,140 BMPBUTTON TYPE 2 ACTION Close(oDlg)
ACTIVATE MSDIALOG oDlg Centered

Return( NIL )

Static Function fCalc
Processa( {|| fCalca() }, "Processando", "Processando..." )
Return

Static Function fCalca()
//Cria arquivo de trabalho

Private _Mes:=Month(dDatabase) 	
_Mes:=Mv_par03 - _mes
_Day:=Day(Ddatabase) 
_Ano:=Year(Ddatabase)
_Ddata:= _day + "/" + _Mes + "/"+ _Ano
 
cQuery:=""
DbselectArea("SA1") // Verifica tabela de metas
cQueryX := " SELECT *  FROM "+RetSqlName("SA1")+" SA1 "
cQueryX += " WHERE SA1.A1_FILIAL = '" + xFilial("SA1") + "'"
cQueryX += " AND A1_ULTCOM <= '" + DTOS(_dData)"
cQueryX += " ORDER BY A1_COD"
	
cQueryx:=ChangeQuery(cQueryx)
TCQUERY cQueryx NEW ALIAS "TSA1"
		
//Gravando dados do vendedor
DbSelectArea("TSA1")
Dbgotop()
ProcRegua(RecCount())
Do While !Eof()
			
	//Verificando regiao do cliente com a meta
	IncProc()
	DbSelectArea("SA1")
	RecLock("SA1",.F.)
	SA1->A1_MSBLQL :="1"
	MsUnlock()

TSA1->(DbcloseArea())
Return



