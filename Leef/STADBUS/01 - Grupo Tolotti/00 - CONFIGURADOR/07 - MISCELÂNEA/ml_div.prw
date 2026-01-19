#INCLUDE "MNTR260.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE _nVERSAO 05 //Versao do fonte

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTR260  ³ Autor ³ Deivys Joenck         ³ Data ³ 25/09/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Despesas com Manutencoes                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*/{Protheus.doc} MNTR260
Relatorio de Despesas com Manutencoes   
@author Stadtbus
@since 25/09/01
@version 1.0
/*/User Function MNTR260()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guarda conteudo e declara variaveis padroes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

Local WNREL      := "MNTR260"
Local LIMITE     := 132 
Local cDESC1     := STR0001 //"Relatorio de Despesas com Manutencoes. Este relatorio"
Local cDESC2     := STR0002 //"Este programa seleciona por default OS finalizadas e as"
Local cDESC3     := STR0003 //"em aberto conforme parametro selecionado."
Local cSTRING    := "ST9"

Private NOMEPROG := "MNTR260"
Private TAMANHO  := "M"
Private aRETURN  := {STR0004,1,STR0005,1,2,1,"",1}    //"Zebrado"###"Administracao"
Private TITULO   := STR0006 //"Relatorio de Despesas com Manutencoes."
Private nTIPO    := 0
Private nLASTKEY := 0
Private vVETHORAS := {}
Private CABEC1, CABEC2
Private nSizeFil  := If(FindFunction("FWSizeFilial"),FwSizeFilial(),Len(ST9->ST9_FILIAL))  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01  // De  Filial                                      ³
//³ mv_par02  // Ate  Filial                                     ³
//³ mv_par03  // De  Centro de Custo                             ³
//³ mv_par04  // Ate Centro de Custo                             ³
//³ mv_par05  // De  Centro de Trabalho                          ³
//³ mv_par06  // Ate Centro de Trabalho                          ³
//³ mv_par07  // De  Familia                                     ³
//³ mv_par08  // Ate Familia                                     ³
//³ mv_par09  // De  Data                                        ³
//³ mv_par10  // Ate Data                                        ³
//³ mv_par11  // Tipo de Relatorio                               ³
//³ mv_par12  // Considerar Estrutura                            ³
//³ mv_par13  // Tipo de Custo (1= Medio, 2 = Standard           ³
//³ mv_par14  // Considera OS (liberada/pendente/aberta/finaliz.)³
//³ mv_par15  // Considera Data (Da O.S\Do Insumo)               ³
//| mv_par16  // Imprimir Localizacao ?  Sim/Nao                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cPERG := "MNT26R" 
dbSelectArea("SX1")
If !dbSeek("MNT26R"+Space(4)+"12")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT26R"
   SX1->X1_ORDEM   := "12"
   SX1->X1_PERGUNT := "Considera OS  ?"
   SX1->X1_PERSPA  := "¿Considera OS  ?"
   SX1->X1_PERENG  := "Consider OS  ?"
   SX1->X1_VARIAVL := "MV_CHC"
   SX1->X1_TIPO    := "N"
   SX1->X1_TAMANHO := 01
   SX1->X1_VALID   := "naovazio()"
   SX1->X1_GSC     := "C"
   SX1->X1_PRESEL  := 4
   SX1->X1_DEF01   := "Liberada"
   SX1->X1_DEFSPA1 := "Aprobada"
   SX1->X1_DEFENG1 := "Released"
   SX1->X1_DEF02   := "Pendente"
   SX1->X1_DEFSPA2 := "Pendiente"
   SX1->X1_DEFENG2 := "Pending"
   SX1->X1_DEF03   := "Aberta"
   SX1->X1_DEFSPA3 := "Abierta"
   SX1->X1_DEFENG3 := "Open"
   SX1->X1_DEF04   := "Finalizada"
   SX1->X1_DEFSPA4 := "Finalizada"
   SX1->X1_DEFENG4 := "Finished"
   SX1->X1_VAR01   := "MV_PAR12"
   SX1->X1_PYME    := "N"
   MsUnLock("SX1")
EndIf
If !dbSeek("MNT26R"+Space(4)+"13")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNT26R"
   SX1->X1_ORDEM   := "13"
   SX1->X1_PERGUNT := "Considera Data ?"
   SX1->X1_PERSPA  := "¿Considera Fecha  ?"
   SX1->X1_PERENG  := "Consider Date  ?"
   SX1->X1_VARIAVL := "MV_CHD"
   SX1->X1_TIPO    := "N"
   SX1->X1_TAMANHO := 01 
   SX1->X1_PRESEL  := 1
   SX1->X1_GSC     := "C"
   SX1->X1_VALID   := "naovazio()"
   SX1->X1_PRESEL  := 1
   SX1->X1_DEF01   := "Da O.S"
   SX1->X1_DEFSPA1 := "De la O.S."
   SX1->X1_DEFENG1 := "From O.S."
   SX1->X1_DEF02   := "Do Insumo"
   SX1->X1_DEFSPA2 := "Del Insumo"
   SX1->X1_DEFENG2 := "From Input"
   SX1->X1_VAR01   := "MV_PAR13"
   SX1->X1_PYME    := "N"
   MsUnLock("SX1")
EndIf

//Se não existir, cria o De/Até Filial
dbSelectArea("SX1")
dbSetOrder(1)
If dbSeek("MNT26R"+Space(4)+"01") .And. SX1->X1_PERGUNT <> "De Filial ?"
	If NGSX1ORDEM("01",2,cPERG)
		RecLock("SX1",.T.)
			SX1->X1_GRUPO   := cPERG
			SX1->X1_ORDEM   := "01"
			SX1->X1_PERGUNT := "De Filial ?"
			SX1->X1_PERSPA  := "¿De Sucursal ?"
			SX1->X1_PERENG  := "From Branch ?"
			SX1->X1_TAMANHO := nSizeFil
			SX1->X1_VARIAVL := "MV_CH1"
			SX1->X1_TIPO    := "C"
			SX1->X1_CNT01   := cFilAnt
			SX1->X1_VALID   := "NGFILIAL(1,mv_par01)"
			SX1->X1_GSC     := "G"
			SX1->X1_PRESEL  := 0
			SX1->X1_VAR01   := "mv_par01"
			SX1->X1_PYME    := "N"
			SX1->X1_F3      := "XM0"
			SX1->X1_HELP    := "MNT26R15"
			SX1->X1_GRPSXG := "033"
	   MsUnLock("SX1")
	EndIf
EndIf
If !dbSeek("MNT26R"+Space(4)+"02")
   RecLock("SX1",.T.)
	   SX1->X1_GRUPO   := cPERG
	   SX1->X1_ORDEM   := "02"
	   SX1->X1_PERGUNT := "Ate Filial ?"
	   SX1->X1_PERSPA  := "¿A Sucursal ?"
	   SX1->X1_PERENG  := "To Branch ?"
	   SX1->X1_TAMANHO := nSizeFil
	   SX1->X1_VARIAVL := "MV_CH2"
	   SX1->X1_TIPO    := "C"
	   SX1->X1_CNT01   := cFilAnt
	   SX1->X1_GSC     := "G"
	   SX1->X1_VALID   := "NGFILIAL(2,mv_par01,mv_par02)"
	   SX1->X1_PRESEL  := 0
	   SX1->X1_VAR01   := "mv_par02"
	   SX1->X1_PYME    := "N"
	   SX1->X1_F3      := "XM0"
	   SX1->X1_HELP    := "MNT26R16"
	   SX1->X1_GRPSXG := "033"
   MsUnLock("SX1")
EndIf

If dbSeek("MNT26R"+Space(4)+"14") .And. SX1->X1_DEF03 <> "Aberta"
	RecLock("SX1",.F.)
	SX1->X1_DEF03   := "Aberta"
	SX1->X1_DEFSPA3 := "Abierta"
	SX1->X1_DEFENG3 := "Open"
	SX1->X1_DEF04   := "Finalizada"
	SX1->X1_DEFSPA4 := "Finalizada"
	SX1->X1_DEFENG4 := "Finished"
	SX1->(MsUnLock())
EndIf

NgHelp( '.' + cPerg + "15" + '.' + Space( Len( SX1->X1_GRUPO ) - ( Len( cPerg ) + 2 ) ) , STR0035, .T. ) //"Informe a partir de qual Filial devem ser impressos os bens no relatório. Pressione a tecla [F3] para selecionar uma Filial, ou deixe em branco para selecionar a partir da primeira disponivel."
NgHelp( '.' + cPerg + "16" + '.' + Space( Len( SX1->X1_GRUPO ) - ( Len( cPerg ) + 2 ) ) , STR0036, .T. ) //"Informe até qual Filial devem ser impressos os bens. Pressione a tecla [F3] para selecionar uma Filial, ou Replique Z neste campo para considerar até a ultima filial."

MNTR260PER() // Cria perguntas novas

Pergunte(cPERG,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WNREL:=SetPrint(cSTRING,WNREL,cPERG,TITULO,cDESC1,cDESC2,cDESC3,.F.,"")
If nLASTKEY = 27
   Set Filter To
   DbSelectArea("ST9")
   NGRETURNPRM(aNGBEGINPRM)
   Return
EndIf     
SetDefault(aRETURN,cSTRING)
RptStatus({|lEND| MNTR260IMP(@lEND,WNREL,TITULO,TAMANHO)},TITULO)   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna conteudo de variaveis padroes       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNTR260IMP³ Autor ³ Deivys Joenck         ³ Data ³ 25/09/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Relat¢rio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTR260                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNTR260IMP(lEND,WNREL,TITULO,TAMANHO)

Local cRODATXT := ""
Local nCNTIMPR := 0, i,nCONTFA,nCONTCE,nCONTCU,nTOTFAMPROD
Local TOTALPROD,TOTALESPE,TOTALTERC,TOTALMDOB,TOTALFERR,nTOTTER,nTOTMAO
Local nTOTPROD,nTOTCTER,nTOTCPROD,nTOTCMAO,nTOTALCC,nTOTCUSTER,nTOTCUSMAO
Local nTOTCUSPROD,nTOTCENTER,nTOTCENMAO,nTOTCENPROD,nTOTFAMTER,nTOTFAMMAO
Local nCont, cFilSTC := "", cFilSTT := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private li := 80 ,m_pag := 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se deve comprimir ou nao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTIPO  := IIF(aRETURN[4]==1,15,18)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os Cabecalhos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MV_PAR11 == 1
   CABEC1 := STR0008 //"C.Custo   Descricao                  Terceiros    Mao de Obra       Produtos            TOTAL"
   CABEC2 := " "
   /*
             1         2         3         4         5         6         7         8         9         10
   012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234
    ********************************************************************************************************
    C.Custo              Descricao                  Terceiros    Mao de Obra       Produtos            TOTAL
    ********************************************************************************************************
    xxxxxxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxx  99.999.999,99  99.999.999,99  99.999.999,99   999.999.999,99
    xxxxxxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxx  99.999.999,99  99.999.999,99  99.999.999,99   999.999.999,99
    xxxxxxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxx  99.999.999,99  99.999.999,99  99.999.999,99   999.999.999,99
    xxxxxxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxx  99.999.999,99  99.999.999,99  99.999.999,99   999.999.999,99
                                                -------------  -------------  -------------   --------------
                             TOTAL GERAL       999.999.999,99 999.999.999,99 999.999.999,99 9.999.999.999,99
   */              
EndIf

If MV_PAR11 == 2
   CABEC1 := STR0012 //"         Bem              Descricao                           Terceiros    Mao de Obra       Produtos            TOTAL"
   CABEC2 := " "
   /*/ 
             1         2         3         4         5         6         7         8         9         10        11        12        13
   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890 
    ***********************************************************************************************************************************
             Bem              Descricao                           Terceiros    Mao de Obra       Produtos            TOTAL
    ***********************************************************************************************************************************
    Centro de Custo.....: xxxxxxxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx     
    Centro de Trabalho..: xxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx 
    Familia.............: xxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx 
         xxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx      99.999.999,99  99.999.999,99  99.999.999,99   999.999.999,99
             						Localização: xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
             						
             xxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  99.999.999,99  99.999.999,99  99.999.999,99   999.999.999,99
             xxxxxxxxxxxxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  99.999.999,99  99.999.999,99  99.999.999,99   999.999.999,99
                                                              -------------  -------------  -------------   --------------
                                 TOTAL DA FAMILIA...........:999.999.999,99 999.999.999,99 999.999.999,99 9.999.999.999,99
           
                                 TOTAL DO CENTRO DE TRABALHO:999.999.999,99 999.999.999,99 999.999.999,99 9.999.999.999,99
             
                                 TOTAL DO CENTRO DE CUSTO...:999.999.999,99 999.999.999,99 999.999.999,99 9.999.999.999,99
   
                                 TOTAL DO GERAL.............:999.999.999,99 999.999.999,99 999.999.999,99 9.999.999.999,99
   */                           
EndIf

aDBF := {{"CCUSTO"  ,"C",Len(STJ->TJ_CCUSTO),0},;
         {"CENTRAB" ,"C",06,0},;
         {"FAMILIA" ,"C",06,0},;
         {"CODBEM"  ,"C",16,0},;
         {"NOME"    ,"C",40,0},;
         {"TERCEI"  ,"N",12,2},;
         {"MAODEO"  ,"N",12,2},;
         {"PRODUTO" ,"N",12,2}}

cARQ1 := CriaTrab(aDBF)
dbUseArea(.T.,,cARQ1,"TRB",.f.)  
cIndR260 := CriaTrab(Nil, .F.)

IndRegua("TRB",cIndR260,"CCUSTO+CENTRAB+FAMILIA+CODBEM",,,STR0017) //"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cIndR260 + OrdBagExt()) 

vVetOS		:= {}

//Query referente a STJ
cAliasQry	:= GetNextAlias()

cQuery	:= "SELECT ST9.T9_CODFAMI, ST9.T9_CODBEM, ST9.T9_NOME, STJ.TJ_FILIAL, "
cQuery	+= "STJ.TJ_ORDEM, STJ.TJ_TIPOOS, STJ.TJ_PLANO, STJ.TJ_SITUACA, STJ.TJ_TERMINO, "
cQuery	+= "STJ.TJ_DTMRINI, STJ.TJ_DTMPINI, STJ.TJ_CCUSTO, STJ.TJ_CENTRAB  FROM " + RetSqlName("ST9") + " ST9 "
cQuery	+= " INNER JOIN " + RetSqlName("STJ") + " STJ "
cQuery	+= " ON STJ.TJ_CODBEM = ST9.T9_CODBEM "
cQuery	+= " WHERE "
cQuery	+= " STJ.TJ_FILIAL >= '" + MV_PAR01 + "' AND STJ.TJ_FILIAL <= '" + MV_PAR02 + "' "
cQuery	+= " AND STJ.TJ_CCUSTO >= '" + MV_PAR03 + "' AND STJ.TJ_CCUSTO <= '" + MV_PAR04 + "' "
cQuery	+= " AND STJ.TJ_CENTRAB >= '" + MV_PAR05 + "' AND STJ.TJ_CENTRAB <= '" + MV_PAR06 + "' "
cQuery	+= " AND STJ.D_E_L_E_T_ <> '*' "
cQuery	+= " AND ST9.D_E_L_E_T_ <> '*' "
cQuery	:= ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY( , , cQuery ), cAliasQry, .F., .T. )

DbSelectArea(cAliasQry)
SetRegua(LastRec())

While !Eof()
	
	IncRegua()
	
	aRet := {}
	
	cFilSTC := IIF(NGSX2MODO("ST9") == NGSX2MODO("STC"),(cAliasQry)->TJ_Filial,xFilial("STC"))
	cFilSTT := IIF(NGSX2MODO("ST9") == NGSX2MODO("STT"),(cAliasQry)->TJ_Filial,xFilial("STT"))
	
	If mv_par12 = 1
		lpai := .t.
		aRet := NGBEM260((cAliasQry)->T9_CODBEM,MV_PAR09,MV_PAR10)
		If Len(aRet) = 1
			DbSelectArea("STC")
			DbSetOrder(03)
			If DbSeek(cFilSTC+aRet[1][1])
				DbSelectArea(cAliasQry)
				DbSkip()
				Loop
			EndIf
		EndIf
	Else
		AAdd(aRet,{(cAliasQry)->T9_CODBEM," ",MV_PAR09,MV_PAR10,0,0})
	EndIf  
	
	For i := 1 To Len(aRet)
		
		DbSelectArea("STJ")
		DbSetOrder(02) 
		DbSeek( (cAliasQry)->TJ_FILIAL + "B" + aRet[i][1] )
		While !Eof()
			IncRegua()
			If Ascan(vVetOS,STS->TS_ORDEM) = 0
				If !NGTRCSTJOS(dtos(MV_PAR09),dtos(MV_PAR10),MV_PAR14,MV_PAR15,(cAliasQry)->TJ_SITUACA,;
						(cAliasQry)->TJ_TERMINO,(cAliasQry)->TJ_DTMRINI,(cAliasQry)->TJ_DTMPINI)
					DbSelectArea(cAliasQry)
					DbSkip()
					Loop
				EndIf
				
				AAdd(vVetOS,{(cAliasQry)->TJ_ORDEM})
				Store 0.00 To TOTALPROD,TOTALESPE,TOTALTERC,TOTALMDOB,TOTALFERR
				
				DbSelectArea("STL")
				DbSetOrder(01) 
				If DbSeek((cAliasQry)->TJ_FILIAL+(cAliasQry)->TJ_ORDEM+(cAliasQry)->TJ_PLANO)
					While !Eof() .And. STL->TL_FILIAL == (cAliasQry)->TJ_FILIAL .And.;
							STL->TL_ORDEM == (cAliasQry)->TJ_ORDEM .And. STL->TL_PLANO == (cAliasQry)->TJ_PLANO
						
						If STL->TL_SEQRELA <> "0  "
							
							If !NGTRDTINSU(MV_PAR15,MV_PAR09,MV_PAR10,STL->TL_DTINICI)
								dbSkip()
								Loop
							Endif
							
							vVETHORAS := NGTQUATINS(STL->TL_CODIGO,STL->TL_TIPOREG,STL->TL_USACALE,;
														STL->TL_QUANTID,STL->TL_TIPOHOR,STL->TL_DTINICI,;
														STL->TL_HOINICI,STL->TL_DTFIM,STL->TL_HOFIM,STL->TL_UNIDADE)
							nQTDHORAS := vVETHORAS[1]
							
							If MV_PAR13 = 2 //STANDARD 
								aVETCUST := NGCUSTSTAN(STL->TL_CODIGO,STL->TL_TIPOREG, , , , (cAliasQry)->TJ_FILIAL)
								nCUSTO   := aVETCUST[1] //Custo standard 
								If STL->TL_TIPOREG == "F"
									nCUSTO   := nCUSTO * nQTDHORAS * STL->TL_QUANREC
								Else
									nCUSTO   := nCUSTO * nQTDHORAS
								EndIf
							Else
								nCUSTO   := STL->TL_CUSTO
							EndIf
							
							If STL->TL_TIPOREG = "P" 
								TOTALPROD += nCUSTO
							ElseIf STL->TL_TIPOREG = "F" 
								TOTALFERR += nCUSTO
							ElseIf STL->TL_TIPOREG = "E" 
								TOTALESPE += nCUSTO
							ElseIf STL->TL_TIPOREG = "T" 
								TOTALTERC += nCUSTO
							Else 
								TOTALMDOB += nCUSTO
							EndIf
						EndIf   
						DbSelectArea("STL")
						DbSkip()    
					End                                                                            
					DbSelectArea("TRB")
					If !DbSeek((cAliasQry)->TJ_CCUSTO+(cAliasQry)->TJ_CENTRAB+(cAliasQry)->T9_CODFAMI+(cAliasQry)->T9_CODBEM)
						TRB->(DbAppend())
						TRB->CCUSTO  := (cAliasQry)->TJ_CCUSTO
						TRB->CENTRAB := (cAliasQry)->TJ_CENTRAB
						TRB->FAMILIA := (cAliasQry)->T9_CODFAMI
						TRB->CODBEM  := (cAliasQry)->T9_CODBEM
						TRB->NOME    := (cAliasQry)->T9_NOME
					EndIf
					TRB->TERCEI  += TOTALTERC
					TRB->MAODEO  += TOTALMDOB+TOTALESPE+TOTALFERR
					TRB->PRODUTO += TOTALPROD
				EndIf
			EndIf
			
			DbSelectArea(cAliasQry)
			DbSkip()
		End
	Next i
	DbSelectArea(cAliasQry)
	DbSkip()
End

(cAliasQry)->(dbCloseArea())


//Query referente a STS
cAliQrySTS	:= GetNextAlias()

cQuerySTS	:= "SELECT ST9.T9_CODFAMI, ST9.T9_CODBEM, ST9.T9_NOME, STS.TS_FILIAL, "
cQuerySTS	+= "STS.TS_ORDEM, STS.TS_TIPOOS, STS.TS_PLANO, STS.TS_SITUACA, STS.TS_TERMINO, "
cQuerySTS	+= "STS.TS_DTMRINI, STS.TS_DTMPINI, STS.TS_CCUSTO, STS.TS_CENTRAB  FROM " + RetSqlName("ST9") + " ST9 "
cQuerySTS	+= " INNER JOIN " + RetSqlName("STS") + " STS "
cQuerySTS	+= " ON STS.TS_CODBEM = ST9.T9_CODBEM "
cQuerySTS	+= " WHERE "
cQuerySTS	+= " STS.TS_FILIAL >= '" + MV_PAR01 + "' AND STS.TS_FILIAL <= '" + MV_PAR02 + "' "
cQuerySTS	+= " AND STS.TS_CCUSTO >= '" + MV_PAR03 + "' AND STS.TS_CCUSTO <= '" + MV_PAR04 + "' "
cQuerySTS	+= " AND STS.TS_CENTRAB >= '" + MV_PAR05 + "' AND STS.TS_CENTRAB <= '" + MV_PAR06 + "' "
cQuerySTS	+= " AND STS.D_E_L_E_T_ <> '*' "
cQuerySTS	+= " AND ST9.D_E_L_E_T_ <> '*' "
cQuerySTS	:= ChangeQuery(cQuerySTS)
dbUseArea( .T., "TOPCONN", TCGENQRY( , , cQuerySTS ), cAliQrySTS, .F., .T. )

DbSelectArea(cAliQrySTS)
SetRegua(LastRec())

While !Eof()
	
	IncRegua()
	
	aRet := {}
	
	cFilSTC := IIF(NGSX2MODO("ST9") == NGSX2MODO("STC"),(cAliQrySTS)->TS_Filial,xFilial("STC"))
	cFilSTT := IIF(NGSX2MODO("ST9") == NGSX2MODO("STT"),(cAliQrySTS)->TS_Filial,xFilial("STT"))
	
	If mv_par12 = 1
		lpai := .t.
		aRet := NGBEM260((cAliQrySTS)->T9_CODBEM,MV_PAR09,MV_PAR10)
		If Len(aRet) = 1
			DbSelectArea("STC")
			DbSetOrder(03)
			If DbSeek(cFilSTC+aRet[1][1])
				DbSelectArea(cAliQrySTS)
				DbSkip()
				Loop
			EndIf
		EndIf
	Else
		AAdd(aRet,{(cAliQrySTS)->T9_CODBEM," ",MV_PAR09,MV_PAR10,0,0})
	EndIf  
	
	For i := 1 To Len(aRet)

		DbSelectArea("STS")
		DbSetOrder(02) 
		DbSeek((cAliQrySTS)->TS_FILIAL+"B"+aRet[i][1])
		While !Eof()
			IncRegua()
			
			If Ascan(vVetOS,(cAliQrySTS)->TS_ORDEM) = 0
				If !NGTRCSTSOS(DtoS(MV_PAR09),DtoS(MV_PAR10),MV_PAR14,(cAliQrySTS)->TS_SITUACA,;
					(cAliQrySTS)->TS_TERMINO,(cAliQrySTS)->TS_DTMRINI)
					DbSkip()
					Loop
				EndIf
				
				AAdd(vVetOS,(cAliQrySTS)->TS_ORDEM)
				Store 0.00 To TOTALPROD,TOTALESPE,TOTALTERC,TOTALMDOB,TOTALFERR
				
				DbSelectArea("STT")
				DbSetOrder(01) 
				If DbSeek(cFilSTT+(cAliQrySTS)->TS_ORDEM+(cAliQrySTS)->TS_PLANO)
					While !Eof() .And. STT->TT_FILIAL == cFilSTT .And.;
						STT->TT_ORDEM == (cAliQrySTS)->TS_ORDEM .And.;
						STT->TT_PLANO == (cAliQrySTS)->TS_PLANO            
						
						If STT->TT_SEQRELA <> "0  "
						
							If !NGTRDTINSU(MV_PAR15,MV_PAR09,MV_PAR10,STT->TT_DTINICI)
								dbSkip()
								Loop
							Endif
							
							vVETHORAS := NGTQUATINS(STT->TT_CODIGO,STT->TT_TIPOREG,STT->TT_USACALE,;
											STT->TT_QUANTID,STT->TT_TIPOHOR,STT->TT_DTINICI,;
											STT->TT_HOINICI,STT->TT_DTFIM,STT->TT_HOFIM,STT->TT_UNIDADE)
							nQTDHORAS := vVETHORAS[1]
							
							If MV_PAR13 = 2 //STANDARD 
								aVETCUST := NGCUSTSTAN(STT->TT_CODIGO,STT->TT_TIPOREG, , , , (cAliQrySTS)->TS_FILIAL)
								nCUSTO   := aVETCUST[1] //Custo standard 
								nCUSTO   := nCUSTO * nQTDHORAS
							Else
								nCUSTO   := STT->TT_CUSTO 
							EndIf
							
							If STT->TT_TIPOREG = "P"  
								TOTALPROD += nCUSTO
							ElseIf STT->TT_TIPOREG = "F" 
								TOTALFERR += nCUSTO
							ElseIf STT->TT_TIPOREG = "E" 
								TOTALESPE += nCUSTO
							ElseIf STT->TT_TIPOREG = "T" 
								TOTALTERC += nCUSTO
							Else 
								TOTALMDOB += nCUSTO
							EndIf    
						EndIf    
						DbSelectArea("STT")
						DbSkip()
					End
					
					DbSelectArea("TRB")
					If !DbSeek((cAliQrySTS)->TS_CCUSTO+(cAliQrySTS)->TS_CENTRAB+(cAliQrySTS)->T9_CODFAMI+(cAliQrySTS)->T9_CODBEM)
						TRB->(DbAppend())
						TRB->CCUSTO  := (cAliQrySTS)->TS_CCUSTO
						TRB->CENTRAB := (cAliQrySTS)->TS_CENTRAB
						TRB->FAMILIA := (cAliQrySTS)->T9_CODFAMI
						TRB->CODBEM  := (cAliQrySTS)->T9_CODBEM
						TRB->NOME    := (cAliQrySTS)->T9_NOME
					EndIf
					TRB->TERCEI  += TOTALTERC
					TRB->MAODEO  += TOTALMDOB+TOTALESPE+TOTALFERR
					TRB->PRODUTO += TOTALPROD
				EndIf   
			EndIf    
			DbSelectArea(cAliQrySTS)
			DbSkip()
		End
	Next i
	DbSelectArea(cAliQrySTS)
	DbSkip()
End

(cAliQrySTS)->(dbCloseArea())

//IMPRESSAO DO RELATORIO 
DbSelectArea("TRB")
DbGotop()
If Reccount() > 0
   If MV_PAR11 == 1 //(RESUMIDO)
      nCONT := 0
      Store 0.00 To nTOTTER,nTOTMAO,nTOTPROD

      NGSOMALI(58)

      While !Eof()
         Store 0.00 To nTOTCTER,nTOTCPROD,nTOTCMAO,nTOTALCC
         cCENCUS := TRB->CCUSTO

         NGSOMALI(58)
         @ LI,000 Psay Alltrim(cCENCUS)
         @ LI,021 Psay NGSEEK("SI3",cCENCUS,1,"Substr(I3_DESC,1,20)") Picture "@!"

         DbSelectArea("TRB")
         While !Eof() .And. TRB->CCUSTO == cCENCUS

            nTOTCTER  += TRB->TERCEI
            nTOTCPROD += TRB->PRODUTO
            nTOTCMAO  += TRB->MAODEO

            DbSelectArea("TRB")
            DbSkip()
         End
         @ LI,044 Psay nTOTCTER  Picture "@E 99,999,999.99"
         @ LI,059 Psay nTOTCMAO  Picture "@E 99,999,999.99"
         @ LI,074 Psay nTOTCPROD Picture "@E 99,999,999.99"
         @ LI,090 Psay nTOTCTER+nTOTCMAO+nTOTCPROD Picture "@E 999,999,999.99"
         nTOTTER  += nTOTCTER
         nTOTPROD += nTOTCPROD
         nTOTMAO  += nTOTCMAO
         nCONT    += 1
      End

      If nCONT > 0
         NGSOMALI(58)
         @ LI,044 Psay "-------------"
         @ LI,059 Psay "-------------"
         @ LI,074 Psay "-------------"
         @ LI,090 Psay "--------------"
         NGSOMALI(58)
         @ LI,021 Psay STR0011 //"TOTAL GERAL"
         @ LI,043 Psay nTOTTER  Picture "@E 999,999,999.99"
         @ LI,058 Psay nTOTMAO  Picture "@E 999,999,999.99"
         @ LI,073 Psay nTOTPROD Picture "@E 999,999,999.99"
         @ LI,088 Psay nTOTPROD+nTOTMAO+nTOTTER Picture "@E 9,999,999,999.99"
      EndIf
   EndIf

   If MV_PAR11 == 2 //(DETALHADO)
      DbSelectArea("TRB")
      DbGotop()
      Store 0    To nCONTFA,nCONTCE,nCONTCU
      Store 0.00 To nTOTTER,nTOTMAO,nTOTPROD

      While !Eof()

         cCENCUS := TRB->CCUSTO
         Store 0.00 To nTOTCUSTER,nTOTCUSMAO,nTOTCUSPROD

         NGSOMALI(58)
         NGSOMALI(58)
         @ LI,000 Psay STR0007 //"Centro de Custo.....:"
         @ LI,026 Psay Alltrim(cCENCUS)+"  "+;
                  NGSEEK("SI3",cCENCUS,1,"I3_DESC")

         DbSelectArea("TRB")
         While !Eof() .And. TRB->CCUSTO = cCENCUS

            cTRAB := TRB->CENTRAB
            Store 0.00 To nTOTCENTER,nTOTCENMAO,nTOTCENPROD

            NGSOMALI(58)
            @LI,000 Psay STR0015 //"Centro de Trabalho..: "
            @LI,026 Psay Alltrim(cTRAB)+"   "+NGSEEK("SHB",cTRAB,1,"HB_NOME")

            DbSelectArea("TRB")
            While !Eof() .And. TRB->CCUSTO == cCENCUS .And.;
               TRB->CENTRAB == cTRAB

               cCODFAMI := TRB->FAMILIA
               Store 0.00 To nTOTFAMTER,nTOTFAMMAO,nTOTFAMPROD

               NGSOMALI(58)
               @ Li,000 Psay STR0016 // "Família..........:"
               @ LI,026 Psay Alltrim(TRB->FAMILIA)+"   "+NGSEEK("ST6",TRB->FAMILIA,1,"T6_NOME")

               NGSOMALI(58)

               cCODBEM   := TRB->CODBEM
               lPRIMEIRO := .T.

               DbSelectArea("TRB")
               While !Eof() .And. TRB->CCUSTO   == cCENCUS .And.;
                  TRB->CENTRAB == cTRAB .And. TRB->FAMILIA == cCODFAMI

                  If TRB->CODBEM <> cCODBEM
                     lPRIMEIRO := .T.
                  EndIf

                  If lPRIMEIRO
                     @ LI,009 Psay TRB->CODBEM
                     @ LI,026 Psay Substr(TRB->NOME,1,30)
                     lPRIMEIRO := .F.
                  EndIf

                  @ LI,058 Psay TRB->TERCEI                          Picture "@E 99,999,999.99"
                  @ LI,073 Psay TRB->MAODEO                          Picture "@E 99,999,999.99"
                  @ LI,088 Psay TRB->PRODUTO                         Picture "@E 99,999,999.99"
                  @ LI,104 Psay TRB->PRODUTO+TRB->TERCEI+TRB->MAODEO Picture "@E 999,999,999.99"
                  nTOTFAMTER  += TRB->TERCEI
                  nTOTFAMMAO  += TRB->MAODEO
                  nTOTFAMPROD += TRB->PRODUTO
                  nCONTFA     += 1

	               NGSOMALI(58)

				  If MV_PAR16 == 1
	                  cCODBEM := TRB->CODBEM
	                  
	                  DbSelectArea("TAF")
							DbSetOrder(6)
	                  If DbSeek(XFILIAL("TAF")+"X"+"1"+TRB->CODBEM)
	                  
	                  	nMaxCarac := 78
	                  	aLocal := {}
	                  	
	                  	If FindFunction("NGLocComp")
							cLocal := NGLocComp(TRB->CODBEM,"1")
						EndIf
								
						@ LI,026 Psay STR0026
					  
						If Len(cLocal) > nMaxCarac 
							aLocal := MNTR830EL(cLocal)
						  	For nCont := 1 to Len(aLocal) 
						  		@ LI,039 Psay aLocal[nCont]
						  		If Len(aLocal) != nCont
						  			NGSOMALI(58)
						 		Endif				
						  	Next nCont++
					 	Else
					  		@ Li,039 Psay cLocal
					 	EndIf
					 	NGSOMALI(58);NGSOMALI(58)
	                  	
	                  EndIf
	        	  Endif
                  
                  DbSelectArea("TRB")
                  DbSkip()
               End

               If nCONTFA > 0
                  @ LI,058 Psay "-------------"
                  @ LI,073 Psay "-------------"
                  @ LI,088 Psay "-------------"
                  @ LI,104 Psay "--------------"
                  NGSOMALI(58)
                  @ LI,026 Psay STR0013 //TOTAL DA FAMILIA
                  @ LI,057 Psay nTOTFAMTER                        Picture "@E 999,999,999.99"
                  @ LI,072 Psay nTOTFAMMAO                        Picture "@E 999,999,999.99"
                  @ LI,087 Psay nTOTFAMPROD                       Picture "@E 999,999,999.99"
                  @ LI,102 Psay nTOTFAMPROD+nTOTFAMMAO+nTOTFAMTER Picture "@E 9,999,999,999.99"
               EndIf
               nTOTCENTER  += nTOTFAMTER
               nTOTCENMAO  += nTOTFAMMAO
               nTOTCENPROD += nTOTFAMPROD
               nCONTCE     += 1
            End
            If nCONTCE > 0
               NGSOMALI(58)
               @ LI,026 Psay STR0014 //TOTAL DO CENTRO DE TRABALHO
               @ LI,057 Psay nTOTCENTER                        Picture "@E 999,999,999.99"
               @ LI,072 Psay nTOTCENMAO                        Picture "@E 999,999,999.99"
               @ LI,087 Psay nTOTCENPROD                       Picture "@E 999,999,999.99"
               @ LI,102 Psay nTOTCENPROD+nTOTCENMAO+nTOTCENTER Picture "@E 9,999,999,999.99"
            EndIf
            nTOTCUSTER  += nTOTCENTER
            nTOTCUSMAO  += nTOTCENMAO
            nTOTCUSPROD += nTOTCENPROD
            nCONTCU     += 1
         End
         If nCONTCU > 0
            NGSOMALI(58)
            @ LI,026 Psay STR0010 //"TOTAL DO C.CUSTO"
            @ LI,057 Psay nTOTCUSTER                        Picture "@E 999,999,999.99"
            @ LI,072 Psay nTOTCUSMAO                        Picture "@E 999,999,999.99"
            @ LI,087 Psay nTOTCUSPROD                       Picture "@E 999,999,999.99"
            @ LI,102 Psay nTOTCUSPROD+nTOTCUSMAO+nTOTCUSTER Picture "@E 9,999,999,999.99"
         EndIf
         nTOTTER  += nTOTCUSTER
         nTOTPROD += nTOTCUSPROD
         nTOTMAO  += nTOTCUSMAO
      End
      If nCONTCU > 0
         NGSOMALI(58)
         NGSOMALI(58)
         @ LI,026 Psay STR0011 //"TOTAL GERAL"
         @ LI,057 Psay nTOTTER                  Picture "@E 999,999,999.99"
         @ LI,072 Psay nTOTMAO                  Picture "@E 999,999,999.99"
         @ LI,087 Psay nTOTPROD                 Picture "@E 999,999,999.99"
         @ LI,102 Psay nTOTPROD+nTOTMAO+nTOTTER Picture "@E 9,999,999,999.99"
      EndIf
   EndIf
ElseIf Reccount() = 0
	MsgInfo(STR0033,STR0034) //"Não existe dados para montar a tela de relatório de custos de manutenções dos bens."###"ATENÇÃO"
	Return .F.
EndIf
RODA(nCNTIMPR,cRODATXT,TAMANHO)
RetIndex("ST9")
Set Filter To
Set Device To Screen
If aRETURN[5] == 1
   Set Printer To
   dbCommitAll()
   OurSpool(WNREL)
EndIf
MS_FLUSH()
DbSelectArea("TRB")
Use
FErase(cARQ1 + GetDbExtension())
FErase(cIndR260 + OrdBagExt())   

Return Nil 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NGBEM250 ³ Autor ³Denis Hyroshi de Souza ³ Data ³26/08/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Custo da Manutencao c/ Estrutura               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCodBem   -> Codigo do Bem Pai                              ³±± 
±±³          ³dDataIni  -> Data Inicio    				                    ³±± 
±±³	       ³dDataFim  -> Data Final.                                    ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna a Estrutura no periodo informado                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTR250                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                 
Static Function NGBEM260(cCodBem,dDataIni,dDataFim)

Local afilhos:={},aRet := {},nReg, i
If lPai
   AAdd(aFilhos,{cCodBem  , ;
                    " "   , ;
                dDataIni  , ;
                dDataFim  , ;
                       0  , ;
                       0   })
   lPai := .F.			  
EndIf

DbSelectArea("STZ")   
DbSetOrder(03)
DbSeek(xFilial("STZ")+cCodBem)
While !Eof() .And. STZ->TZ_FILIAL == xFilial("STZ") .And.;
   STZ->TZ_BEMPAI == cCodBem     
         

   nReg := Recno()
   dDataSai := STZ->TZ_DATASAI
   If Empty(dDataSai) 
      dDataSai := dDataFim
   EndIf 
    
   If STZ->TZ_DATAMOV <= dDataFim 
      If dDataSai >= dDataIni 
  
         dDataEnt := STZ->TZ_DATAMOV
         If dDataEnt < dDataIni 
            dDataEnt := DDataIni
         EndIf
      
         If dDataSai > dDataFim 
            dDataSai := DDataFim
         EndIf     
	      
	     AAdd(aFilhos,{STZ->TZ_CODBEM ,;
                       STZ->TZ_LOCAlIZ ,;
                       dDataEnt        ,;
                       dDataSai        ,;
                       STZ->TZ_POSCONT ,;
                       STZ->TZ_CONTSAI})
	
	     aRet := NGBEM260(STZ->TZ_CODBEM,dDataIni,dDataFim)
	
	     For i := 1 to Len(aRET)  
	        AAdd(aFilhos,{aRet[i][1],;
                          aRet[i][2],;
                          aRet[i][3],;
                          aRet[i][4],;
                          aRet[i][5],;
                          aRet[i][6]})
	     Next i
      EndIf
   EndIf
   DbGoto(nReg) 
   DbSetOrder(03)
   DbSkip()
End

Return aFilhos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³MNTR260PERºAutor  ³Hugo Rizzo Pereira  º Data ³  22/10/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inlcui/Altera perguntas do SX1.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaMNT                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³   Data     ³ Descricao                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ³ xx/xx/xxxx ³                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MNTR260PER()

Local aPerg  := {}
Local aHelp  := {}
Local cGrupo := ""
Local nInd

dbSelectArea("SX1")
cGrupo := cPERG + Space(Len(SX1->X1_GRUPO) - Len(cPERG))

If !NGIFDICIONA("SX1",cGrupo+"14",1)
	aAdd(aPerg,{STR0027,"N",01,0,"naovazio()",,"C",STR0028,STR0029}) //"Imprimir Localização ?"
	aAdd(aHelp,{"."+cGrupo+"14"+".",STR0030+CHR(13)+CHR(10)+STR0031+CHR(13)+CHR(10)+STR0032,.T.,Nil,Nil}) //"Informe se deve imprimir a localização:"####"S-Sim"####"N-Nao"
Endif

If !Empty(aPerg)
	NGCHKSX1(cGrupo,aPerg,.T.)
	       
	If !Empty(aHelp)
		For nInd := 1 to Len(aHelp)
			NgHelp(aHelp[nInd][1],aHelp[nInd][2],aHelp[nInd][3],aHelp[nInd][4],aHelp[nInd][5])
		Next nInd
	Endif
	
Endif

Return .T.