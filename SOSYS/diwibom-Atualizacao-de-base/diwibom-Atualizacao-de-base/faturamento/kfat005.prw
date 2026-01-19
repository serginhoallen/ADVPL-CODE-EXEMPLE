#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

User Function KFAT005()        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT005  ³ Autor ³ Silvio Cazela         ³ Data ³ 05.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Liberacao de Indenizacoes (Browser)                        ³±±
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

cCadastro:=OemToAnsi("Liberacao de Indenizacoes")

aRotina := { { "Pesquisar"  ,'ExecBlock("kfat005e",.f.,.f.)' ,  0 , 1} ,;
             { "Liberar"    ,'ExecBlock("kfat005a",.f.,.f.)' ,  0 , 2} ,;
   			 { "Estornar"   ,'ExecBlock("kfat005b",.f.,.f.)' ,  0 , 3} ,;
   			 { "Parametros" ,'ExecBlock("kfat005c",.f.,.f.)' ,  0 , 4} }

If Pergunte("KFT002",.T.)
   ExecBlock("KFAT005D",.f.,.f.)
	
   aCampos1 := {}
   AADD(aCampos1,{"GCLIENTE","","Codigo"			,})
   AADD(aCampos1,{"GLOJA"   ,"","Loja"				,})
   AADD(aCampos1,{"GNOMECLI","","Nome do Cliente"	,})
   AADD(aCampos1,{"GPRODUTO","","Cod.Produto"		,})
   AADD(aCampos1,{"GDESCPRD","","Descricao"			,})
   AADD(aCampos1,{"GDATA"   ,"","Data"				,})
   AADD(aCampos1,{"GTIPO"   ,"","Tipo"				,})
   AADD(aCampos1,{"GCONSERV","","Conservadora"		,})
   AADD(aCampos1,{"GMOTIND" ,"","Motivo"			,})
   AADD(aCampos1,{"GRECOLHE","","Recolhido"			,})
	
   cmarca   := GetMark()
   linverte := .t.
   lgrade   := .f.
	
   MarkBrow("TMP",,"GQTDIND<GQTDTOT",aCampos1,@linverte,@cmarca)
	
   dbSelectArea("TMP")
   dbCloseArea()
	
   dbselectArea("SZ1")
   DbSetOrder(1)
EndIf

return(.t.)