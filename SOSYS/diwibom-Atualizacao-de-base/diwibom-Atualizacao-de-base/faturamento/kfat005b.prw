#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

User Function KFAT005B()        // incluido pelo assistente de conversao do AP5 IDE em 24/05/01

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT005b ³ Autor ³ Silvio Cazela         ³ Data ³ 08.02.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Estorno de Liberacoes de Indenizacoes                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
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


If MV_PAR02==1   // mostra indenizacao liberadas
	Help(" ",1,"INDNOLIB",,"Indenizacao Nao Liberada",3,1)
	SYSREFRESH()  //ObjectMethod(aRotina,"Refresh()")
	Return(.t.)
EndIf

DbSelectArea("SZ1")
DbGoTo(TMP->GREGTO)
DbSelectArea("SZ5")
xChv      := (xFilial("SZ1")+SZ1->Z1_CLIENTE+SZ1->Z1_LOJA+dtos(SZ1->Z1_DATA)+SZ1->Z1_TIPO+SZ1->Z1_CONSERV)
cArq 		 := CriaTrab(NIL,.f.)
cCondicao := "(xFilial()+Z5_CLIENTE+Z5_LOJA+dtos(Z5_DATA)+Z5_TIPO+Z5_CONSERV) == '"+xChv+"'"
cChaveInd := "Z5_FILIAL+Z5_CLIENTE+Z5_LOJA+dtos(Z5_DATA)+Z5_TIPO+Z5_CONSERV+Z5_Produto"
IndRegua("SZ5",cArq,cChaveInd,,cCondicao,"Selecionando Registros...")
DbGoTop()

If ( RecCount() > 0 ) 
	@ 200,001 TO 500,630 DIALOG oDlg2 TITLE "Estorno de Indenizacoes"
	@ 006,005 TO 080,315 BROWSE "SZ5" MARK "Z5_OK"

	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+SZ5->Z5_Cliente+SZ5->Z5_Loja)

	DbSelectArea("SX5")
	DbSeek(xFilial("SX5")+"Z1"+SZ5->Z5_Tipo)
	xTp:=X5_Descri
	DbSeek(xFilial("SX5")+"Z3"+SZ5->Z5_Conserv)
	xCs:=X5_Descri

	DbSelectArea("SZ5")
	_cCliente := trim(SZ5->Z5_Cliente+"/"+SZ5->Z5_Loja)
	_cNomCli  := trim(SZ1->Z1_NomeCli)
	_cTipo    := Trim(Sz5->Z5_Tipo+" - "+xTp)
	_cConserv := Trim(SZ5->Z5_Conserv+" - "+xCs)
	
	@ 090,010 Say "Pedido "
	@ 090,055 Get SZ1->Z1_PEDIDO when .F.
	@ 090,140 SAY "Data "
	@ 090,170 Get SZ1->Z1_Data Picture "@D"  size 30,50 when .F.
	@ 100,010 SAY "Cliente "
	@ 100,055 GET _cCliente size 30,50 when .F.
	@ 100,100 GET _cNomCli  when .F.
	@ 110,010 SAY "Tipo "
	@ 110,055 Get _cTipo size 120,50 when .F.
	@ 120,010 SAY "Conservadora "
	@ 120,055 Get _cConserv size 100,50 when .F.
	@ 120,215 BUTTON "_Ok"        SIZE 040,015 ACTION fecha()
	@ 120,265 BUTTON "_Cancela"	SIZE 040,015 ACTION fecha2()
	ACTIVATE DIALOG oDlg2 CENTERED

Else

	Help(" ",1,"ITEMNOLIB",,"Registros nao liberado",3,1)
    //Execute(fecha2())

Endif

//----------------------------------------------------------------------------
Static Function fecha
//----------------------------------------------------------------------------
dbgotop()
While ( !eof() )
	If ( Marked("Z5_OK") ) 
		_cZ5DOC := CriaVar("Z5_DOC")
		If SZ5->Z5_DOC  == _cZ5DOC
			cCx:=SZ5->Z5_FILIAL+SZ5->Z5_CLIENTE+SZ5->Z5_LOJA+dtos(SZ5->Z5_DATA)+SZ5->Z5_TIPO+SZ5->Z5_CONSERV+SZ5->Z5_Produto
			nQt:=SZ5->Z5_QtdInd
			RecLock("SZ5",.f.)
			Delete
			MsUnLock()
			WriteSX2("SZ5")
			DbSelectArea("SZ1")
			If DbSeek(cCx)
				RecLock("SZ1",.f.)
				Replace Z1_QtdLib with Z1_QtdLib-nQt
				MsUnLock()
			Endif
			DbSelectArea("SZ5")
		Else
			MsgAlert(trim(SZ5->Z5_DescPrd)+chr(13)+str(SZ5->Z5_QtdInd,10,2)+"-"+dtoc(SZ5->z5_dataind)+")"+chr(13)+" Este Item Ja Possui Documento de Indenizacao "+SZ5->Z5_DOC+chr(13)+"Nao Pode Ser Estornado")
      Endif
	EndIf
	dbskip()
End
set filter to
DbSelectArea("SZ1")
Close(oDlg2)
return .t.

//----------------------------------------------------------------------------
Static Function fecha2
//----------------------------------------------------------------------------
set filter to
DbSelectArea("SZ1")
Close(oDlg2)
return .t.
