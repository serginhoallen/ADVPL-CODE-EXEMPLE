#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

User Function KFAT005D()        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT005d ³ Autor ³ Silvio Cazela         ³ Data ³ 17.03.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao de Arquivo Para Liberacao de Indenizacoes          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#INCLUDE "TOPCONN.CH"

//Processa( { || Execute(GeraArq()) } )
GeraArq()

DbGoTop()

Return(.t.)

//--------------------//
Static Function GeraArq
//--------------------//

cQuery := "SELECT Z.Z1_CLIENTE,Z.Z1_LOJA,Z.Z1_NOMECLI,Z.Z1_PRODUTO,Z.Z1_DESCPRD,"
cQuery := cQuery + "Z.Z1_DATA,Z.Z1_TIPO,Z.Z1_CONSERV,Z.Z1_MOTIND,Z.Z1_RECOLHE,"
cQuery := cQuery + "Z.Z1_QTDIND,Z.Z1_QTDTOT,"
cQuery := cQuery + "R_E_C_N_O_ REC "
cQuery := cQuery + "FROM "+RetSqlName("SZ1")+" Z "
cQuery := cQuery + "WHERE Z.Z1_FILIAL = '"+xFilial("SZ1")+"' AND Z.D_E_L_E_T_<>'*' "

If ( mv_par02==1 )
	cQuery := cQuery + "AND Z.Z1_QTDIND<Z.Z1_QTDTOT"
Elseif ( mv_par02==2 )
	cQuery := cQuery + "AND Z.Z1_QTDIND>=Z.Z1_QTDTOT"
EndIf

TCQUERY cQuery NEW ALIAS "QUERY"
TCSETFIELD("QUERY","Z1_DATA","D")
//MEmoWrit("KFAT005d.sql",cQuery)

aCampos := {}
AADD(aCampos,{"GCLIENTE" ,"C", 06, 00})
AADD(aCampos,{"GLOJA"    ,"C", 02, 00})
AADD(aCampos,{"GNOMECLI" ,"C", 40, 00})
AADD(aCampos,{"GPRODUTO" ,"C", 15, 00})
AADD(aCampos,{"GDESCPRD" ,"C", 30, 00})
AADD(aCampos,{"GDATA"    ,"D", 08, 00})
AADD(aCampos,{"GTIPO"    ,"C", 02, 00})
AADD(aCampos,{"GCONSERV" ,"C", 02, 00})
AADD(aCampos,{"GMOTIND"  ,"C", 03, 00})
AADD(aCampos,{"GRECOLHE" ,"C", 01, 00})
AADD(aCampos,{"GQTDIND"	 ,"N", 12, 02})
AADD(aCampos,{"GQTDTOT"	 ,"N", 12, 02})
AADD(aCampos,{"GREGTO"   ,"N", 10, 00})
cArq := CriaTrab(aCampos,.t.)
DbUseArea(.t.,,cArq,"TMP",.f.,.f.)

cArqInd	 	:= CriaTrab(NIL,.f.)
cChaveInd 	:= "GCLIENTE+GLOJA+dtos(GDATA)+GTIPO+GCONSERV+GPRODUTO"
_cMsgInd    := Iif(mv_par02==1,"Nao Liberadas",Iif(mv_par02==2,"Liberadas",""))
IndRegua("TMP",cArqInd,cChaveInd,,,"Selecionando Indenizacoes "+_cMsgInd)

DbSelectArea("QUERY")

ProcRegua(RecCount())
//Processa( { || Execute(GeraTmp()) } )
Geratmp()

DbSelectArea("QUERY")
DbCloseArea()
DbSelectArea("TMP")
DbGoTop()


Return .t.

//---------------------//
Static Function GeraTmp
//---------------------//
DbSelectArea("QUERY")
While !eof()
	IncProc()
	DbSelectArea("TMP")
	RecLock("TMP",.t.)
	Replace	GCLIENTE with QUERY->Z1_CLIENTE	,;
			GLOJA	 with QUERY->Z1_LOJA	,;
			GNOMECLI with QUERY->Z1_NOMECLI	,;
			GPRODUTO with QUERY->Z1_PRODUTO	,;
			GDESCPRD with QUERY->Z1_DESCPRD	,;
			GDATA	 with QUERY->Z1_DATA	,;
			GTIPO	 with QUERY->Z1_TIPO	,;
			GCONSERV with QUERY->Z1_CONSERV	,;
			GMOTIND	 with QUERY->Z1_MOTIND	,;
			GRECOLHE with QUERY->Z1_RECOLHE ,;
			GQTDIND  with QUERY->Z1_QTDIND  ,;
			GQTDTOT  with QUERY->Z1_QTDTOT  ,;
			GREGTO	 with QUERY->REC
	MsUnLock()
	DbSelectArea("QUERY")
	DbSkip()
End

Return .t.