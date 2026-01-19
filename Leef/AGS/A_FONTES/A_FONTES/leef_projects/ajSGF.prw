#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'


User Function LFAJGF()
	Private cMemo
	Private oDlg
	PRivate oBtn
	Private dIniProc  := date()
	Private dFimProc  := date()
	Private BZGRTRIB  := space(TamSX3("BZ_GRTRIB")[01])
	Private cSimula   :=''

//
	SetPrvt("cArqCPag,nHdlArq,cTexto,nContad,nTotalREG,dIniProc,dFimProc")
	SetPrvt("oGet1","oGet2","oCBox1")
	DEFINE MSDIALOG oDlg TITLE "Ajuste da SGF " FROM 010, 010 TO 600, 600 PIXEL
// 	oGet1 := TGet():New( 010,005,{|u| If(PCount()>0,BZGRTRIB:=u,BZGRTRIB)},oDlg,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","BZGRTRIB",,)
	oSay1 := TSay():New( 010,090,{||"Simular ?"},oDlg,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
	oCBox1:= TComboBox():New( 020,090,{|u| If(PCount()>0,cSimula:=u,cSimula)},{"Sim","Nao"},072,010,oDlg,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,cSimula )
	@ 020,150 BUTTON oBtn PROMPT "Listar " SIZE 40,11 PIXEL OF oDlg ACTION (LoadSGF() )
	@ 030,005 GET oMemo VAR cMemo  OF oDlg MEMO PIXEL SIZE 285,255
	ACTIVATE MSDIALOG oDlg CENTERED
Return

Static Function LoadSGF
	Processa({|lEnd| GeraArquivo()},"Leitura SGF")
Return

Static Function GeraArquivo()
	local kk
	Local ncount := 0
	PRIVATE cQuery
    //cQuery := Qry_N1()  // Função estatica  no fim do Fonte 
    cQuery := Qry_N2()   // Função estatica  no fim do Fonte 
	cQuery := changequery(cQuery)
	MEMOWRIT('C:\TEMP\SGFQRYCOM.SQL',cQuery)
	dbUsearea(.T.,"TOPCONN",TCGenQry(,,cQuery), "T01")
	T01->(dbGotop())
	Count to ncount
	T01->(dbGotop())
// TCQUERY cQuery NEW ALIAS T01
	aCampos:={'GF_PRODUTO','GF_COMP','GF_ROTEIRO','GF_OPERAC'}
	cTexto :=''
	cCABE :=''
	For kk:=1 to len(aCampos)
		cCABE +=aCampos[kk] + ';'
	NEXT
	cTexto := cCABE + CRLF
	cMemo  := "Vazio, nenhum registro encontrado."
	T01->(dbGotop())
	While !(T01->(Eof()))
		if len(cTexto) > 5547999
			MEMOWRIT('C:\TEMP\SGF_com'+FWTimeStamp(1)+'.txt',cTexto)
			cTexto := cCABE + CRLF
		endif
		For kk:=1 to len(aCampos)
			TGFCAMPO:='T01->'+aCampos[kk]
			// &TGFCAMPO
			cTexto +=alltrim(cVAltoChar(&TGFCAMPO)) + ';'
		NEXT
		cTexto := left(alltrim(cTexto),len(alltrim(cTexto))-1) + CRLF
		if cSimula <> 'Sim'
			RecLock('SGF',.T.)
			SGF->GF_FILIAL := '020001'
			For kk:=1 to len(aCampos)
				GF1CAMPO:='SGF->'+aCampos[kk]
				TGFCAMPO:='T01->'+aCampos[kk]
				&GF1CAMPO:=alltrim(&TGFCAMPO)
			NExt
			MSUNLOCK()
		endif
		T01->(DbSkip())
	Enddo
	cMemo  := "Verificar Arquivo na C:\temp\SGF_COM_DATE+TIME para o LOG"
	MEMOWRIT('C:\TEMP\SGF_com'+FWTimeStamp(1)+'.txt',cTexto)
	T01->(dbCloseArea())
Return

Static Function Qry_N1()
Local  cQuery:=''
	cQuery := "SELECT G1_COD AS GF_PRODUTO,G1_COMP AS GF_COMP"
	cQuery += " ,G2_CODIGO AS GF_ROTEIRO"
	cQuery += " ,G2_OPERAC AS GF_OPERAC"
	cQuery += " ,MIN(G2_OPERAC) AS GF_OPERAC"
	cQuery += " FROM SG1010 (NOLOCK) INNER JOIN SG2010 (NOLOCK) ON"
	cQuery += " G1_FILIAL = G2_FILIAL AND G1_COD = G2_PRODUTO"
	cQuery += " WHERE SG2010.D_E_L_E_T_ <> '*'"
	cQuery += " AND SG1010.D_E_L_E_T_ <> '*'"
	cQuery += " AND G1_FILIAL = '020001'"
	cQuery += " AND G2_FILIAL = '020001'"
	cQuery += " AND LEFT(G1_COMP,2) <> 'BN'"
	cQuery += " AND LEFT(G1_COMP,3) <> 'MOD'"
	cQuery += " AND G2_RECURSO IN ('101','102')"
	cQuery += " GROUP BY G1_COD,G1_COMP,G2_CODIGO,G2_OPERAC"
	cQuery += " ORDER BY G1_COD"
return(cQuery)

Static Function Qry_N2()
Local  cQuery:=''
	cQuery += " SELECT G1_COD AS GF_PRODUTO"
	cQuery += " ,G1_COMP AS GF_COMP"
	cQuery += " ,G2_CODIGO AS GF_ROTEIRO"
	cQuery += " ,MIN(G2_OPERAC) AS GF_OPERAC"
	cQuery += " FROM SG1010 (NOLOCK) INNER JOIN SG2010 (NOLOCK) ON"
	cQuery += " G1_FILIAL = G2_FILIAL AND G1_COD = G2_PRODUTO"
	cQuery += " WHERE SG2010.D_E_L_E_T_ <> '*'"
	cQuery += " AND SG1010.D_E_L_E_T_ <> '*'"
	cQuery += " AND G1_FILIAL = '020001'"
	cQuery += " AND G2_FILIAL = '020001'"
	cQuery += " AND LEFT(G1_COMP,2) <> 'BN'"
	cQuery += " AND LEFT(G1_COMP,3) <> 'MOD'"
	cQuery += " AND G2_RECURSO IN ('001', '010', '020', '030', '040','050')"
	cQuery += " AND G1_COD NOT IN (SELECT GF_PRODUTO FROM SGF010 (NOLOCK) WHERE D_E_L_E_T_ <> '*' AND GF_FILIAL = '020001')" 
	cQuery += " GROUP BY G1_COD ,G1_COMP ,G2_CODIGO"
	cQuery += " ORDER BY G1_COD"
return(cQuery)
