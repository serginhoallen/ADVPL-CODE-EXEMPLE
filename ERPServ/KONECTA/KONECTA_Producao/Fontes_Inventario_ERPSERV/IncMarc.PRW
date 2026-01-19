#Include "RWMAKE.CH"
#Include "PROTHEUS.CH"
#Include "topconn.ch"

User Function IncMarc()

Local cPAponta	:= AllTrim(GetMV("MV_PONMES"))	
Local cDataDe 	:= Substr( cPAponta, 01, 08 )	
Local dPerIni	:= Stod(cDatade) //Firstday( Stod(cDatade) )
Local cDataAte 	:= Substr( cPAponta, 10, 08 )
Local dPerFim 	:= Stod(cDataAte) //Lastday( Stod(cDataAte) )

SetPrvt("CFILDE,CFILATE,CCCDE,CCCATE,CMATDE,CMATATE")
SetPrvt("CTURDE,CTURATE,DDATAINI,DDATAFIM,CTNOANT,CCCANT")

cCadastro := Oemtoansi("Acerto de Marcações Ímpares")
nOpca     := 0  
cTnoAnt   := ''
cCcAnt    := ''

@ 200,001 TO 410,480 DIALOG oDlg TITLE cCadastro
@ 02,10 TO 095,230 PIXEL OF oDlg
@ 10,018 Say OemtoAnsi("Este programa ira completar as marcações quando o funcionário") PIXEL OF oDlg
@ 18,018 Say OemtoAnsi("possuir marcações ímpares no período de apontamento.") PIXEL OF oDlg 

@ 26,018 Say OemtoAnsi("Data Marcacao Inicial:" + Dtoc(dPerIni)) PIXEL OF oDlg 
@ 34,018 Say OemtoAnsi("Data Marcacao Final:" + Dtoc(dPerFim)) PIXEL OF oDlg

//@ 70,128 BMPBUTTON TYPE 05 ACTION Pergunte(cPerg,.T.)
@ 70,158 BMPBUTTON TYPE 02 ACTION Close(oDlg)
@ 70,188 BMPBUTTON TYPE 01 ACTION ProcMar()

ACTIVATE DIALOG oDlg CENTERED

Return

Static Function ProcMar()

dPerIni := CTOD('  /  /  ')
dPerFim := CTOD('  /  /  ')

If !PerAponta(@dPerIni,@dPerFim)
	Return( NIL )
Endif

Close(oDlg)

Processa({|| GERAMARC()},OemtoAnsi("Ajustando Marcações") )

Return

Static Function GERAMARC()

Local cQuery_	:= ""
Local nRegSP8   := 0
Local cFilSp8	:=	""
Local cMatSp8	:=	""
Local dDatSp8	:=	""
Local nHorSp8	:=	0
Local cCcSp8	:=	""
Local nOrdem	:=	0
Local cTurSp8	:=	""
Local cPaPSp8	:=	""
Local dDtASp8	:=	""

Local cPAponta	:= AllTrim(GetMV("MV_PONMES"))	
Local cDataDe 	:= Substr( cPAponta, 01, 08 )	
Local dPerIni	:= Stod(cDatade)  //Firstday( Stod(cDatade) )
Local cDataAte 	:= Substr( cPAponta, 10, 08 )	
Local dPerFim 	:= Stod(cDataAte)  //Lastday( Stod(cDataAte) )
Local nI		:= 0

cQuery_ := "SELECT P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM, COUNT(*) AS QTD"
cQuery_ += "FROM " + RetSqlName("SP8") + " SP8 "
cQuery_ += "WHERE D_E_L_E_T_ <> '*' "
cQuery_ += "AND P8_TPMCREP <> 'D' "
cQuery_ += " AND P8_DATA BETWEEN '"+Dtos(dPerIni)+"' AND '"+Dtos(dPerFim)+"'"
cQuery_ += "GROUP BY P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM "
cQuery_ += "HAVING COUNT(*) = 1 "

cQuery_ += "UNION ALL "

cQuery_ += "SELECT P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM, COUNT(*) AS QTD"
cQuery_ += "FROM " + RetSqlName("SP8") + " SP8 "
cQuery_ += "WHERE D_E_L_E_T_ <> '*' "
cQuery_ += "AND P8_TPMCREP <> 'D' "
cQuery_ += " AND P8_DATA BETWEEN '"+Dtos(dPerIni)+"' AND '"+Dtos(dPerFim)+"'"
cQuery_ += "GROUP BY P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM "
cQuery_ += "HAVING COUNT(*) = 3 "

cQuery_ += "UNION ALL "

cQuery_ += "SELECT P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM, COUNT(*) AS QTD"
cQuery_ += "FROM " + RetSqlName("SP8") + " SP8 "
cQuery_ += "WHERE D_E_L_E_T_ <> '*' "
cQuery_ += "AND P8_TPMCREP <> 'D' "
cQuery_ += " AND P8_DATA BETWEEN '"+Dtos(dPerIni)+"' AND '"+Dtos(dPerFim)+"'"
cQuery_ += "GROUP BY P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM "
cQuery_ += "HAVING COUNT(*) = 5 "
cQuery_ += "ORDER BY P8_FILIAL, P8_MAT, P8_DATAAPO, P8_ORDEM "

cQuery_ := CHANGEQUERY(cQuery_)

If Select("ARQTRB") > 0
	dbSelectArea("ARQTRB")
	dbCloseArea()
EndIf

TCQUERY cQuery_ NEW ALIAS "ARQTRB"

DBSelectArea("ARQTRB")
dbGoTop()

While !ARQTRB->(EOF())
	
	SP8->( dbSelectArea('SP8') )
	SP8->( dbSetOrder(1) )
	If SP8->( dbSeek(ARQTRB->P8_FILIAL + ARQTRB->P8_MAT + ARQTRB->P8_ORDEM) )
	    
		nI := nI + 1
		
		If ARQTRB->QTD == 1
			
			cFilSp8	:=	SP8->P8_FILIAL
			cMatSp8	:=	SP8->P8_MAT
			dDatSp8	:=	SP8->P8_DATA
			nHorSp8	:=	SP8->P8_HORA
			cCcSp8	:=	SP8->P8_CC
			nOrdSp8	:=	SP8->P8_ORDEM
			cTurSp8	:=	SP8->P8_TURNO
			cPaPSp8	:=	SP8->P8_PAPONTA
			dDtASp8	:=	SP8->P8_DATAAPO
								
			If RecLock('SP8', .T.)
				SP8->P8_FILIAL		:= cFilSp8 
				SP8->P8_MAT			:= cMatSp8
				SP8->P8_DATA		:= dDatSp8
				SP8->P8_HORA		:= SomaHoras(nHorSp8,0.02)
				SP8->P8_CC	 		:= cCcSp8
				SP8->P8_ORDEM		:= nOrdSp8
				SP8->P8_FLAG		:= "I"
				SP8->P8_APONTA		:= "S'
				SP8->P8_TURNO		:= cTurSp8
				SP8->P8_PAPONTA		:= cPaPSp8
				SP8->P8_DATAAPO		:= dDtASp8
				SP8->P8_TIPOREG		:= "I"
				SP8->P8_MOTIVRG		:= "INCLUSAO MANUAL"
				SP8->P8_DATAALT		:= Date()
				SP8->P8_HORAALT		:= StrTran(Time(),":","")
				SP8->P8_USUARIO		:= "PROTHEUS"
				SP8->( MsUnlock() )
			EndIf
			
		Else
			
			While !SP8->(EOF()) .And. SP8->P8_FILIAL + SP8->P8_MAT + Dtos(SP8->P8_DATAAPO) + SP8->P8_ORDEM = ARQTRB->P8_FILIAL + ARQTRB->P8_MAT + ARQTRB->P8_DATAAPO + ARQTRB->P8_ORDEM
				
				If SP8->P8_TPMCREP <> 'D' .And. Dtos(SP8->P8_DATAAPO) = ARQTRB->P8_DATAAPO
					nRegSp8 := SP8->(Recno())
				EndIf
				
				SP8->(DbSkip())
			EndDo
			
			SP8->(dbGoto(nRegSp8))
			
			cFilSp8	:=	SP8->P8_FILIAL
			cMatSp8	:=	SP8->P8_MAT
			dDatSp8	:=	SP8->P8_DATA
			nHorSp8	:=	SP8->P8_HORA
			cCcSp8	:=	SP8->P8_CC
			nOrdSp8	:=	SP8->P8_ORDEM
			cTurSp8	:=	SP8->P8_TURNO
			cPaPSp8	:=	SP8->P8_PAPONTA
			dDtASp8	:=	SP8->P8_DATAAPO
						
			RecLock('SP8', .T.)
			SP8->P8_FILIAL		:= cFilSp8 //aMarcacoes[1,nX,32]
			SP8->P8_MAT			:= cMatSp8
			SP8->P8_DATA		:= dDatSp8
			SP8->P8_HORA		:= SomaHoras(nHorSp8,0.02)
			SP8->P8_CC	 		:= cCcSp8
			SP8->P8_ORDEM		:= nOrdSp8
			SP8->P8_FLAG		:= "I"
			SP8->P8_APONTA		:= "S'
			SP8->P8_TURNO		:= cTurSp8
			SP8->P8_PAPONTA		:= cPaPSp8
			SP8->P8_DATAAPO		:= dDtASp8
			SP8->P8_TIPOREG		:= "I"
			SP8->P8_MOTIVRG		:= "INCLUSAO MANUAL"
			SP8->P8_DATAALT		:= Date()
			SP8->P8_HORAALT		:= StrTran(Time(),":","")
			SP8->P8_USUARIO		:= "PROTHEUS"
			
			SP8->( MsUnlock() )
			
		EndIf
		
	Else
		
		MsgAlert(OemtoAnsi("Marcação não encontrada na tabela SP8 - Filial " + ARQTRB->P8_FILIAL + " Matricula " + ARQTRB->P8_MAT + " Ordem " + ARQTRB->P8_ORDEM))
		
	EndIf
	
	ARQTRB->(DbSkip())
	
EndDo 

MsgAlert(OemtoAnsi("Ajuste Marcacao Impar FINALIZADO - Processados: " + StrZero(nI,6) + "." ))

Return
