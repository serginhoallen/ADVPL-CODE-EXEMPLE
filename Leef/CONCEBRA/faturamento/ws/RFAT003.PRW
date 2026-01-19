#INCLUDE "totvs.ch"
#INCLUDE "fileio.ch"
#INCLUDE "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RFAT003 ³ Autor ³ Diego Bueno           ³ Data ³ 21/02/18  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ GWAYA            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera Doc. Saida conforme Pedidos gerados pelo Open Road.   ³±±
±±³          ³                                      			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                      				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Menu      ³ Faturamento / Atualizacoes /Especificos / Prep.Doc. RPS    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TRIUNFO CONCEBRA                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function RFAT003

	// Declaracao de Variaveis                                             
	Local 	aArea 		:= GetArea()
	Local	cQry         	:= ""
	Local 	cEol         	:= chr(13)+chr(10)
	Local   cFilialDe  := " "
	Local 	cFilialAte  := " "
	Local	cMatriDe  	:= " "
	Local	cMatriAte   := " "
	Local 	cFuncaoDe  := " "
	Local 	cFuncaoAte  := " "
	Local 	cCCde := " "
	Local	cCCate := " "
	Local   cDepDe  := " "
	Local   cDepAte := " "
	Local 	dDataDe  := StoD("")
	Local 	dDataAte  := StoD("")
	Local 	cSitFol := " ("
	Local 	cCategCNH  := " ("
	Local   cQry          := ""
	Local   cEol          := chr(13)+chr(10)
	Local   nPendentes  := 1
	Local   nOrdem		:= 1
	Local	cFilialDe     	:= ''
	Local	cFilialAte    	:= ''
	Local	cNumDe  	 	:= ''
	Local	cNumAte   		:= ''
	Local	cCcDe			:= ''
	Local	cCcAte			:= ''
	Local 	cSerDe          := ''
	Local   cSerAte		    := ''	
	Local	cNatDe  		:= ''
	Local	cNatAte 		:= ''		
	Local	cEmisDe	    	:= ''
	Local	cEmisAte   		:= ''

	////////////////////////////////////////////////////////////////////////
	///Outras Variaveis
	////////////////////////////////////////////////////////////////////////
	Private cLocFile    := ""
	Private cPerg       := "RFAT003"

	////////////////////////////////////////////////////////////////////////
	///Cria as perguntas no SX1
	////////////////////////////////////////////////////////////////////////
	ValPer01()

	if ! Pergunte(cPerg,.t.)
		return
	endif

	cFilialDe     	:= mv_par01
	cFilialAte    	:= mv_par02
	cNumDe  	 	:= mv_par03
	cNumAte     	:= mv_par04	
	cSerDe			:= mv_par05
	cSerAte			:= mv_par06	
	cCcDe			:= mv_par07
	cCcAte			:= mv_par08	
	cNatDe  		:= mv_par09
	cNatAte 		:= mv_par10		
	cEmisDe	    	:= DtoS(mv_par11)
	cEmisAte   		:= DtoS(mv_par12)

	cQry+=" 	SELECT C5_FILIAL, C5_NUM, C5_CLIENTE, C5_LOJACLI, C5_SERSUBS, C5_NATUREZ, C6_PRODUTO, C6_CC, C5_EMISSAO "+cEOL
	cQry+="	FROM "+RetSqlName("SC6")+" SC6 "+cEOL
	cQry+="	INNER JOIN "+RetSqlName("SC5")+" SC5 ON C5_FILIAL = C6_FILIAL "+cEOL
	cQry+="		AND C5_NUM = C6_NUM AND SC5.D_E_L_E_T_ = SC6.D_E_L_E_T_ "+cEOL
	cQry+="	WHERE SC5.D_E_L_E_T_ <> '*' AND C5_NOTA = ' ' "+cEOL
	cQry+="		AND C6_FILIAL BETWEEN '" + cFilialDe + "' AND '" + cFilialAte + "' "+cEOL
	cQry+="		AND C6_NUM  BETWEEN  '" + cNumDe + "' AND '" + cNumAte + "' "+cEOL
	cQry+="		AND C5_SERSUBS BETWEEN '" + cSerDe + "' AND '" + cSerAte + "' "+cEOL
	cQry+="		AND C5_NATUREZ BETWEEN '" + cNatDe + "' AND '" + cNatAte + "' "+cEOL
	cQry+="		AND C5_EMISSAO BETWEEN '" + cEmisDe + "' AND '" + cEmisAte + "' "+cEOL
	cQry+="		AND C6_CC BETWEEN '" + cCCDe + "' AND '" + cCCAte + "' "+cEOL
	cQry+="	GROUP BY C5_FILIAL, C5_NUM, C5_CLIENTE, C5_LOJACLI, C5_SERSUBS, C5_NATUREZ, C6_PRODUTO, C6_CC, C5_EMISSAO " 
   	
   	//MemoWrite("C:\temp\RFAT003.sql",cQry)

	cQry := ChangeQuery(cQry)

	if Select("TRB") > 0
		TRB->(DbCloseArea())
	endif

	TcQuery cQry New Alias "TRB"

	TcSetField("TRB","C5_EMISSAO","D",8,0)

	dbSelectArea("TRB")
	TRB->(dbGoTop())

	Processa( {|| GeraDocSaida() }, "Aguarde...", "Gerando Docs. de Saida com as informações...",.F.)

	TRB->(DbCloseArea())
	RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ ValPerg()  ³ Autor ³ Diego Bueno               ³ Data ³20/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Cria perguntas no SX1	                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³                                                                  ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ValPer01()
	_sAlias	:=	Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg 	:=	PADR(cPerg,10)

	u_xputSx1(     cPerg,"01","Filial De          ?","."     ,"."       ,"mv_CH1","C",02,0,0,"G","","SM0","","","MV_PAR01","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"02","Filial Ate         ?","."     ,"."       ,"mv_CH2","C",02,0,0,"G","","SM0","","","MV_PAR02","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"03","Pedido De          ?","."     ,"."       ,"mv_CH3","C",06,0,0,"G","","SC5","","","MV_PAR03","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"04","Pedido Ate         ?","."     ,"."       ,"mv_CH4","C",06,0,0,"G","","SC5","","","MV_PAR04","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"05","Praca De           ?","."     ,"."       ,"mv_CH5","C",03,0,0,"G","","   ","","","MV_PAR05","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"06","Praca Ate          ?","."     ,"."       ,"mv_CH6","C",03,0,0,"G","","   ","","","MV_PAR06","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"07","C.Custo de         ?","."     ,"."       ,"mv_CH7","C",09,0,0,"G","","CTT","","","MV_PAR07","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"08","C.Custo ate        ?","."     ,"."       ,"mv_CH8","C",09,0,0,"G","","CTT","","","MV_PAR08","","","","","","","","","","","","","","","","")
	u_xputSx1( 	   cPerg,"09","Natureza e         ?","."     ,"."       ,"mv_CH9","C",10,0,0,"G","","SED","","","MV_PAR09","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"10","Natureza Ate       ?","."     ,"."       ,"mv_CHA","C",10,0,0,"G","","SED","","","MV_PAR10","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"11","Data Emissao De    ?","."     ,"."       ,"mv_CHB","D",08,0,0,"G","","   ","","","MV_PAR11","","","","","","","","","","","","","","","","")
	u_xputSx1(     cPerg,"12","Data Emissao Ate   ?","."     ,"."       ,"mv_CHC","D",08,0,0,"G","","   ","","","MV_PAR12","","","","","","","","","","","","","","","","")
	
	dbSelectArea(_sAlias)

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ GeraDocSaida    ³ Autor ³ Diego Bueno          ³ Data ³21/02/2018³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Gera Doc Saidas.     	                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³                                                                  ³±±
±±³           ³                                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function GeraDocSaida
Local aArea := GetArea()
Local dbkpDt:= ddatabase
Local nErr  := 0
Local nNF   := 0

While ! TRB->(EOF())
	
	DbSelectArea("SC5")
	SC5->(DbSetOrder(1))
	if SC5->( DbSeek( TRB->C5_FILIAL + TRB->C5_NUM ))

		DbSelectArea("SC6")
		SC6->(DbSetOrder(1))
		if SC6->( DbSeek( TRB->C5_FILIAL + TRB->C5_NUM ))
	
			dDataBase := SC5->C5_EMISSAO
	
			IF u_FunLibPed(SC5->C5_FILIAL, SC5->C5_NUM) .And. u_GeraNota( SC5->C5_NUM, SC5->C5_SERSUBS ) <> ' '
				nNF++
			else
				nErr++
			endif
		else
			nErr++	
		endif
	else
		nErr++
	endif
	
	ddatabase := dbkpDt
	
	DbSelectArea("TRB")	
	TRB->( DbSkip() )
	
EndDo

MsgInfo("Geradas " + AllTrim(Str(nNF)) + " notas fiscais, " + AllTrim(Str(nErr)) + " nao geradas por erros...")

RestArea(aArea)
Return(NIL)
