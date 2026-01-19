#Include "RwMake.ch"
#include "TOPCONN.ch"
#INCLUDE "MSOLE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IPS015  ³ Autor ³ Paola                  ³ Data ³ 18.06.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo de comissoes                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ IPS015                                                     ³±±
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
user Function IPS015()

// Perguntas 1
//..             Grupo    Ordem    Perguntas  Variavel  Tipo Tam Dec  Variavel  GSC   F3    Def01 Def02 Def03 Def04 Def05
Private 	cPerg		:=PADR("IPS015",10)
Private aPerg       := {}
aAdd( aPerg , { "01", "Do Vendedor?             "   , "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"SA3", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "02", "Ate o Vendedor ?         "   , "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G" ,"SA3", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "03", "Da Data        ?         "   , "mv_ch3", "D",  8 , 0 ,"MV_PAR03","G" ,"   ", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "04", "Ate a Data     ?         "   , "mv_ch4", "D",  8 , 0 ,"MV_PAR04","G" ,"   ", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "05", "Data do Estorno?         "   , "mv_ch5", "D",  8 , 0 ,"MV_PAR05","G" ,"   ", "  ","  "," ","   ","    "} )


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

@ 096,042 TO 350,400 DIALOG oDlg TITLE "Calculo de Comissões"
@ 008,010 TO 090,170
@ 018,020 SAY "Cálculo das Comissões conforme data definida"
@ 030,020 SAY "nos parametros e metas estabelecidas para este periodo."
@ 095,015 BMPBUTTON TYPE 5 					   ACTION Pergunte(cPerg,.t.)
@ 095,045 BUTTON "Calcula"                     SIZE 50,13 ACTION fCalc(1)
@ 095,095 BUTTON "Estorno"                     SIZE 50,13 ACTION fEst(1)
@ 095,140 BMPBUTTON TYPE 2 ACTION Close(oDlg)
ACTIVATE MSDIALOG oDlg Centered

Return( NIL )

Static Function fCalc
Processa( {|| fCalca() }, "Processando", "Processando..." )
Return

Static Function fCalca()
//Cria arquivo de trabalho
CriArq()

cQuery:=""
DbselectArea("SCT") // Verifica tabela de metas
DbOrderNickName("DATAI") 
DbSeek(xFilial("SCT") + dtos(mv_par03))
Do While !EOF().and. dtos(Sct->ct_Datai)>=dtos(MV_PAR03) .and. dtos(Sct->ct_Data)<= dtos(MV_par04)
	If Sct->ct_Vend>= MV_par01 .and. Sct->ct_Vend <= Mv_par02
		_Meta   :=0 // Meta alcancada
		_PerComi:=0 // Percentual de comissao conforme a meta alcancada
		
		DbSelectArea("SD2")
		cQueryX := " SELECT *  FROM "+RetSqlName("SD2")+" SD2 "
		cQueryX += " INNER JOIN "+RetSqlName("SF2")+   " SF2 ON SF2.F2_DOC+SF2.F2_SERIE = SD2.D2_DOC+SD2.D2_SERIE "
		cQueryX += " WHERE SF2.F2_FILIAL = '" + xFilial("SF2") + "'"
		cQueryX += " AND (F2_EMISSAO >= '" + DTOS(MV_PAR03) + "' AND F2_EMISSAO <= '" + DTOS(MV_PAR04) + "')"
		cQueryX += " AND SD2.D_E_L_E_T_ <> '*' AND SF2.D_E_L_E_T_ <> '*'AND F2_VEND1= '"+SCT->CT_VEND+"' "
		cQueryX += " AND SD2.D2_COD= '" + SCT->CT_PRODUTO+ "'"
		cQueryX += " AND SF2.F2_TIPO= 'N'"
		cQueryX += " ORDER BY F2_FILIAL,F2_DOC,F2_VEND1"
		
		cQueryx:=ChangeQuery(cQueryx)
		
		TCQUERY cQueryx NEW ALIAS "TSF2"
		
		
		//Gravando dados do vendedor
		DbSelectArea("TSF2")
		Dbgotop()
		ProcRegua(RecCount())
		Do While !Eof()
			
			//Verificando regiao do cliente com a meta
			IncProc()
			DbSelectArea("SA1")
			DbSetorder(1)
			DbSeek(xFilial("SA1")+ TSF2->F2_CLIENTE+TSF2->F2_LOJA)
			
			If Sct->ct_regiao = Sa1->a1_regiao
				DbselectArea("C01")
				// grava dados de todos os itens das notas referentes ao vendedor na data estabelecida no parametros
				RecLock("C01",.T.)
				C01->D2_COD    :=TSF2->D2_COD
				C01->D2_EMISSAO:=stod(TSF2->D2_EMISSAO)
				C01->F2_VEND1  :=TSF2->F2_VEND1
				C01->D2_QUANT  :=TSF2->D2_QUANT
				C01->F2_DOC    :=TSF2->F2_DOC
				C01->F2_SERIE  :=TSF2->F2_SERIE
				C01->F2_CLIENTE:=TSF2->F2_CLIENTE
				C01->F2_LOJA   :=TSF2->F2_LOJA
				C01->F2_VALMERC:=TSF2->F2_VALMERC
				C01->D2_PEDIDO :=TSF2->D2_PEDIDO
				MsUnlock()
				
				// Grava dados acunulados dos vendedores , produtos, quantidade e valor
				DbSelectArea("C02")
				DBGotop()
				IF !DbSeek(TSF2->F2_VEND1+TSF2->F2_VEND2+TSF2->d2_COD+SCT->CT_REGIAO)
					RecLock("C02",.T.)
					C02->D2_COD    :=TSF2->D2_COD
					C02->F2_VEND1  :=TSF2->F2_VEND1
					C02->F2_VEND2  :=TSF2->F2_VEND2
					C02->D2_QUANT  :=TSF2->D2_QUANT
					C02->CT_REGIAO :=SCT->CT_REGIAO
					C02->F2_VALMERC:=TSF2->F2_VALMERC
					MsUnlock()
				Else
					RecLock("C02",.F.)
					C02->D2_QUANT  :=C02->D2_QUANT   + TSF2->D2_QUANT
					C02->F2_VALMERC:=C02->F2_VALMERC + TSF2->F2_VALMERC
					MsUnlock()
				Endif
			Endif
			dbSelectArea("TSF2")
			dbSkip()
		Enddo
		TSF2->(DbcloseArea())
		
		// Gravando e calculando o percentual das comissoes de acordo com a meta estabelecida
		DbSelectArea("C02")
		IF !eof("C02")
			CalcGrava()
		Endif
		
	Endif
	dbSelectArea("SCT")
	dbSkip()
Enddo

Fclose("\system\c01.dbf")
Fclose("\system\c02.dbf")
Fclose("\system\c01.cdx")
Fclose("\system\c02.cdx")

FERASE("\system\c01.dbf")
FERASE("\system\c02.dbf")
FERASE("\system\c01.cdx")
FERASE("\system\c02.cdx")


Return


Static Function CalcGrava

Private _TotBco:=0 // Base da comissao supervisor

DbSelectArea("C02")
DbSetOrder(1)

Do While !Eof()
	
	
	DbSelectArea("SCT") // tabela de metas
	RecLock("SCT",.F.)
	SCt->ct_QTDTOT:= C02->D2_QUANT
	SCt->ct_VALTOT:= C02->F2_VALMERC
	MsUnlock()
	
	// Verfica se neste periodo o vendedor esta afastado
	DbselectArea("SA3")
	DbSetOrder(1)
	DbSeek(xFilial("SA3")+ C02->F2_VEND1)
	
	
	
	//Calculo do percentual
	_Meta:= round((C02->D2_Quant * 100/Sct->ct_quant  ),2)
	
	
	DbSelectArea("ZZ5") // tabela de faixas para comparacao da meta alcancada
	DbGotop()
	//DbSetOrder(4)
	//DbSeek(xFilial("ZZ5") + C02->D2_COD)
	Do While !Eof()
		If _Meta >=ZZ5->ZZ5_FaixaI .and. _meta <= ZZ5->ZZ5_Faixaf
			_PerComi:=Zz5->zz5_percen
		Endif
	  DbSelectArea("ZZ5")
	  DbSkip()
	Enddo
	
	DbSelectArea("C02")
	If _PerComi> 0
		// Gravando comissoes do produto e regiao no arquivo de comissoes SE3
		DbSelectArea("C01")
		DbGotop()
		Do While !Eof()
			IF !(Sct->ct_DataI>= Sa3->a3_Dtafasi .and. sct->ct_Data<= Sa3->a3_Dtafasf)
				If Sa3->a3_comisao = "S"
					DbSelectArea("SE3")
					RecLock("SE3",.T.)
					Se3->e3_Filial   := Xfilial("SE3")
					Se3->e3_Vend     := C01->F2_VEND1
					Se3->e3_Num      := C01->F2_Doc
					Se3->e3_Emissao  := C01->D2_Emissao
					Se3->e3_Serie    := C01->F2_Serie
					Se3->e3_CodCli   := C01->F2_Cliente
					Se3->e3_Loja     := C01->F2_Loja
					Se3->e3_Base     := C01->F2_Valmerc
					Se3->e3_Porc     := _PerComi
					Se3->e3_comis     :=(C01->F2_Valmerc * _Percomi)/100
					Se3->e3_Prefixo  := C01->F2_Serie
					Se3->e3_Tipo     := "NF"
					Se3->e3_BaiEmi   := "E"
					Se3->e3_Pedido   := C01->D2_Pedido
					Se3->e3_Vencto   := Ddatabase
					Se3->e3_DtCalc   := Ddatabase
					MsUnlock()
				Endif
			Endif
			// Caso tenha supervisor
			If !empty(C02->F2_VEND2)
				_TotBCo+= Se3->e3_Base
				
			Endif
			
			DbSelectArea("C01")
			DbSkip()
		Enddo
   //	Else
//		Msgbox(Substr(cUsuario,7,13) + ", Não existe faixa cadastrada para este produto, na META atingida "+transform(_Meta, "@E999,999,999.99") +  Space(10) +C02->D2_cod ,"Informação","STOP")
	Endif
	
	//Gravando comissao do supervisor
	If !empty(_TotBCo)
		
		// Verfica a comissao do supervisor no cadastro do vendedor
		DbselectArea("SA3")
		DbSetOrder(1)
		DbSeek(xFilial("SA3")+ C02->F2_VEND2)
		IF !(Sct->ct_DataI>=Sa3->a3_Dtafasi .and. sct->ct_Data<=Sa3->a3_Dtafasf)
			If Sa3->a3_comisao = "S"
				DbSelectArea("SE3")
				RecLock("SE3",.T.)
				Se3->e3_Filial   := Xfilial("SE3")
				Se3->e3_Vend     := C02->F2_VEND2
				Se3->e3_Num      := Dtos(Ddatabase)  //+Substr(Ddatabase,4,2)+Substr(Ddatabase,6,2)
				Se3->e3_Emissao  := dDataBase
				Se3->e3_Base     := _TotBco
				Se3->e3_Porc     := Sa3->a3_comis
				Se3->e3_comis    := (_TotBco* Sa3->a3_Comis) / 100
				Se3->e3_Tipo     := "NF"
				Se3->e3_BaiEmi   := "E"
				Se3->e3_Vencto   := Ddatabase
				Se3->e3_DtCalc   := Ddatabase
				MsUnlock()
			Endif
		Endif
	Endif
	
	
	DbSelectArea("C02")
	DbSkip()
Enddo

Criarq()

Return

Static Function RelComi

oFont1 :=     TFont():New("Arial Black"      	  ,09,08,,.F.,,,,,.F.)
oFont2 :=     TFont():New("Arial Black"      	  ,09,10,,.T.,,,,,.F.)
oFont3 :=     TFont():New("Arial Black"		      ,09,16,,.T.,,,,,.F.)
oFont4 := 	  TFont():New("Arial Black"      	  ,09,12,,.T.,,,,,.F.)
oFont5 := 	  TFont():New("Arial Black"      	  ,09,18,,.T.,,,,,.F.)
oFont6 := 	  TFont():New("Arial Black"      	  ,09,06,,.T.,,,,,.F.)
oFont7 := 	  TFont():New("Arial Black"           ,09,07,,.T.,,,,,.F.)
oFont8 := 	  TFont():New("Arial Balck"           ,09,08,,.T.,,,,,.F.)
oFont9 := 	  TFont():New("Times New Roman"       ,09,14,,.T.,,,,,.F.)
oFont10 := 	  TFont():New("Times New Roman"       ,09,10,,.T.,,,,,.F.)
oPrn:=TMSPrinter():New()

oprn:startpage()
Return

Static Function CriArq()

// Arquivo de trabalho
aStru := {}//eSTRUTURA DO ARQUIVO TEXTO
aAdd(aStru,{"D2_COD     ","C",15,0})
aAdd(aStru,{"D2_QUANT   ","N",11,2})
aAdd(aStru,{"D2_EMISSAO ","D", 8,0})
aAdd(aStru,{"F2_VEND1   ","C", 6,0})
aAdd(aStru,{"F2_VEND2   ","C", 6,0})
aAdd(aStru,{"F2_DOC     ","C", 6,0})
aAdd(aStru,{"F2_SERIE   ","C", 3,0})
aAdd(aStru,{"F2_CLIENTE ","C", 6,0})
aAdd(aStru,{"F2_LOJA    ","C", 3,0})
aAdd(aStru,{"F2_VALMERC ","N", 17,2})
aAdd(aStru,{"D2_PEDIDO  ","C", 6,0})
aAdd(aStru,{"CT_REGIAO  ","C", 3,0})

//private cArq := Time()
cArq := "C01" //+ Substr(cArq,7,2) + Substr(cArq,4,2)
cInd := Carq
If Select("C01") <> 0
	C01->( DbCLoseArea() )
Endif
DbCreate(cArq,aStru)

Use &cArq exclusive alias C01 NEW
Index on F2_VEND1+D2_COD+ CT_REGIAO  to &cInd
Set Index to &cind

// Arquivo temporario com o quantidade e valor total por produto e vendedor

// Arquivo de trabalho
aStru := {}//eSTRUTURA DO ARQUIVO TEXTO
aAdd(aStru,{"D2_COD     ","C",15,0})
aAdd(aStru,{"D2_QUANT   ","N",11,2})
aAdd(aStru,{"F2_VEND1   ","C", 6,0})
aAdd(aStru,{"F2_VEND2   ","C", 6,0})
aAdd(aStru,{"CT_REGIAO  ","C", 3,0})
aAdd(aStru,{"F2_VALMERC ","N",17,2})
// cArq2 := Time()
cArq2 := "C02" //+ Substr(cArq,7,2) + Substr(cArq,4,2)
cInd2 := Carq2
If Select("C02") <> 0
	C02->( DbCLoseArea() )
Endif
DbCreate(cArq2,aStru)

Use &cArq2 exclusive alias C02 NEW
Index on F2_VEND1+F2_VEND2+D2_COD+CT_REGIAO to &cInd2
Set Index to &cind2
Return

Static Function fEst
Processa( {|| fEsta() }, "Processando", "Processando..." )
Return

Static Function fEsta()

// Deleta do SE3 todos os registros com o campo E3_VENCTO igual a data do parametro 5
DbSelectArea("SE3")
cQueryx:=""
cQueryX := " SELECT *  FROM "+RetSqlName("SE3")+" SE3 "
cQueryX += " WHERE SE3.E3_FILIAL = '" + xFilial("SE3") + "'"
cQueryX += " AND SE3.E3_DTCALC   = '" + DTOS(MV_PAR05)+ "' "
cQueryX += " AND SE3.D_E_L_E_T_ <> '*'AND SE3.E3_DATA = ''"
cQueryX += " ORDER BY E3_FILIAL,E3_PREFIXO,E3_NUM,E3_PARCELA,E3_SEQ,E3_VEND"

cQueryx:=ChangeQuery(cQueryx)
TCQUERY cQueryx NEW ALIAS "TSE3"
//Gravando dados do vendedor
DbSelectArea("TSE3")
Dbgotop()
ProcRegua(RecCount())
Do While !Eof()
	DbSelectArea("SE3")
	DbSetorder(1)
	IF DbSeek(TSE3->E3_FILIAL+TSE3->E3_PREFIXO+TSE3->E3_NUM+TSE3->E3_PARCELA+TSE3->E3_SEQ+TSE3->E3_VEND)
		RecLock("SE3",.F.)
		DbDelete()
		MsUnlock()
	Endif
	DbselectArea("TSE3")
	DbSkip()
Enddo
TSE3->(DbcloseArea())

// Zerando dados do arquivo de metas

DbselectArea("SCT") // Verifica tabela de metas
DbOrderNickName("DTCALC") // UA_FILIAL + UA_NUMSC5
DbSeek(xFilial("SCT") + DTOS(MV_PAR05))
Do While !Eof() .And. Dtos(Sct_ct_DtCalc) = Dtos(MV_PAR05)
	RecLock("SCT",.F.)
	Sct->ct_QtdTot:=0
	Sct->ct_Valtot:=0
	Sct->ct_DtCalc:=ctod("  /  /  ")
	MsUnlock()
	DbselectArea("SCT")
	DbSkip()
Enddo
Return


