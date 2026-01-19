#include "rwmake.ch"
#include "TOPCONN.ch"
/*
/===========================================================================\
|===========================================================================|
|/-----------+----------+-------+--------------------+------+--------------\|
|| Funcao    |IPS032    | Autor | Paola              | Data |  01/08/2007  ||
||-----------+----------+-------+--------------------+------+--------------||
|| Descricao | Relatorio metas de faturamento                              ||
||-----------+-------------------------------------------------------------||
|| Manutencao| Revisao 01 -                                                ||
||           |                                                             ||
||-----------+-------------------------------------------------------------||
|| Uso       | Especifico IPS                                              ||
|\-------------------------------------------------------------------------/|
|===========================================================================|
\===========================================================================/
*/

User Function IPS032()

Private Titulo, Tamanho, cDesc1, cDesc2, cDesc3, aReturn
Private aLinha, nLastKey, cString, wnRel, NomeProg
Private cBTxt, cBCont, Cabec1, Cabec2
Private lInicio, lImprimiu, m_pag, aPerg
Private cRegraDe, cRegraAte, cCliDe, cCliAte, cRegra
Private cCoPgtoDe, cCoPgtoAte, cFoPgtoDe, cFoPgtoAte, cTabDe, cTabAte

Titulo   := 'Relatorio Metas de comissão'
Tamanho  := "M"
Cdesc1   := OemToAnsi("Relatorio Metas de Comisão")
Cdesc2   := OemToAnsi("")
Cdesc3   := OemToAnsi("")
aReturn  := {"Zebrado",1,"Faturamento"  , 1 ,1, 1,"",1}
aLinha   := {1}
nLastKey := 0
cString  := "SD2"
wnrel    := "IPS032"
NomeProg := "IPS032"
aPerg    := {}
cGrupo   := PADR("IPS032",10)

//..             Grupo    Ordem    Perguntas  Variavel  Tipo Tam Dec  Variavel  GSC   F3    Def01 Def02 Def03 Def04 Def05

aAdd( aPerg , { "01", "Da Data da Meta?        " , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G" ,"", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "02", "Ate a Data da Meta?     " , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G" ,"", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "03", "Do Vendedor?            "   , "mv_ch3", "C",  6 , 0 ,"MV_PAR03","G" ,"SA3", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "04", "Ate o Vendedor?         "   , "mv_ch4", "C",  6 , 0 ,"MV_PAR04","G" ,"SA3", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "05", "Do Produto?             "   , "mv_ch5", "C",  15 , 0 ,"MV_PAR05","G" ,"SB1", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "06", "Ate o Produto?          "   , "mv_ch6", "C",  15 , 0 ,"MV_PAR06","G" ,"SB1", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "07", "Da Região?              "   , "mv_ch7", "C",  3  , 0 ,"MV_PAR07","G" ,"", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "08", "Ate a Região?           "   , "mv_ch8", "C",  3  , 0 ,"MV_PAR08","G" ,"", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "09", "Supervisor\Vendedor\Regiao\Municipio?    "   , "mv_ch9", "C",  1  , 0 ,"MV_PAR09","C" ,"", "Supervisor","Vendedor","Regiao","Municipio","    "} )
aAdd( aPerg , { "10", "Do Supervisor?          "   , "mv_cha", "C",  6  , 0 ,"MV_PAR10","G" ,"SA3", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "11", "Ate o Supervisor?       "   , "mv_chb", "C",  6  , 0 ,"MV_PAR11","G" ,"SA3", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "12", "Do Municipio?           "   , "mv_chc", "C",  30 , 0 ,"MV_PAR12","G" ,"   ", "  ","  "," ","   ","    "} )
aAdd( aPerg , { "13", "Ate o Municipio?        "   , "mv_chd", "C",  30 , 0 ,"MV_PAR13","G" ,"   ", "  ","  "," ","   ","    "} )


DbSelectArea("SX1"); DbSetOrder(1)
For nn := 1 to Len( aPerg )
	If !DbSeek(cGrupo + aPerg[nn,1] )
		RecLock("SX1",.T.)
		Replace ;
		X1_GRUPO   With cGrupo      , X1_ORDEM   With aPerg[nn,01],;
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
Pergunte(cGrupo,.f.)

wnrel     := SetPrint(cstring,wnrel,nomeProg,Titulo,cdesc1,cdesc2,cdesc3,.t.)
cbtxt     := 'Metas definidas x Metas alcandas'
cbcont    := 0
Cabec2    := ''
//XX     XXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXX - XXXXXXXXXXXXXXX XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXX
If MV_PAR09 = 1 .OR. MV_PAR09 = 2
	Cabec1    := '      Produto                           Região               Valor Total         Qtd.Realizada                Meta    '
Elseif MV_PAR09 = 3
	Cabec1    := '      Produto                           Vendedor             Valor Total         Qtd.Realizada                Meta    '
Else
	Cabec1    := '      Produto                           Municipio            Valor Total         Qtd.Realizada                Meta    '
Endif

*SubHead1 := 'Cod.Regra: XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX Cliente: XXXXXX-XX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
*Body           XXX     XXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXX - XXXXXXXXXXXXXXX XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXX
*SubTota1 := '---------------------------------------------------------------------------------------------------------------------------------
*             01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
*                       1         2         3         4         5         6         7         8         9        10        11        12        13       14        15        16        17        18        19        20        21        22

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

//If MV_PAR09 <> 1 
	RptStatus( { || St_RelA()},"Imprimindo metas de vendas...","Aguarde...")  // Por vendedor
//Else
 //	RptStatus( { || St_RelC()},"Imprimindo metas de vendas...","Aguarde...")  // Por Supervisor
//Endif

Return

Static Function St_RelA()

M_Pag      := 1
lInicio    := .t.

CriaArq() // Cria arquivo temporario


Processa( {|| St_RelB() }, "Processando Dados", "Processando..." )

Return

Static Function St_RelB()

DbSelectArea( 'SCT' ) // Cadastro de Regras
DbSetOrder( 1 )       //
DbSelectArea( 'SA1' ) // Tabela de Clientes
DbSetOrder( 1 )
DbSelectArea( 'SD2' ) // Itens da notas de saida
DbSetOrder( 1 )
DbSelectArea( 'SF2' ) // Cadastro de Produtos
DbSetOrder( 1 )       // B1_FILIAL + B1_COD

DbselectArea("SCT") // Verifica tabela de metas
//DbSetorder(4) 
DbOrderNickName("DATAI") 

DbSeek(xFilial("SCT") + Dtos(MV_PAR01))
Do While !EOF() .and. dtos(Sct->ct_Datai)>=dtos(MV_PAR01) .and. dtos(Sct->ct_Data)<= dtos(MV_par02)
	
	If Sct->ct_Vend>= MV_par03 .and. Sct->ct_Vend <= Mv_par04 // por vendedor
		
		If Sct->ct_PRODUTO>= MV_par05 .and. Sct->ct_Produto <= Mv_par06 // por produto
			
			If Sct->ct_REGIAO>= MV_par07 .and. Sct->ct_Regiao<= Mv_par08 // por REgiao
				
				DbSelectArea("SD2")
				cQueryX := " SELECT *  FROM "+RetSqlName("SD2")+" SD2 "
				cQueryX += " INNER JOIN "+RetSqlName("SF2")+   " SF2 ON SF2.F2_DOC+SF2.F2_SERIE = SD2.D2_DOC+SD2.D2_SERIE "
				cQueryX += " WHERE SF2.F2_FILIAL = '" + xFilial("SF2") + "'"
				cQueryX += " AND F2_EMISSAO >= '" + DTOS(MV_PAR01) + "' AND F2_EMISSAO <= '" + DTOS(MV_PAR02) + "'"
				cQueryX += " AND SD2.D_E_L_E_T_ <> '*' AND SF2.D_E_L_E_T_ <> '*'"
				cQueryX += " AND SD2.D2_COD= '" + SCT->CT_PRODUTO+ "' AND F2_VEND1= '"+SCT->CT_VEND+"' "
   				cQueryX += " AND F2_VEND2>= '"+MV_PAR10+"' AND F2_VEND2<= '"+MV_PAR11+"' "
				cQueryX += " AND SF2.F2_TIPO= 'N'"
				cQueryX += " ORDER BY F2_FILIAL,F2_DOC,F2_VEND1+ F2_VEND2"
				
				cQueryx:=ChangeQuery(cQueryx)
				
				TCQUERY cQueryx NEW ALIAS "TSE3"
				
				//Gravando dados do vendedor
				DbSelectArea("TSE3")
				Dbgotop()
				ProcRegua(RecCount())
				Do While !Eof()
					
					//Verificando regiao do cliente com a meta
					IncProc()
					DbSelectArea("SA1")
					DbSetorder(1)
					DbSeek(xFilial("SA1")+ TSE3->F2_CLIENTE+TSE3->F2_LOJA)
					
					If Sct->ct_regiao = Sa1->a1_regiao
						
						If Sa1->a1_Mun> mv_par12 .and. Sa1->a1_Mun< mv_par13
							
							
							//Grava dados acunulados dos vendedores , produtos, quantidade e valor
							DbSelectArea("C02")
							DBGotop()
							IF !DbSeek(TSE3->F2_VEND1+ TSE3->d2_COD+SCT->CT_REGIAO)
								RecLock("C02",.T.)
								C02->D2_COD    :=TSE3->D2_COD
								C02->F2_VEND1  :=TSE3->F2_VEND1
								C02->F2_VEND2  :=TSE3->F2_VEND2
								C02->D2_QUANT  :=TSE3->D2_QUANT
								C02->A1_MUN    :=SA1->A1_MUN
								C02->CT_REGIAO :=SCT->CT_REGIAO
								C02->F2_VALMERC:=TSE3->F2_VALMERC
								MsUnlock()
							Else
								RecLock("C02",.F.)
								C02->D2_QUANT  :=C02->D2_QUANT   + TSE3->D2_QUANT
								C02->F2_VALMERC:=C02->F2_VALMERC + TSE3->F2_VALMERC
								MsUnlock()
							Endif
						Endif
					Endif
					dbSelectArea("TSE3")
					dbSkip()
				Enddo
				TSE3->(DbcloseArea())
				// Gravando a meta do vendedor
				DbSelectArea("C02")
				DBGotop()
				IF DbSeek(SCT->CT_VEND+ SCT->CT_PRODUTO+SCT->CT_REGIAO)
					If Sct->ct_regiao = Sa1->a1_regiao
						
						If Sa1->a1_Mun> mv_par12 .and. Sa1->a1_Mun< mv_par13
							
							RecLock("C02",.F.)
							C02->CT_QUANT  +=SCT->CT_QUANT
							MsUnlock()
							
						Endif
					Endif
					
				Endif
			Endif
		Endif
	Endif
	dbSelectArea("SCT")
	dbSkip()
Enddo

ImpDados() // Imprimindo dados


Return



Static Function St_RelC() // dados por supervisor

M_Pag      := 1
lInicio    := .t.

CriaArq() // Cria arquivo temporario


Processa( {|| St_RelD() }, "Processando Dados", "Processando..." )

Return

Static Function St_RelD()

DbSelectArea( 'SCT' ) // Cadastro de Regras
DbSetOrder( 1 )       //
DbSelectArea( 'SA1' ) // Tabela de Clientes
DbSetOrder( 1 )
DbSelectArea( 'SD2' ) // Itens da notas de saida
DbSetOrder( 1 )
DbSelectArea( 'SF2' ) // Cadastro de Produtos
DbSetOrder( 1 )       // B1_FILIAL + B1_COD

DbselectArea("SCT") // Verifica tabela de metas
//DbSetorder(4)  
DbOrderNickName("DATAI") 
DbSeek(xFilial("SCT") + Dtos(MV_PAR01))
Do While !EOF() .and. dtos(Sct->ct_Datai)>=dtos(MV_PAR01) .and. dtos(Sct->ct_Data)<= dtos(MV_par02)
	
	If Sct->ct_Vend>= MV_par03 .and. Sct->ct_Vend <= Mv_par04 // por vendedor
		
		If Sct->ct_PRODUTO>= MV_par05 .and. Sct->ct_Produto <= Mv_par06 // por produto
			
			If Sct->ct_REGIAO>= MV_par07 .and. Sct->ct_Regiao<= Mv_par08 // por REgiao
				
				DbSelectArea("SD2")
				cQueryX := " SELECT *  FROM "+RetSqlName("SD2")+" SD2 "
				cQueryX += " INNER JOIN "+RetSqlName("SF2")+   " SF2 ON SF2.F2_DOC+SF2.F2_SERIE = SD2.D2_DOC+SD2.D2_SERIE "
				cQueryX += " WHERE SF2.F2_FILIAL = '" + xFilial("SF2") + "'"
				cQueryX += " AND F2_EMISSAO >= '" + DTOS(MV_PAR01) + "' AND F2_EMISSAO <= '" + DTOS(MV_PAR02) + "'"
				cQueryX += " AND SD2.D_E_L_E_T_ <> '*' AND SF2.D_E_L_E_T_ <> '*' AND F2_VEND1= '"+SCT->CT_VEND+"' "
				cQueryX += " AND F2_VEND2>= '"+MV_PAR10+"' AND F2_VEND2<= '"+MV_PAR11+"' "
				cQueryX += " AND SD2.D2_COD= '" + SCT->CT_PRODUTO+ "'"
				cQueryX += " AND SF2.F2_TIPO= 'N'"
				cQueryX += " ORDER BY F2_FILIAL,F2_VEND2,F2_VEND1,D2_COD"
				
				cQueryx:=ChangeQuery(cQueryx)
				
				TCQUERY cQueryx NEW ALIAS "TSE3"
				
				//Gravando dados do vendedor
				DbSelectArea("TSE3")
				Dbgotop()
				ProcRegua(RecCount())
				Do While !Eof()
					
					//Verificando regiao do cliente com a meta
					IncProc()
					DbSelectArea("SA1")
					DbSetorder(1)
					DbSeek(xFilial("SA1")+ TSE3->F2_CLIENTE+TSE3->F2_LOJA)
					
					If Sct->ct_regiao = Sa1->a1_regiao
						
						// Grava dados acunulados dos vendedores , produtos, quantidade e valor
						DbSelectArea("C02")
						DBGotop()
						IF !DbSeek(TSE3->F2_VEND1+ TSE3->F2_VEND2+TSE3->d2_COD+SCT->CT_REGIAO)
							RecLock("C02",.T.)
							C02->D2_COD    :=TSE3->D2_COD
							C02->F2_VEND1  :=TSE3->F2_VEND1
							C02->F2_VEND2  :=TSE3->F2_VEND2
							C02->D2_QUANT  :=TSE3->D2_QUANT
							//C02->CT_QUANT  :=SCT->CT_QUANT
							C02->CT_REGIAO :=SCT->CT_REGIAO
							C02->F2_VALMERC:=TSE3->F2_VALMERC
							MsUnlock()
						Else
							RecLock("C02",.F.)
							C02->D2_QUANT  :=C02->D2_QUANT   + TSE3->D2_QUANT
							C02->F2_VALMERC:=C02->F2_VALMERC + TSE3->F2_VALMERC
							MsUnlock()
						Endif
					Endif
					dbSelectArea("TSE3")
					dbSkip()
				Enddo
				TSE3->(DbcloseArea())
				// Gravando a meta do vendedor
				DbSelectArea("C02")
				DBGotop()
				IF DbSeek(SCT->CT_VEND+ SCT->CT_PRODUTO+SCT->CT_REGIAO)
					RecLock("C02",.F.)
					C02->CT_QUANT  +=SCT->CT_QUANT
					MsUnlock()
				Endif
			Endif
		Endif
	Endif
	dbSelectArea("SCT")
	dbSkip()
Enddo

ImpDados() // Imprimindo dados do supervisor


Return


Static Function CriaArq()
// Arquivo de trabalho
aStru := {}//eSTRUTURA DO ARQUIVO TEXTO
aAdd(aStru,{"D2_COD     ","C",15,0})
aAdd(aStru,{"D2_QUANT   ","N",11,2})
aAdd(aStru,{"F2_VEND1   ","C", 6,0})
aAdd(aStru,{"F2_VEND2   ","C", 6,0})
aAdd(aStru,{"CT_REGIAO  ","C", 3,0})
aAdd(aStru,{"F2_VALMERC ","N",17,2})
aAdd(aStru,{"CT_QUANT   ","N",12,2})
aAdd(aStru,{"A1_MUN     ","C",30,0})

//  cArq2 := Time()
cArq2 := "C02" //+ Substr(cArq,7,2) + Substr(cArq,4,2)
cInd2 := Carq2
If Select("C02") <> 0
	C02->( DbCLoseArea() )
Endif
DbCreate(cArq2,aStru)

Use &cArq2 exclusive alias C02 NEW

If MV_PAR09 = 3
	Index on CT_REGIAO+F2_VEND1+D2_COD to &cInd2
Elseif MV_PAR09 = 4
	Index on A1_MUN+F2_VEND1+D2_COD+CT_REGIAO to &cInd2
Elseif MV_PAR09 = 1
	Index on F2_VEND2+F2_VEND1+D2_COD+CT_REGIAO to &cInd2
Else
	Index on F2_VEND1+D2_COD+CT_REGIAO to &cInd2
Endif
Set Index to &cind2
Return




Static Function ImpDados

Processa( {|| ImpRel() }, "Imprimindo Dados", "Imprimindo..." )

Return


Static Function ImpRel()

_CodVen:= Space(6)
_NomVen:= Space(30)
_QtdMet:= 0
_QtdTot:= 0  // Total da meta do vendedor
_ValTot:= 0   // Total do valor
_CodSup:= Space(6)
_NomSup:= Space(30)
_QtdTotG:= 0  // Total gERAL da meta do vendedor
_ValTotG:= 0   // Total Geral do valor
_Regiao := Space(3)
_Mun	:= Space(30)

DbSelectArea("C02")
DbGotop()
DbSetOrder(1)
SetRegua( RecCount() )
Do While !Eof()
	
	// Verfica se vendedor
	DbselectArea("SA3")
	DbSetOrder(1)
	DbSeek(xFilial("SA3")+ C02->F2_VEND1)
	
	_codVen:= C02->f2_Vend1
	_NomVen:= Sa3->a3_Nome
	_QtdMet+= C02->ct_quant
	
	If Mv_par09 = 1
		// Verfica se vendedor
		DbselectArea("SA3")
		DbSetOrder(1)
		DbSeek(xFilial("SA3")+ C02->F2_VEND2)
		
		_codSup:= C02->f2_Vend2
		_NomSup:= Sa3->a3_Nome
	Endif
	
	// POR Regiao
	If Mv_par09 = 3
		_Regiao:= C02->CT_Regiao
	Endif
	
	If Mv_par09 = 4
		_Mun:= C02->A1_MUN
	Endif
	
	IncRegua()
	If lAbortPrint
		@Prow()+1,000 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	If Prow() >= 58 .or. M_Pag == 1
		Cabec(Titulo,Cabec1,Cabec2,nomeprog,"M",15)
		lInicio := .f.
	EndIf
	
	// Verfica o cadastro do produto
	DbselectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+ C02->D2_COD)
	
	
	@Prow()+1 ,005 PSAY  alltrim(C02->d2_COD) +"-"+ left(Sb1->b1_desc,20)
	If MV_PAR09 = 1 .OR. MV_PAR09 = 2 
		@Prow()   ,040 PSAY alltrim(C02->ct_regiao)
	Elseif Mv_par09 = 3
		@Prow()   ,040 PSAY left(_NomVen,15)
	Elseif Mv_par09 = 4
		@Prow()   ,040 PSAY left(_NomVen,15)+"-" + alltrim(C02->ct_regiao)
    Endif		
	
	@Prow()   ,055 PSAY C02->f2_valmerc Picture "@E 999,999,999.99"
	@Prow()   ,080 PSAY C02->d2_quant   Picture "@E 999,999.99"
	@Prow()   ,105 PSAY C02->ct_quant   Picture "@E 999,999.99"
	
	_QtdTot+=  C02->d2_quant
	_ValTot+=  C02->f2_Valmerc
	_QtdTotG+=_QtdTot
	_ValTotG+=_ValTot
	DbSelectArea( 'C02' )
	DbSkip()
	
	If _CodVen <> C02->F2_VEND1 .and. (MV_PAR09 =2 .OR. MV_PAR09 =1)
		
		@Prow()+2 ,005 PSAY "Vendedor: "  + _CodVen + "-" +left(_NomVen,50)
		@Prow()   ,055 PSAY  _ValTot Picture "@e 999,999,999.99"
		@Prow()   ,080 PSAY  _QtdTot Picture "@e 999,999.99"
		@Prow()   ,105 PSAY  _QtdMet picture "@e 999,999.99"
		
		@Prow()+2 ,005 PSAY Replicate("-",100)
	
		_QtdTot:=0
		_ValTot:=0
		_QtdMet:=0
		
	Endif
	
	If _CodSup <> C02->F2_VEND2 .and. MV_PAR09 = 1 // POR Supervisor
		@Prow()+2 ,005 PSAY "Supervisor:"  + _CodSup + "-" +left(_NomSup,50)
		@Prow()   ,055 PSAY _ValTotG   Picture "@e 999,999.99"
		@Prow()   ,080 PSAY _QtdTotG   Picture "@e 999,999.99"
		@Prow()+2 ,005 PSAY Replicate("*",100)
		_QtdTot:=0
		_ValTot:=0
		_QtdMet:=0
		_QtdTotG:=0
		_ValTotG:=0
		
	Endif
	
	If MV_PAR09 = 3 .and. C02->ct_regiao<> _Regiao //Por regiao
		@Prow()+2 ,005 PSAY "Total da Região:"  + _Regiao 
		@Prow()   ,055 PSAY _ValTotG picture "@e 999,999.99"
		@Prow()   ,080 PSAY _QtdTotG picture "@e 999,999.99"
		@Prow()+2 ,005 PSAY Replicate("*",100)
		_QtdTot:=0
		_ValTot:=0
		_QtdMet:=0
		_QtdTotG:=0
		_ValTotG:=0
		
	Endif
	
	If MV_PAR09 = 4 .and. alltrim(C02->a1_mun) <> alltrim(_Mun)//Por Municipo
		@Prow()+2 ,005 PSAY "Total do Municipio:"  + _Mun 
		@Prow()   ,055 PSAY _ValTotG   picture "@e 999,999.99"
		@Prow()   ,080 PSAY _QtdTotG  picture "@e 999,999.99"
		@Prow()+2 ,005 PSAY Replicate("*",100)
		_QtdTot:=0
		_ValTot:=0
		_QtdMet:=0
		_QtdTotG:=0
		_ValTotG:=0
		
	Endif
	
	
EndDo

If lImprimiu
	roda(cbcont,cbtxt,"M")
EndIf

If aReturn[5] == 1
	dbCommitAll()
	Set Printer To
	OurSpool(wnrel)
Endif

Ms_Flush()

Fclose("\system\c01.DBF")
Fclose("\system\c02.DBF")
Fclose("\system\c01.cdx")
Fclose("\system\c02.cdx")

FERASE("\system\c01.DBF")
FERASE("\system\c02.DBF")
FERASE("\system\c01.cdx")
FERASE("\system\c02.cdx")
                         

Return

