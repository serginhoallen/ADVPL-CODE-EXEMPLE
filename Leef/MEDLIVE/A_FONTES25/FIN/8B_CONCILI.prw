#INCLUDE "FILEIO.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "COLORS.CH"

/*/
#############################################################################
#############################################################################
#############################################################################
####Programa 8B_CONCILI - Autor Clei Delco Acosta - Data  09/10/18 ##########
#############################################################################
###Relatório de Conciliação de contas contábeis X posição do financeiro #####
#############################################################################
#############################################################################
#############################################################################
/*/

User Function OB_CONCILI()
	Local oExcelApp
	Local cPath	  := AllTrim(GetTempPath())
	Local cPlano  := "Resumo"
	Local cTitulo := "Conciliação"
	Local cArqName:= "conciliacao_"+REPLACE(TIME(),":","")+".XML"
	Local cArquivo:= cPath+cArqName

	Private cAlias  := GetNextAlias()
	Private cPerg   := padr("OB_CONCILI",len(SX1->X1_GRUPO)," ")
	Private aItens  := {}
	//TIPOS A CONSIDERAR
	Private cTpConci:= GetMV("8B_TPCONCI")

	ValidPerg()
    IF !Pergunte(cPerg,.T.)      // Pergunta no SX1
		RETURN
    ENDIF


	oExcel:= FWMSEXCEL():New()
	oExcel:SetFontSize(8)
	oExcel:SetFont("Arial")

	cPlano  := "Contabil"
	cTitulo := "Lançamentos Contábeis do mês de " + mesextenso(SUBSTR(DTOC(mv_par01),4,2)) + " de " + LEFT(DTOS(mv_par01),4)
	MsgRun("Consultando Dados Contábeis, aguarde...","",{|| CursorWait(), SqlCtb() ,CursorArrow()})
	MsgRun("Montando Planilha Contábil, aguarde...","",{|| CursorWait(), GeraExCtb(cPlano, cTitulo), CursorArrow()})
	// memowrite('c:\temp\8b_aItens47.txt',varinfo('aItens', len(aItens), ,.f.))

	cPlano  := "Financeiro"
	cTitulo := "Posição Financeira do mês de " + mesextenso(SUBSTR(DTOC(mv_par01),4,2)) + " de " + LEFT(DTOS(mv_par01),4) + " (tipos considerados:PA,RA,"+cTpConci+")"
	MsgRun("Consultando Dados Financeiros, aguarde...","",{|| CursorWait(), SqlFin() ,CursorArrow()})
	MsgRun("Montando Planilha Financeira, aguarde...","",{|| CursorWait(), GeraExFin(cPlano, cTitulo), CursorArrow()})
	// memowrite('c:\temp\8b_aItens53.txt',varinfo('aItens', len(aItens), ,.f.))

	cPlano  := "Resumo"
	cTitulo := "Conciliação do mês de " + mesextenso(SUBSTR(DTOC(mv_par01),4,2)) + " de " + LEFT(DTOS(mv_par01),4)
	MsgRun("Montando Planilha Resumo, aguarde...","",{|| CursorWait(), GeraExSin(cPlano, cTitulo), CursorArrow()})	

	// memowrite('c:\temp\8b_aItens56.txt',varinfo('aItens', len(aItens), ,.f.))
	oExcel:Activate()
	//oExcel:GetXMLFile(cArquivo)
	MsgRun("Finalizando arquivo, aguarde...","",{|| CursorWait(), oExcel:GetXMLFile(cArquivo), CursorArrow()})

	//Se tiver o excel instalado
    If ApOleClient("msexcel")
		oExcelApp:= MsExcel():New()
		oExcelApp:WorkBooks:Open(cArquivo) // Abre uma planilha
		oExcelApp:SetVisible(.T.)
		oExcelApp:Destroy()         
    Else
	//C:\Program Files (x86)\OpenOffice 4\program
		//Se existir a pasta do OpenOffice
        If ExistDir("C:\Program Files (x86)\OpenOffice 4")
			WaitRun('C:\Program Files (x86)\OpenOffice 4\program\scalc.exe "'+cArquivo+'"', 1)
		//Se existir a pasta do LibreOffice
        ElseIf ExistDir("C:\Program Files (x86)\LibreOffice")
			WaitRun('C:\Program Files (x86)\LibreOffice\program\scalc.exe "'+cArquivo+'"', 1)
        ElseIf ExistDir("C:\Program Files\LibreOffice 5")
			WaitRun('C:\Program Files\LibreOffice 5\program\scalc.exe "'+cArquivo+'"', 1)
        Else
			//Senão, abre o XML pelo programa padrão 
			ShellExecute("open",cArqName,"",cPath, 1)
        EndIf
    EndIf
Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
	Local aRegs  :={}
	Local i,j

	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	AADD(aRegs,{cPerg,"01","Data Referência   ?","","","mv_ch1","D",08,0,0,"G","naovazio","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","",cPerg+"01"})
	AADD(aRegs,{cPerg,"02","Carteira          ?","","","mv_ch2","N",01,0,0,"C","","mv_par02","Pagar","","","","","Receber","","","","","","","","","","","","","","","","","","","","","",cPerg+"02"})
	AADD(aRegs,{cPerg,"03","Filtra Código     ?","","","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA2","","",cPerg+"03"})
	//AADD(aRegs,{cPerg,"04","Filtra Conta      ?","","","mv_ch4","C",20,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","CT1","","",cPerg+"04"})
	AADD(aRegs,{cPerg,"04","Filtra Conta      ?","","","mv_ch4","C",20,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","CTD","","",cPerg+"04"})
	AADD(aRegs,{cPerg,"05","Tipo Relatorio    ?","","","mv_ch5","N",01,0,0,"C","","mv_par05","Sintético","","","","","Analítico","","","","","","","","","","","","","","","","","","","","","",cPerg+"05"})

	PutSX1Help("P"+cPerg+"01",{"Informe a data de referência         ","para impressão do relatório?        "},{},{},.T.)
	PutSX1Help("P"+cPerg+"02",{"Informe a carteira (pagar/receber)   ","para impressão do relatório?        "},{},{},.T.)
	PutSX1Help("P"+cPerg+"03",{"Informe o código (fornecedor/cliente)","para impressão do relatório?        "},{},{},.T.)
	PutSX1Help("P"+cPerg+"04",{"Informe a conta contábil             ","para impressão do relatório?        "},{},{},.T.)
	PutSX1Help("P"+cPerg+"05",{"Informe o tipo de reltorio, sendo    ","sintético ou analítico?             "},{},{},.T.)

	DbSelectArea("SX1")
	DbSetOrder(1)
    For i:=1 to Len(aRegs)
        If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
            For j:=1 to FCount()
                If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
                Endif
            Next
			MsUnlock()
        Endif
    Next
Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Consulta dados do banco SQL                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function SqlCtb()
	Local cQuery  := ""
	//CONTAAD DEBITO
	cQuery += "SELECT "+IIF(MV_PAR02 == 1,"A2_COD","A1_COD")+" AS CODIGO, "
    If MV_PAR02 == 1
		cQuery += "(SELECT TOP 1 A2_LOJA FROM "+RetSqlname("SA2")+" SUB WHERE SUB.A2_COD = SA2.A2_COD AND D_E_L_E_T_ = '') AS LOJA, "+CRLF
		cQuery += "(SELECT TOP 1 A2_NOME FROM "+RetSqlname("SA2")+" SUB WHERE SUB.A2_COD = SA2.A2_COD AND D_E_L_E_T_ = '') AS NOME, "+CRLF
		cQuery += "(SELECT COUNT(*) FROM "+RetSqlname("SA2")+" SUB WHERE SUB.A2_COD = SA2.A2_COD AND D_E_L_E_T_ = '') AS QTDLOJA, "+CRLF
    Else
		cQuery += "(SELECT TOP 1 A1_LOJA FROM "+RetSqlname("SA1")+" SUB WHERE SUB.A1_COD = SA1.A1_COD AND D_E_L_E_T_ = '') AS LOJA, "+CRLF
		cQuery += "(SELECT TOP 1 A1_NOME FROM "+RetSqlname("SA1")+" SUB WHERE SUB.A1_COD = SA1.A1_COD AND D_E_L_E_T_ = '') AS NOME, "+CRLF
		cQuery += "(SELECT COUNT(*) FROM "+RetSqlname("SA1")+" SUB WHERE SUB.A1_COD = SA1.A1_COD AND D_E_L_E_T_ = '') AS QTDLOJA, "+CRLF
    EndIf
	cQuery += "CTD_ITEM AS CONTA, CTD_DESC01 AS DESCRICAO, CT2_VALOR AS VALOR, CT2_DATA AS DATA, CT2_HIST AS HISTORICO "+CRLF
	cQuery += "FROM "+RetSqlname("CT2")+" CT2 "+CRLF
	cQuery += "INNER JOIN "+RetSqlname("CTD")+" CTD ON CTD_ITEM = CT2_ITEMD AND CTD.D_E_L_E_T_ = '' "+CRLF
    If !Empty(MV_PAR04)
		cQuery += "  AND CTD_ITEM = '"+TRIM(MV_PAR03)+TRIM(MV_PAR04)+"' "+CRLF
    EndIf
    If MV_PAR02 == 1
		cQuery += "LEFT JOIN (SELECT DISTINCT A2_COD, A2_LOJA FROM "+RetSqlname("SA2")+" WHERE "+Iif(!Empty(MV_PAR03),"A2_COD = '"+MV_PAR03+"' AND ","")+"D_E_L_E_T_ = '') SA2 ON ('F'+(RTRIM(SA2.A2_COD)+RTRIM(SA2.A2_LOJA)) = CTD_ITEM or ('F'+(SA2.A2_COD)+(SA2.A2_LOJA)) = CTD_ITEM)"+CRLF
		//AND A2_COD = '001758'	
    Else
		cQuery += "LEFT JOIN (SELECT DISTINCT A1_COD, A1_LOJA FROM "+RetSqlname("SA1")+" WHERE "+Iif(!Empty(MV_PAR03),"A1_COD = '"+MV_PAR03+"' AND ","")+"D_E_L_E_T_ = '') SA1 ON (RTRIM(SA1.A1_COD)+RTRIM(SA1.A1_LOJA) = CTD_ITEM or (SA1.A1_COD)+(SA1.A1_LOJA) = CTD_ITEM)"+CRLF
		//AND A1_COD = '002885'
    EndIf
	cQuery += "WHERE CT2.D_E_L_E_T_ = '' "+CRLF
	cQuery += "  AND CT2_DATA <= '"+DTOS(MV_PAR01)+"' "+CRLF
	cQuery += "  AND LEFT(CT2_FILIAL,2) = LEFT('"+xFilial("CT2")+"',2) "+CRLF
	cQuery += "  AND CT2_MOEDLC = '01' "+CRLF
	cQuery += "  AND CT2_TPSALD = '1' "+CRLF
	cQuery += "  AND CT2_DC IN ('1','3') AND (CT2_ITEMD<>'' ) "+CRLF
	cQuery += IIF(MV_PAR02 == 1, " AND CTD_ITEM LIKE 'F%'", "AND CTD_ITEM NOT LIKE 'F%'") 

	cQuery += "UNION ALL "+CRLF

	//CONTAAD CREDITO
	cQuery += "SELECT "+IIF(MV_PAR02 == 1,"A2_COD","A1_COD")+" AS CODIGO, "
    If MV_PAR02 == 1
		cQuery += "(SELECT TOP 1 A2_LOJA FROM "+RetSqlname("SA2")+" SUB WHERE SUB.A2_COD = SA2.A2_COD AND D_E_L_E_T_ = '') AS LOJA, "+CRLF
		cQuery += "(SELECT TOP 1 A2_NOME FROM "+RetSqlname("SA2")+" SUB WHERE SUB.A2_COD = SA2.A2_COD AND D_E_L_E_T_ = '') AS NOME, "+CRLF
		cQuery += "(SELECT COUNT(*) FROM "+RetSqlname("SA2")+" SUB WHERE SUB.A2_COD = SA2.A2_COD AND D_E_L_E_T_ = '') AS QTDLOJA, "+CRLF
    Else
		cQuery += "(SELECT TOP 1 A1_LOJA FROM "+RetSqlname("SA1")+" SUB WHERE SUB.A1_COD = SA1.A1_COD AND D_E_L_E_T_ = '') AS LOJA, "+CRLF
		cQuery += "(SELECT TOP 1 A1_NOME FROM "+RetSqlname("SA1")+" SUB WHERE SUB.A1_COD = SA1.A1_COD AND D_E_L_E_T_ = '') AS NOME, "+CRLF
		cQuery += "(SELECT COUNT(*) FROM "+RetSqlname("SA1")+" SUB WHERE SUB.A1_COD = SA1.A1_COD AND D_E_L_E_T_ = '') AS QTDLOJA, "+CRLF
    EndIf
	cQuery += "CTD_ITEM AS CONTA, CTD_DESC01 AS DESCRICAO, -CT2_VALOR AS VALOR, CT2_DATA AS DATA, CT2_HIST AS HISTORICO "+CRLF
	cQuery += "FROM "+RetSqlname("CT2")+" CT2 "+CRLF
	cQuery += "INNER JOIN "+RetSqlname("CTD")+" CTD ON CTD_ITEM = CT2_ITEMC AND CTD.D_E_L_E_T_ = '' "+CRLF
    If !Empty(MV_PAR04)
		cQuery += "  AND CTD_ITEM = '"+TRIM(MV_PAR03)+TRIM(MV_PAR04)+"' "+CRLF
    EndIf
    If MV_PAR02 == 1
		cQuery += "LEFT JOIN (SELECT DISTINCT A2_COD, A2_LOJA FROM "+RetSqlname("SA2")+" WHERE "+Iif(!Empty(MV_PAR03),"A2_COD = '"+MV_PAR03+"' AND ","")+"D_E_L_E_T_ = '') SA2 ON ('F'+(RTRIM(SA2.A2_COD)+RTRIM(SA2.A2_LOJA)) = CTD_ITEM or ('F'+(SA2.A2_COD)+(SA2.A2_LOJA)) = CTD_ITEM)"+CRLF
		//AND A2_COD = '001758'	
    Else
		cQuery += "LEFT JOIN (SELECT DISTINCT A1_COD, A1_LOJA FROM "+RetSqlname("SA1")+" WHERE "+Iif(!Empty(MV_PAR03),"A1_COD = '"+MV_PAR03+"' AND ","")+"D_E_L_E_T_ = '') SA1 ON (RTRIM(SA1.A1_COD)+RTRIM(SA1.A1_LOJA) = CTD_ITEM or (SA1.A1_COD)+(SA1.A1_LOJA) = CTD_ITEM)"+CRLF
		//AND A1_COD = '002885'
    EndIf
	cQuery += "WHERE CT2.D_E_L_E_T_ = '' "+CRLF
	cQuery += "  AND CT2_DATA <= '"+DTOS(MV_PAR01)+"' "+CRLF
	cQuery += "  AND LEFT(CT2_FILIAL,2) = LEFT('"+xFilial("CT2")+"',2) "+CRLF
	cQuery += "  AND CT2_MOEDLC = '01' "+CRLF
	cQuery += "  AND CT2_TPSALD = '1' "+CRLF
	cQuery += "  AND CT2_DC IN ('2','3') AND (CT2_ITEMC<>'' )"+CRLF
	cQuery += IIF(MV_PAR02 == 1, " AND CTD_ITEM LIKE 'F%'", "AND CTD_ITEM NOT LIKE 'F%'") 

	cQuery += " ORDER BY NOME, CODIGO, CONTA "+CRLF
    // memowrite('c:\temp\8b_concili.txt',cQuery)
	//u_ca_enmail(cQuery,"Query","clei@8bit.inf.br")
	dbUseArea(.T., "TOPCONN", TcGenQry(, , cQuery), cAlias, .T., .T.)
Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Consulta dados do banco SQL Financeiro                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function SqlFin()
	Local cQuery  := ""
	If MV_PAR02 == 1
		//NOTAS NORMAIS
		cQuery += "SELECT A2_COD AS CODIGO, A2_LOJA AS LOJA, A2_NOME AS NOME, CTD_ITEM AS CONTA, CTD_DESC01 AS DESCRICAO, E2_VALOR AS VLRORIGINAL, (E2_SALDO * (COALESCE((CASE WHEN E2_MOEDA IN (' 2','02') THEN SM2.M2_MOEDA2 WHEN E2_MOEDA IN (' 4','04') THEN SM2.M2_MOEDA4 ELSE 1 END), 1))) AS VALOR, E2_EMISSAO AS DATA, E2_EMIS1 AS DTCONTABIL, E2_HIST AS HISTORICO, E2_VENCREA AS VENCREA, E2_BAIXA AS BAIXA, E2_FILIAL AS FILIAL, E2_PREFIXO AS PREFIXO, E2_NUM AS NUMERO, E2_PARCELA AS PARCELA, E2_TIPO AS TIPO, E2_NATUREZ AS NATUREZA, E2_MOEDA AS MOEDA, IIF(E2_TXMOEDA = 0, (CASE WHEN E2_MOEDA IN (' 2','02') THEN SM2.M2_MOEDA2 WHEN E2_MOEDA IN (' 4','04') THEN SM2.M2_MOEDA4 ELSE 1 END), E2_TXMOEDA) AS TXMOEDA, (E2_PIS+E2_COFINS+E2_CSLL+E2_IRRF+E2_ISS+E2_INSSRET) AS IMPOSTO "+CRLF
		cQuery += "FROM "+RetSqlname("SE2")+" SE2 "+CRLF
		cQuery += "INNER JOIN "+RetSqlname("SA2")+" SA2 ON A2_COD = E2_FORNECE AND A2_LOJA = E2_LOJA AND SA2.D_E_L_E_T_ = '' "+CRLF
        If !Empty(MV_PAR03)
			cQuery += "  AND A2_COD = '"+MV_PAR03+"' "+CRLF
        EndIf
		cQuery += "INNER JOIN "+RetSqlname("CTD")+" CTD ON CTD_ITEM = CONCAT('F',RTRIM(A2_COD), RTRIM(A2_LOJA)) AND CTD.D_E_L_E_T_ = '' "+CRLF
        If !Empty(MV_PAR04)
			cQuery += "  AND CTD_ITEM = '"+TRIM(MV_PAR03)+TRIM(MV_PAR04)+"' "+CRLF
        EndIf
		cQuery += "LEFT JOIN SM2010 SM2 ON M2_DATA = IIF(E2_TIPO = 'RA', E2_EMISSAO, '"+DTOS(MV_PAR01)+"') AND SM2.D_E_L_E_T_ = '' "+CRLF
		cQuery += "WHERE SE2.D_E_L_E_T_ = '' AND E2_EMIS1 <= '"+DTOS(MV_PAR01)+"' AND (E2_SALDO > 0 OR E2_BAIXA >= '"+DTOS(MV_PAR01)+"') "+CRLF
		cQuery += "  AND E2_TIPO IN "+FormatIn(cTpConci,",")+CRLF
		cQuery += "  AND LEFT(E2_FILIAL,2) = LEFT('"+xFilial("SE2")+"',2) "+CRLF

		cQuery += "UNION ALL "+CRLF

		//ADIANTAMENTOS
		cQuery += "SELECT A2_COD AS CODIGO, A2_LOJA AS LOJA, A2_NOME AS NOME, CTD_ITEM AS CONTA, CTD_DESC01 AS DESCRICAO, E2_VALOR AS VLRORIGINAL, (E2_SALDO * (COALESCE((CASE WHEN E2_MOEDA IN (' 2','02') THEN SM2.M2_MOEDA2 WHEN E2_MOEDA IN (' 4','04') THEN SM2.M2_MOEDA4 ELSE 1 END), 1))) AS VALOR, E2_EMISSAO AS DATA, E2_EMIS1 AS DTCONTABIL, E2_HIST AS HISTORICO, E2_VENCREA AS VENCREA, E2_BAIXA AS BAIXA, E2_FILIAL AS FILIAL, E2_PREFIXO AS PREFIXO, E2_NUM AS NUMERO, E2_PARCELA AS PARCELA, E2_TIPO AS TIPO, E2_NATUREZ AS NATUREZA, E2_MOEDA AS MOEDA, IIF(E2_TXMOEDA = 0, (CASE WHEN E2_MOEDA IN (' 2','02') THEN SM2.M2_MOEDA2 WHEN E2_MOEDA IN (' 4','04') THEN SM2.M2_MOEDA4 ELSE 1 END), E2_TXMOEDA) AS TXMOEDA, (E2_PIS+E2_COFINS+E2_CSLL+E2_IRRF+E2_ISS+E2_INSSRET) AS IMPOSTO "+CRLF
		cQuery += "FROM "+RetSqlname("SE2")+" SE2 "+CRLF
		cQuery += "INNER JOIN "+RetSqlname("SA2")+" SA2 ON A2_COD = E2_FORNECE AND A2_LOJA = E2_LOJA AND SA2.D_E_L_E_T_ = '' "+CRLF
        If !Empty(MV_PAR03)
			cQuery += "  AND A2_COD = '"+MV_PAR03+"' "+CRLF
        EndIf
		cQuery += "INNER JOIN "+RetSqlname("CTD")+" CTD ON CTD_ITEM = CONCAT('F',RTRIM(A2_COD), RTRIM(A2_LOJA)) AND CTD.D_E_L_E_T_ = '' "+CRLF
        If !Empty(MV_PAR04)
			cQuery += "  AND CTD_ITEM = '"+TRIM(MV_PAR03)+TRIM(MV_PAR04)+"' "+CRLF
        EndIf
		cQuery += "LEFT JOIN SM2010 SM2 ON M2_DATA = IIF(E2_TIPO = 'RA', E2_EMISSAO, '"+DTOS(MV_PAR01)+"')  AND SM2.D_E_L_E_T_ = '' "+CRLF
		cQuery += "WHERE SE2.D_E_L_E_T_ = '' AND E2_EMIS1 <= '"+DTOS(MV_PAR01)+"' AND (E2_SALDO > 0 OR E2_BAIXA >= '"+DTOS(MV_PAR01)+"') "+CRLF
		cQuery += "  AND E2_TIPO IN ('PA') "+CRLF
		cQuery += "  AND LEFT(E2_FILIAL,2) = LEFT('"+xFilial("SE2")+"',2) "+CRLF

		//CONTAS A RECEBER
    ELSE
		//NOTAS NORMAIS
		cQuery += "SELECT A1_COD AS CODIGO, A1_LOJA AS LOJA, A1_NOME AS NOME, CTD_ITEM AS CONTA, CTD_DESC01 AS DESCRICAO, E1_VALOR AS VLRORIGINAL, (E1_SALDO * (COALESCE((CASE WHEN E1_MOEDA IN (' 2','02') THEN SM2.M2_MOEDA2 WHEN E1_MOEDA IN (' 4','04') THEN SM2.M2_MOEDA4 ELSE 1 END), 1))) AS VALOR, E1_EMISSAO AS DATA, E1_EMIS1 AS DTCONTABIL, E1_HIST AS HISTORICO, E1_VENCREA AS VENCREA, E1_BAIXA AS BAIXA, E1_FILIAL AS FILIAL, E1_PREFIXO AS PREFIXO, E1_NUM AS NUMERO, E1_PARCELA AS PARCELA, E1_TIPO AS TIPO, E1_NATUREZ AS NATUREZA, E1_MOEDA AS MOEDA, IIF(E1_TXMOEDA = 0, (CASE WHEN E1_MOEDA IN (' 2','02') THEN SM2.M2_MOEDA2 WHEN E1_MOEDA IN (' 4','04') THEN SM2.M2_MOEDA4 ELSE 1 END), E1_TXMOEDA) AS TXMOEDA, (E1_INSS+E1_PIS+E1_COFINS+E1_CSLL+E1_IRRF+IIF(SF2.F2_RECISS = '1', E1_ISS, 0)) AS IMPOSTO "+CRLF
		cQuery += "FROM "+RetSqlname("SE1")+" SE1 "+CRLF
		cQuery += "LEFT JOIN "+RetSqlname("SF2")+" SF2 ON SF2.F2_FILIAL = SE1.E1_FILIAL AND SF2.F2_DOC = SE1.E1_NUM AND SF2.F2_SERIE = SE1.E1_SERIE AND SF2.F2_CLIENTE = SE1.E1_CLIENTE AND SF2.F2_LOJA = SE1.E1_LOJA AND SF2.D_E_L_E_T_ <> '*' "+CRLF
		cQuery += "INNER JOIN "+RetSqlname("SA1")+" SA1 ON A1_COD = E1_CLIENTE AND A1_LOJA = E1_LOJA AND SA1.D_E_L_E_T_ = '' "+CRLF
        If !Empty(MV_PAR03)
			cQuery += "  AND A1_COD = '"+MV_PAR03+"' "+CRLF
        EndIf
		cQuery += "INNER JOIN "+RetSqlname("CTD")+" CTD ON (CTD_ITEM = A1_COD+A1_LOJA or CTD_ITEM = rtrim(A1_COD)+rtrim(A1_LOJA)) AND CTD.D_E_L_E_T_ = '' "+CRLF
        If !Empty(MV_PAR04)
			cQuery += "  AND CTD_ITEM = '"+TRIM(MV_PAR03)+TRIM(MV_PAR04)+"' "+CRLF
        EndIf
		cQuery += "LEFT JOIN SM2010 SM2 ON M2_DATA = IIF(E1_TIPO = 'RA', E1_EMISSAO, '"+DTOS(MV_PAR01)+"')  AND SM2.D_E_L_E_T_ = '' "+CRLF
		cQuery += "WHERE SE1.D_E_L_E_T_ = '' AND E1_EMIS1 <= '"+DTOS(MV_PAR01)+"' AND (E1_SALDO > 0 OR E1_BAIXA >= '"+DTOS(MV_PAR01)+"') "+CRLF
		cQuery += " AND E1_SITUACA <> '5' AND E1_TIPO IN "+FormatIn(cTpConci,",")+CRLF
		cQuery += " AND LEFT(E1_FILIAL,2) = LEFT('"+xFilial("SE1")+"',2) "+CRLF
    EndIf

	cQuery += " ORDER BY NOME, CODIGO, CONTA "+CRLF
	// memowrite('c:\temp\8b_concil2.txt',cQuery)
	dbUseArea(.T., "TOPCONN", TcGenQry(, , cQuery), cAlias, .T., .T.)
Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Itens Resumidos                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function GeraResumo(cCodigo, cNome, cConta, cDescricao, nSaldo, nCtb, nValor)
	Local nLinha := 0
    If Len(aItens) == 0
		AADD(aItens, {cCodigo, cNome, cConta, cDescricao, nValor, nSaldo, nCtb})
    Else
		nLinha := ASCAN(aItens, {|x| x[1]+x[3] == cCodigo+cConta})
        If nLinha > 0
			aItens[nLinha][5]  += nValor
			aItens[nLinha][6]  += nSaldo
			aItens[nLinha][7]  += nCtb
        Else
			AADD(aItens, {cCodigo, cNome, cConta, cDescricao, nValor, nSaldo, nCtb})
        EndIf
    EndIf
	//memowrite('c:\temp\8b_aItens370.txt',varinfo('aItens', aItens, ,.f.))
Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Plano do Excel Sintético                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function GeraExSin(cPlano, cTitulo)
	Local i := 0

	oExcel:AddworkSheet(cPlano)
	oExcel:AddTable (cPlano,cTitulo)
	oExcel:AddColumn(cPlano,cTitulo,"Código",1,1)
	oExcel:AddColumn(cPlano,cTitulo,"Nome",1,1)
	oExcel:AddColumn(cPlano,cTitulo,"Conta",1,1)
	oExcel:AddColumn(cPlano,cTitulo,"Descrição Conta",1,1)
	oExcel:AddColumn(cPlano,cTitulo,"Valor Original",3,3,.T.)
	oExcel:AddColumn(cPlano,cTitulo,"Financeiro",3,3,.T.)
	oExcel:AddColumn(cPlano,cTitulo,"Contábil",3,3,.T.)
	oExcel:AddColumn(cPlano,cTitulo,"Diferença",3,3,.T.)
	oExcel:AddColumn(cPlano,cTitulo,"Status",1,1)

	ASORT(aItens, , ,{|x,y| x[2] < y[2]})
	For i:=1 To Len(aItens)
		aItens[i][6]  := ABS(aItens[i][6])
		aItens[i][7]  := ABS(aItens[i][7])
		AADD(aItens[i], aItens[i][6]-aItens[i][7])
		AADD(aItens[i],IIF(NoRound(aItens[i][8], 2) == 0.00,"OK","VERIFICAR"))
		oExcel:AddRow(cPlano,cTitulo,aItens[i])
		//EndIf
    Next i
	
	//memowrite('c:\temp\8b_aItens402.txt',varinfo('aItens', aItens, ,.f.))
Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Plano do Excel Analítico                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function GeraExCtb(cPlano, cTitulo)
	Local aLin    := {}
	Local aGrupo  := {}
	Local cCodigo := ""
	Local cNome   := ""
	Local cConta  := ""
	Local cDescri := ""
	Local nValor  := 0.00
	Local i 	  := 0

	(cAlias)->(DbGoTop())
    If !(cAlias)->(EOF())
        If MV_PAR05 == 2
			oExcel:AddworkSheet(cPlano)
			oExcel:AddTable (cPlano,cTitulo)
			oExcel:AddColumn(cPlano,cTitulo,"Código",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Loja",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Nome",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Qtd Loja",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Conta",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Descrição Conta",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Valor",3,3,.T.)
			oExcel:AddColumn(cPlano,cTitulo,"Data",2,4)
			oExcel:AddColumn(cPlano,cTitulo,"Histórico",1,1)
        EndIf

		cCodigo := ALLTRIM((cAlias)->CODIGO)
		cNome   := ALLTRIM((cAlias)->NOME)
		cConta  := ALLTRIM((cAlias)->CONTA)
		cDescri := ALLTRIM((cAlias)->DESCRICAO)
		nValor  := 0.00
		aGrupo  := {}
		Do While !(cAlias)->(EOF())
			
			aLin := {}
			AADD(aLin, ALLTRIM((cAlias)->CODIGO))
			AADD(aLin, ALLTRIM((cAlias)->LOJA))
			AADD(aLin, ALLTRIM((cAlias)->NOME))
			AADD(aLin, (cAlias)->QTDLOJA)
			AADD(aLin, ALLTRIM((cAlias)->CONTA))
			AADD(aLin, ALLTRIM((cAlias)->DESCRICAO))
			AADD(aLin, (cAlias)->VALOR)
			AADD(aLin, STOD((cAlias)->DATA))
			AADD(aLin, ALLTRIM((cAlias)->HISTORICO))
			AADD(aGrupo, aLin)
			nValor += (cAlias)->VALOR
			(cAlias)->(dbSkip())
            If !cCodigo == ALLTRIM((cAlias)->CODIGO) .OR. !cConta == ALLTRIM((cAlias)->CONTA)
                If !nValor == 0.00
                    If MV_PAR05 == 2
                        For i:=1 To Len(aGrupo)
							oExcel:AddRow(cPlano,cTitulo,aGrupo[i])
                        Next i
                    EndIf
					
					GeraResumo(cCodigo, cNome, cConta, cDescri, 0.00, nValor, 0.00)
                EndIf
				cCodigo := ALLTRIM((cAlias)->CODIGO)
				cNome   := ALLTRIM((cAlias)->NOME)
				cConta  := ALLTRIM((cAlias)->CONTA)
				cDescri := ALLTRIM((cAlias)->DESCRICAO)
				nValor  := 0.00
				aGrupo  := {}
            EndIf
            
        Enddo
    EndIf
	(cAlias)->(dbCloseArea())
	FErase(cAlias+GetDBExtension())
	FErase(cAlias+OrdBagExt())
Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Plano do Excel Analítico Financeiro                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function GeraExFin(cPlano, cTitulo)
	Local aLin   := {}
	Local nSaldo := 0

	(cAlias)->(DbGoTop())
    If !(cAlias)->(EOF())
        If MV_PAR05 == 2
			oExcel:AddworkSheet(cPlano)
			oExcel:AddTable (cPlano,cTitulo)
			oExcel:AddColumn(cPlano,cTitulo,"Código",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Loja",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Nome",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Conta",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Descrição Conta",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Valor",3,3,.T.)
			oExcel:AddColumn(cPlano,cTitulo,"Emissão",2,4)
			oExcel:AddColumn(cPlano,cTitulo,"Contabilização",2,4)
			oExcel:AddColumn(cPlano,cTitulo,"Histórico",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Vencimento",2,4)
			oExcel:AddColumn(cPlano,cTitulo,"Baixa",2,4)
			oExcel:AddColumn(cPlano,cTitulo,"Prefixo",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Numero",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Parcela",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Tipo",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Natureza",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Moeda",1,1)
			oExcel:AddColumn(cPlano,cTitulo,"Taxa Moeda",1,1)
        EndIf
		Do While !(cAlias)->(EOF())
            If !EMPTY((cAlias)->BAIXA)
			// If ((cAlias)->VALOR > 0)
                If MV_PAR02 == 1
					dbSelectArea("SE2")
					dbSetOrder(1)
					dbSeek((cAlias)->FILIAL + (cAlias)->PREFIXO + (cAlias)->NUMERO + (cAlias)->PARCELA + (cAlias)->TIPO + (cAlias)->CODIGO + (cAlias)->LOJA)
					//E2_FILIAL, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, R_E_C_N_O_, D_E_L_E_T_
					//MSGALERT(SE2->E2_VALOR)			
                Else
					dbSelectArea("SE1")
					dbSetOrder(1)
					dbSeek((cAlias)->FILIAL + (cAlias)->PREFIXO + (cAlias)->NUMERO + (cAlias)->PARCELA + (cAlias)->TIPO)
                EndIf
				MsgRun("Compondo Saldo "+(cAlias)->PREFIXO+(cAlias)->NUMERO+(cAlias)->PARCELA+", aguarde...","",{|| CursorWait(),; 
				nSaldo := SaldoTit((cAlias)->PREFIXO,(cAlias)->NUMERO,(cAlias)->PARCELA,(cAlias)->TIPO,(cAlias)->NATUREZA,IIF(MV_PAR02==1,"P","R"),(cAlias)->CODIGO,1,STOD((cAlias)->VENCREA),MV_PAR01,(cAlias)->LOJA,,(cAlias)->TXMOEDA,2), CursorArrow()})
				
				//MSGALERT((cAlias)->PREFIXO+(cAlias)->NUMERO+(cAlias)->PARCELA+"#"+STR(nSaldo))
                If nSaldo == 0
					(cAlias)->(dbSkip())
					Loop			
                EndIf
            Else
				
				nSaldo := (cAlias)->VALOR
            EndIf
            If (cAlias)->IMPOSTO > 0
				
				nSaldo := nSaldo - (cAlias)->IMPOSTO
            EndIf
            If MV_PAR05 == 2
				
				aLin := {}
				AADD(aLin, ALLTRIM((cAlias)->CODIGO))
				AADD(aLin, ALLTRIM((cAlias)->LOJA))
				AADD(aLin, ALLTRIM((cAlias)->NOME))
				AADD(aLin, ALLTRIM((cAlias)->CONTA))
				AADD(aLin, ALLTRIM((cAlias)->DESCRICAO))
				AADD(aLin, nSaldo)		
				AADD(aLin, STOD((cAlias)->DATA))
				AADD(aLin, STOD((cAlias)->DTCONTABIL))
				AADD(aLin, ALLTRIM((cAlias)->HISTORICO))
				AADD(aLin, STOD((cAlias)->VENCREA))
				AADD(aLin, STOD((cAlias)->BAIXA))
				AADD(aLin, ALLTRIM((cAlias)->PREFIXO))
				AADD(aLin, ALLTRIM((cAlias)->NUMERO))
				AADD(aLin, ALLTRIM((cAlias)->PARCELA))
				AADD(aLin, ALLTRIM((cAlias)->TIPO))
				AADD(aLin, ALLTRIM((cAlias)->NATUREZA))
				AADD(aLin, ALLTRIM((cAlias)->MOEDA))
				AADD(aLin, ALLTRIM((cAlias)->TXMOEDA))
				oExcel:AddRow(cPlano,cTitulo,aLin)
            EndIf
			
			GeraResumo(ALLTRIM((cAlias)->CODIGO), ALLTRIM((cAlias)->NOME), ALLTRIM((cAlias)->CONTA), ALLTRIM((cAlias)->DESCRICAO), nSaldo, 0.00, (cAlias)->VLRORIGINAL)
			(cAlias)->(dbSkip())
        Enddo
    EndIf
	(cAlias)->(dbCloseArea())

	FErase(cAlias+GetDBExtension())
	FErase(cAlias+OrdBagExt())
Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Escreve mes por extenso                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function MesExtenso(v)
	local desc_m

    Do Case
    case v == "01"
		desc_m := "Janeiro"
    case v == "02"
		desc_m := "Fevereiro"
    case v == "03"
		desc_m := "Março"
    case v == "04"
		desc_m := "Abril"
    case v == "05"
		desc_m := "Maio"
    case v == "06"
		desc_m := "Junho"
    case v == "07"
		desc_m := "Julho"
    case v == "08"
		desc_m := "Agosto"
    case v == "09"
		desc_m := "Setembro"
    case v == "10"
		desc_m := "Outubro"
    case v == "11"
		desc_m := "Novembro"
    case v == "12"
		desc_m := "Dezembro"
    EndCase
Return desc_m
