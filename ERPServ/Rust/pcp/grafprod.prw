#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#include "ap5mail.ch"
#INCLUDE "PROTHEUS.CH"

User Function FTGR001()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aDados := {}
Local nz:=0
Local dData
Local oRadio := {"Diario","Mensal","Anual"}
Local oDlg2
Private cQuery2 := ""
Private cTitulo:="Producao - "
Private cPerg := "FTGR01"
Private mv_par03:= 1
Private aGraph := {} // DATA, VALOR
Private cQuery  := ""

Private cArquivo := CriaTrab(,.F.)
Private cDirDocs := MsDocPath() 

validPerg()

If Pergunte("FTGR01",.T.)
	// DIARIO
	If(mv_par03) == 1
		cTitulo+="Diaria"+" x "+"Quantidade"+" - "+AllTrim(SM0->M0_NOME)+"/"+SM0->M0_FILIAL
		// MENSAL
	ElseIf(mv_par03) == 2
		cTitulo+="Mensal"+" x "+"Quantidade"+" - "+AllTrim(SM0->M0_NOME)+"/"+SM0->M0_FILIAL
		// ANUAL
	ElseIf(mv_par03) == 3
		cTitulo+="Anual"+" x "+"Quantidade"+" - "+AllTrim(SM0->M0_NOME)+"/"+SM0->M0_FILIAL
	EndIf
	
	if mv_par04 == 1
		MsgRun("Selecionando os Registros, Aguarde...","",{|| CursorWait(), DADOS1(70,80) ,CursorArrow()})
	endif
	
	if mv_par04 == 2
		MsgRun("Selecionando os Registros, Aguarde...","",{|| CursorWait(), DADOS2(70,80) ,CursorArrow()})
	endif
	
	if mv_par04 == 3
		MsgRun("Selecionando os Registros, Aguarde...","",{|| CursorWait(), DADOS3(70,80) ,CursorArrow()})
	endif
	
	// Chama funcao generica para montagem de grafico
	/*
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³ Funcao generica para montagem de dialog com grafico        ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Parametros³                                                            ³±±
	±±³        01³ ExpC1 = Titulo da Janela                                   ³±±
	±±³        02³ ExpL1 = Flag indicando se inicializa grafico em 3 dimensoes³±±
	±±³        03³ ExpL2 = Flag indicando se mostra menu para mudar caracteris³±±
	±±³          ³ ticas do grafico como tipo e numero de dimensoes (2 ou 3)  ³±±
	±±³        04³ ExpL3 = Indica se muda a cor em cada barra ou faixa de vlr ³±±
	±±³        05³ ExpN1 = Indica o tipo inicial do grafico                   ³±±
	±±³        06³ ExpN2 = Indica a cor inicial dos valores apresentados      ³±±
	
	±±³        07³ ExpA1 = Array com os dados a serem apresentados. Dimensoes:³±±
	±±³          ³ [1] Nome a ser colocado no eixo x (Caracter)               ³±±
	±±³          ³ [2] Valor do eixo y (Numerico)                             ³±±
	
	±±³        08³ ExpC2 = Alias do arquivo de trabalho que contem os dados   ³±±
	
	±±³        09³ ExpA2 = Array com os campos que devem ter o conteudo lido  ³±±
	±±³          ³ [1] Nome do campo que tem os dados do eixo x (Caracter)    ³±±
	±±³          ³ [2] Nome do campo que tem os valores do eixo y (Caracter)  ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	*/
	MatGraph(cTitulo,.F.,.T.,.T.,2,mv_par13,aGraph)
	////////////////////////
	
	IF MV_PAR03 <> 1 
	   RETURN
	ENDIF
	    
	IF MV_PAR04 <> 1 
	   RETURN
	ENDIF
	
	//	dbselectarea("QRYDIA")
	if select("QRYDIA1") > 0
		QRYDIA1->(DBCLOSEAREA())
	ENDIF
	if select("QRYDIA") > 0
		QRYDIA->(dbCloseArea())
	ENDIF
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),'QRYDIA1',.F.,.F.)
	memowrite("c:\grfp1.sql",cQuery)
	TcSetField("QRYDIA1","C2_QUANT" ,"N",14,2)
	TcSetField("QRYDIA1","C2_DATPRF" ,"D")
	
	IF Ma280FLock( "SZJ" , .T. , .F. ) //Tenta obter exclusividade na Tabela
		SZJ->( __dbZap() )              //Limpa todos os registros
		SZJ->( dbCloseArea() )          //Fecha a Area de Trabalho
		ChkFile( "SZJ" )               //Reabre em Modo Compartilhado
	EndIF
	
	dbselectarea("QRYDIA1")
	dbgotop()
	while .not. eof()
		dbselectarea("SZJ")
		reclock("SZJ",.T.)
		zj_filial := xfilial("SZJ")
		if alltrim(str(MV_PAR04,5)) $ '123'
			zj_datprf := QRYDIA1->C2_DATPRF
			zj_quant  := QRYDIA1->c2_quant
		endif
		if alltrim(str(MV_PAR04,5)) $ '2'
			zj_desc   := QRYDIA1->b1_desc
			zj_produto:= QRYDIA1->c2_produto
		endif
		if alltrim(str(MV_PAR04,5)) $ '3'
			zj_op     := QRYDIA1->c2_num
		endif
		msunlock()
		dbcommit()
		
		dbselectarea("QRYDIA1")
		DBSKIP()
	end
	
	aCampos := {}
	dbselectarea("SZJ")
	DO CASE
		CASE MV_PAR04 = 1
			
			AADD(aCampos,{"ZJ_DATPRF","Producao"})
			AADD(aCampos,{"ZJ_QUANT","Quantidade"})
			
		CASE MV_PAR04 = 2
			
			AADD(aCampos,{"ZJ_PRODUTO","Produto"})
			AADD(aCampos,{"ZJ_DATPRF","Producao"})
			AADD(aCampos,{"ZJ_DESC","Descricao"})
			AADD(aCampos,{"ZJ_QUANT","Quantidade"})
			
		CASE MV_PAR04 = 3
			
			AADD(aCampos,{"ZJ_DATPRF","Producao"})
			AADD(aCampos,{"ZJ_OP","Ordem de Producao"})
			AADD(aCampos,{"ZJ_QUANT","Quantidade"})
			
		OTHERWISE
	ENDCASE
	
//	@ 010,010 To 450,550 Dialog oDLG1 Title "MAPA DE PRODUCAO Geral "
	@ 001,001 To 650,250 Dialog oDLG1 Title "MAPA DE PRODUCAO Geral "
//	@ 015,015 TO 220,260 BROWSE "SZJ" FIELDS aCampos object _oTeste
	@ 005,005 TO 300,120 BROWSE "SZJ" FIELDS aCampos object _oTeste
	_oTeste:oBrowse:bLDblClick := {|| _MinhaFuncao(SZJ->ZJ_DATPRF,str(SZJ->ZJ_quant,14,2))}
	
	@ 031,010 Button "Exp Excel" Size 50,10 Action (ExpExcel("SZJ"))

	Activate Dialog oDLG1 
	
	////////////////////////
	dbCloseArea("QRYDIA1")
	dbCloseArea("QRYDIA")
	
	//	EnviaEmail()
EndIf
Return

Static Function DADOS1()

If (mv_par03) == 1
	cQuery := " SELECT SUM(C2_QUANT) C2_QUANT, C2_DATPRF  "
ElseIf (mv_par03) == 2
	cQuery := " SELECT SUM(C2_QUANT) C2_QUANT, SUBSTRING(C2_DATPRF,1,6) C2_DATPRF  "
ElseIf (mv_par03) == 3
	cQuery := " SELECT SUM(C2_QUANT) C2_QUANT, SUBSTRING(C2_DATPRF,1,4) C2_DATPRF  "
EndIf
// INCLUIDA A COLUNA PRODUTO 169, 184 ROGERIO 14-10-08
cquery2 := " SELECT C2_QUANT, C2_DATPRF, C2_PRODUTO, C2_NUM, B1_DESC, C2_OBS "

COMPLPERG()
                           3
If (mv_par03) == 1
	cQuery += " GROUP BY C2_DATPRF"
	cQuery += " ORDER BY C2_DATPRF"
ElseIf (mv_par03) == 2
	cQuery += " GROUP BY SUBSTRING(C2_DATPRF,1,6)"
	cQuery += " ORDER BY SUBSTRING(C2_DATPRF,1,6)"
ElseIf (mv_par03) == 3
	cQuery += " GROUP BY SUBSTRING(C2_DATPRF,1,4)"
	cQuery += " ORDER BY SUBSTRING(C2_DATPRF,1,4)"
EndIf

cquery2 += " ORDER BY C2_DATPRF, C2_PRODUTO, C2_NUM, B1_DESC "

memowrite("C:\teste1.SQL",cQuery)
TcQuery cQuery New Alias("QRYDIA")
If (mv_par03) == 1
	TCSETFIELD("QRYDIA","C2_DATPRF","D")
EndIf

dbSelectArea("QRYDIA")

While ! EOF()
	If mv_par03 == 1
		aAdd(aGraph,{DTOC(C2_DATPRF), C2_QUANT})
	ElseIf mv_par03 ==2
		aAdd(aGraph,{SubStr(C2_DATPRF,5,2)+"/"+SubStr(C2_DATPRF,1,4), C2_QUANT})
	Else
		aAdd(aGraph,{C2_DATPRF, C2_QUANT})
	EndIf
	dbSkip()
End
dbCloseArea("QRYDIA")
Return

Static Function DADOS2()

If (mv_par03) == 1
	cQuery := " SELECT SUM(C2_QUANT) C2_QUANT, C2_DATPRF, C2_PRODUTO C2_PRODUTO  "
ElseIf (mv_par03) == 2
	cQuery := " SELECT SUM(C2_QUANT) C2_QUANT, SUBSTRING(C2_DATPRF,1,6) C2_DATPRF, C2_PRODUTO C2_PRODUTO  "
ElseIf (mv_par03) == 3
	cQuery := " SELECT SUM(C2_QUANT) C2_QUANT, SUBSTRING(C2_DATPRF,1,4) C2_DATPRF, C2_PRODUTO C2_PRODUTO  "
EndIf

cQuery2 := " SELECT C2_QUANT, C2_DATPRF, C2_PRODUTO C2_PRODUTO  "

COMPLPERG()

If (mv_par03) == 1
	cQuery += " GROUP BY C2_DATPRF, C2_PRODUTO , B1_COD, B1_DESC "
	cQuery += " ORDER BY C2_DATPRF, C2_PRODUTO , B1_COD, B1_DESC "
ElseIf (mv_par03) == 2
	cQuery += " GROUP BY SUBSTRING(C2_DATPRF,1,6), C2_PRODUTO,  B1_COD, B1_DESC "
	cQuery += " ORDER BY SUBSTRING(C2_DATPRF,1,6), C2_PRODUTO,  B1_COD, B1_DESC "
ElseIf (mv_par03) == 3
	cQuery += " GROUP BY SUBSTRING(C2_DATPRF,1,4), C2_PRODUTO,  B1_COD, B1_DESC "
	cQuery += " ORDER BY SUBSTRING(C2_DATPRF,1,4), C2_PRODUTO,  B1_COD, B1_DESC "
EndIf

cQuery2 += " ORDER BY C2_DATPRF, C2_PRODUTO , B1_COD, B1_DESC "

memowrite("C:\teste2.SQL",cQuery)
TcQuery cQuery New Alias("QRYDIA")
If (mv_par03) == 1
	TCSETFIELD("QRYDIA","C2_DATPRF","D")
EndIf

dbSelectArea("QRYDIA")

While ! EOF()
	If mv_par03 == 1
//		aAdd(aGraph,{DTOC(C2_DATPRF) +"-"+  ALLTRIM(C2_PRODUTO) +"."+ CHR(13)+CHR(10)+ B1_DESC, C2_QUANT, C2_PRODUTO })
		aAdd(aGraph,{DTOC(C2_DATPRF) +"-"+  ALLTRIM(C2_PRODUTO) +"."+ B1_DESC, C2_QUANT, C2_PRODUTO })
	ElseIf mv_par03 ==2
//		aAdd(aGraph,{SubStr(C2_DATPRF,5,2)+"/"+SubStr(C2_DATPRF,1,4) +"-"+  ALLTRIM(C2_PRODUTO) +"."+ CHR(13)+CHR(10)+ B1_DESC, C2_QUANT, C2_PRODUTO })
		aAdd(aGraph,{SubStr(C2_DATPRF,5,2)+"/"+SubStr(C2_DATPRF,1,4) +"-"+  ALLTRIM(C2_PRODUTO) +"."+ B1_DESC, C2_QUANT, C2_PRODUTO })
	Else
//		aAdd(aGraph,{SubStr(C2_DATPRF,1,4) +"-"+ALLTRIM(C2_PRODUTO) +"."+ CHR(13)+CHR(10)+ B1_DESC, C2_QUANT, C2_PRODUTO })
		aAdd(aGraph,{SubStr(C2_DATPRF,1,4) +"-"+ALLTRIM(C2_PRODUTO) +"."+ B1_DESC, C2_QUANT, C2_PRODUTO })
	EndIf
	dbSkip()
End
dbCloseArea("QRYDIA")
Return

Static Function DADOS3()

If (mv_par03) == 1
	cQuery := " SELECT SUM(C2_QUANT) C2_QUANT, C2_DATPRF, C2_NUM C2_NUM  "
ElseIf (mv_par03) == 2
	cQuery := " SELECT SUM(C2_QUANT) C2_QUANT, SUBSTRING(C2_DATPRF,1,6) C2_DATPRF, C2_NUM C2_NUM  "
ElseIf (mv_par03) == 3
	cQuery := " SELECT SUM(C2_QUANT) C2_QUANT, SUBSTRING(C2_DATPRF,1,4) C2_DATPRF, C2_NUM C2_NUM  "
EndIf

cQuery2 := " SELECT C2_QUANT, C2_DATPRF, C2_NUM C2_NUM  "

COMPLPERG()

If (mv_par03) == 1
	cQuery += " GROUP BY C2_DATPRF, C2_NUM "
	cQuery += " ORDER BY C2_DATPRF, C2_NUM "
ElseIf (mv_par03) == 2
	cQuery += " GROUP BY SUBSTRING(C2_DATPRF,1,6), C2_NUM "
	cQuery += " ORDER BY SUBSTRING(C2_DATPRF,1,6), C2_NUM "
ElseIf (mv_par03) == 3
	cQuery += " GROUP BY SUBSTRING(C2_DATPRF,1,4), C2_NUM "
	cQuery += " ORDER BY SUBSTRING(C2_DATPRF,1,4), C2_NUM "
EndIf

cQuery2 += " ORDER BY C2_DATPRF, C2_NUM "

memowrite("C:\teste3.SQL",cQuery)
TcQuery cQuery New Alias("QRYDIA")
If (mv_par03) == 1
	TCSETFIELD("QRYDIA","C2_DATPRF","D")
EndIf

dbSelectArea("QRYDIA")

While ! EOF()
	If mv_par03 == 1
		aAdd(aGraph,{DTOC(C2_DATPRF) +" - "+  C2_NUM, C2_QUANT, C2_NUM })
	ElseIf mv_par03 ==2
		aAdd(aGraph,{SubStr(C2_DATPRF,5,2)+"/"+SubStr(C2_DATPRF,1,4) +" - "+  C2_NUM, C2_QUANT, C2_NUM })
	Else
		aAdd(aGraph,{SubStr(C2_DATPRF,1,4) +" - "+  C2_NUM, C2_QUANT, C2_NUM })
	EndIf
	dbSkip()
End
dbCloseArea("QRYDIA")

Return

STATIC FUNCTION COMPLPERG()

cQuery += IIF(MV_PAR04 = 2," , B1_COD, SUBSTRING(B1_DESC,1,12) B1_DESC ","")+ " FROM SC2020 "
cQuery += " INNER JOIN SB1020 ON C2_PRODUTO = B1_COD "
cQuery += " WHERE SB1020.D_E_L_E_T_ <> '*' AND  SC2020.D_E_L_E_T_ <> '*' AND C2_QUANT BETWEEN  "+STR(mv_par11,14,2)+" AND "+STR(mv_par12,14,2)+" "

IF MV_PAR09 = 3
	cQuery += " "
ELSEIF MV_PAR09 = 1
	cQuery += " AND C2_TPOP IN ('F') "
ELSEIF MV_PAR09 = 2
	cQuery += " AND C2_TPOP IN ('P') "
ENDIF
IF MV_PAR10 = 3
	cQuery += " "
ELSEIF MV_PAR10 = 1
	cQuery += " AND C2_QUJE <> 0 "
ELSEIF MV_PAR10 = 2
	cQuery += " AND C2_QUJE = 0 "
ENDIF
cQuery += " AND C2_PRODUTO BETWEEN  '"+(mv_par05)+"' AND '"+(mv_par06)+"' "
cQuery += " AND C2_DATPRF BETWEEN  '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' AND SC2020.D_E_L_E_T_ <> '*' "
cQuery += " AND C2_NUM BETWEEN  '"+(mv_par07)+"' AND '"+(mv_par08)+"' "
cQuery += " AND SUBSTRING(C2_PRODUTO,1,2) NOT IN ('91') " 
// COMPLETAR QUERY 2

cQuery2 += IIF(MV_PAR04 = 2," , B1_COD, SUBSTRING(B1_DESC,1,12) B1_DESC ","")+ " FROM SC2020 "
cQuery2 += " INNER JOIN SB1020 ON C2_PRODUTO = B1_COD "
cQuery2 += " WHERE SB1020.D_E_L_E_T_ <> '*' AND  SC2020.D_E_L_E_T_ <> '*' AND C2_QUANT BETWEEN  "+STR(mv_par11,14,2)+" AND "+STR(mv_par12,14,2)+" "

IF MV_PAR09 = 3
	cQuery2 += " "
ELSEIF MV_PAR09 = 1
	cQuery2 += " AND C2_TPOP IN ('F') "
ELSEIF MV_PAR09 = 2
	cQuery2 += " AND C2_TPOP IN ('P') "
ENDIF
IF MV_PAR10 = 3
	cQuery2 += " "
ELSEIF MV_PAR10 = 1
	cQuery2 += " AND C2_QUJE <> 0 "
ELSEIF MV_PAR10 = 2
	cQuery2 += " AND C2_QUJE = 0 "
ENDIF
cQuery2 += " AND C2_PRODUTO BETWEEN  '"+(mv_par05)+"' AND '"+(mv_par06)+"' "
cQuery2 += " AND C2_DATPRF BETWEEN  '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"' AND SC2020.D_E_L_E_T_ <> '*' "
cQuery2 += " AND C2_NUM BETWEEN  '"+(mv_par07)+"' AND '"+(mv_par08)+"' "
cQuery2 += " AND SUBSTRING(C2_PRODUTO,1,2) NOT IN ('91') " 
// ALTERAR PARA CRIAR FILTRO DE MAIS PRODUTOS
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ENVIAEMAILºAutor  ³Microsiga           º Data ³  12/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ENVIAEMAIL()

Local lResult   := .f.				// Resultado da tentativa de comunicacao com servidor de E-Mail
Local cTitulo1

cDestin := "EMAIL@DOMINIO.COM.BR"
cTitulo1:= "Aviso de visualização"
cMensagem:= "O Gráfico "+cTitulo+" foi gerado pelo usuario "+SUBSTR(cUsuario,7,15);
+"no dia "+DTOC(DDATABASE)+" as "+SubStr(Time(),1,5)
cAnexo:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tenta conexao com o servidor de E-Mail ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CONNECT SMTP                         ;
SERVER 	 GetMV("MV_RELSERV"); 	// Nome do servidor de e-mail
ACCOUNT  GetMV("MV_RELACNT"); 	// Nome da conta a ser usada no e-mail
PASSWORD GetMV("MV_RELPSW") ; 	// Senha
RESULT   lResult             	// Resultado da tentativa de conexão

If !lResult
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao foi possivel estabelecer conexao com o servidor ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA170_01") 	// _cErro := MailGetErr()
	
Else
	
	SEND MAIL;
	FROM 		GetMV("MV_RELACNT");
	TO 		cDestin;
	SUBJECT 	cTitulo;
	BODY 		cMensagem;
	RESULT 	lResult
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Finaliza conexao com o servidor de E-Mail ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DISCONNECT SMTP SERVER
	
EndIf

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTGR001   ºAutor  ³Microsiga           º Data ³  12/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ValidPerg()
return
/*
Private i,j
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}
// Grupo/Ordem/Pergunta/Perg.Espanhol/Perg.Ingles/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/DefSPA1/DefIng1/Cnt01/Var02/Def02/DefSPA2/DefIng2/Cnt02/Var03/Def03/DefSPA3/DefIng3/Cnt03/Var04/Def04/DefSPA4/DefIng4/Cnt04/Var05/Def05/DefSPA5/DefIng5/Cnt05/Alias/Grupo
AADD(aRegs,{cPerg,"01","Da Entrega ?","","","mv_ch01","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Ate a Entrega ?","","","mv_ch02","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Periodo ?","","",        "mv_ch03","C",01,0,0,"C","","mv_par03","Diario","","","","","Mensal ","","","","","Anual","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04","Peso/Produto/OP ?","","","mv_ch04","C",01,0,0,"C","","mv_par04","Peso"  ,"","","","","Produto","","","","","OP","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05","Do Produto ?","","","mv_ch05","C",15,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06","Ate o Produto ?","","","mv_ch06","C",15,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07","Da OP ?","","","mv_ch07","C",6,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"08","Ate a OP ?","","","mv_ch08","C",6,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"09","Situacao da OP ?","","","mv_ch09","C",01,0,0,"C","","mv_par09","Firme"  ,"","","","","Prevista","","","","","Ambos","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"10","Comprometimento ?","","","mv_ch10","C",01,0,0,"C","","mv_par10","Produzido"  ,"","","","","A Produzir","","","","","Ambos","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"11","Da Capacidade ?","","","mv_ch11","N",12,4,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"12","Ate a Capacidade ?","","","mv_ch12","N",12,4,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"13","Cor do Grafico","","","mv_ch13","N",1,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.t.)
		For j:=1 to len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Next
		MsUnlock()
		dbCommit()
	Endif
Next
Return
*/
///////////////////////////////////////////////////////////////////////////////////////////

STATIC FUNCTION _MinhaFuncao(DATAFILTRO,peso)
// ANALISAR CONCATENACAO
////////////////////////

//	dbselectarea("QRYDIA")

if select("QRYDIA2") > 0 
   QRYDIA2->(dbclosearea())
endif                 

cQuery2 := ChangeQuery(cQuery2)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery2),'QRYDIA2',.F.,.F.)
memowrite("c:\grfp2.sql",cQuery2)
TcSetField("QRYDIA2","C2_QUANT" ,"N",14,2)
TcSetField("QRYDIA2","C2_DATPRF" ,"D")

IF Ma280FLock( "SZK" , .T. , .F. ) //Tenta obter exclusividade na Tabela
	SZK->( __dbZap() )              //Limpa todos os registros
	SZK->( dbCloseArea() )          //Fecha a Area de Trabalho
	ChkFile( "SZK" )               //Reabre em Modo Compartilhado
EndIF

dbselectarea("QRYDIA2")
dbgotop()
while .not. eof()                      
	
	IF DATAFILTRO <> QRYDIA2->C2_DATPRF
	   DBSKIP()
	   LOOP	
	ENDIF        
	
   	dbselectarea("SZK")
	reclock("SZK",.T.)
	zK_filial := xfilial("SZK")
	if alltrim(str(MV_PAR04,5)) $ '123'
		zK_datprf := QRYDIA2->C2_DATPRF
		zK_quant  := QRYDIA2->c2_quant
		ZK_PRODUTO:= QRYDIA2->c2_PRODUTO // ROGERIO - 14-10-08 - INCLUIDA A OPCAO DE PRODUTO
		ZK_OP     := QRYDIA2->c2_NUM      // ROGERIO - 14-10-08 - INCLUIDA A OPCAO DE PRODUTO
		zK_desc   := QRYDIA2->b1_desc
		zK_obs    := QRYDIA2->c2_obs
		
	endif
	if alltrim(str(MV_PAR04,5)) $ '2'
		zK_desc   := QRYDIA2->b1_desc
		zK_produto:= QRYDIA2->c2_produto
	endif
	if alltrim(str(MV_PAR04,5)) $ '3'
		zK_op     := QRYDIA2->c2_num
	endif
	msunlock()
	dbcommit()
	
	dbselectarea("QRYDIA2")
	DBSKIP()
end

aCampos := {}
dbselectarea("SZK")
DO CASE
	CASE MV_PAR04 = 1
		
		AADD(aCampos,{"ZK_DATPRF","Producao"})
		AADD(aCampos,{"ZK_QUANT","Quantidade"})
		AADD(aCampos,{"ZK_PRODUTO","Produto"})
		AADD(aCampos,{"ZK_OP","Ordem de Producao"})
		AADD(aCampos,{"ZK_DESC","Produto"})
		AADD(aCampos,{"ZK_OBS","Observacoes"})
		
	CASE MV_PAR04 = 2
		
		AADD(aCampos,{"ZK_PRODUTO","Produto"})
		AADD(aCampos,{"ZK_DATPRF","Producao"})
		AADD(aCampos,{"ZK_DESC","Descricao"})
		AADD(aCampos,{"ZK_QUANT","Quantidade"})
		
	CASE MV_PAR04 = 3
		
		AADD(aCampos,{"ZK_DATPRF","Producao"})
		AADD(aCampos,{"ZK_OP","Ordem de Producao"})
		AADD(aCampos,{"ZK_QUANT","Quantidade"})
		
	OTHERWISE
ENDCASE

@ 010,010 To 500,820 Dialog oDLG2 Title "Ordens de Producao Dia: "+dtoc(datafiltro)+ " Kilos : " + peso
@ 015,005 TO 220,400 BROWSE "SZK" FIELDS aCampos object _oTeste2
_oTeste2:oBrowse:bLDblClick := {|| _MFunc2(SZK->ZK_OP, szk->zk_produto)}

@ 023,040 Button "Exp Excel" Size 50,10 Action (ExpExcel("SZK"))

Activate Dialog oDLG2 Centered

////////////////////////

//	EnviaEmail()
//
return .t.

STATIC FUNCTION _MFunc2(Numop,produto)
// ANALISAR CONCATENACAO
////////////////////////

//	dbselectarea("QRYDIA")

if select("QRYDIA3") > 0 
   QRYDIA3->(dbclosearea())
endif                 

cquery3 := " SELECT C6_CLI, C6_ENTREG, C6_QTDVEN, C6_NUM FROM SC6020 WHERE C6_NUMOP = '"+ALLTRIM(NUMOP)+"' AND D_E_L_E_T_ = ' ' "

cQuery3 := ChangeQuery(cQuery3)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery3),'QRYDIA3',.F.,.F.)
memowrite("c:\grfp2.sql",cQuery3)
TcSetField("QRYDIA3","C6_QTDVEN" ,"N",14,2)
TcSetField("QRYDIA3","C6_ENTREG" ,"D")
sb1->(dbseek(xfilial("SB1")+produto))
IF Ma280FLock( "SZL" , .T. , .F. ) //Tenta obter exclusividade na Tabela
	SZL->( __dbZap() )              //Limpa todos os registros
	SZL->( dbCloseArea() )          //Fecha a Area de Trabalho
	ChkFile( "SZL" )               //Reabre em Modo Compartilhado
EndIF

dbselectarea("QRYDIA3")
dbgotop()
while .not. eof()                      
	
   	dbselectarea("SZL")
	reclock("SZL",.T.)
	zL_filial := xfilial("SZL")
	if alltrim(str(MV_PAR04,5)) $ '123'
		zl_pedido := QRYDIA3->C6_NUM
		zL_ENTREG := QRYDIA3->C6_ENTREG
		zL_qTDVEN := QRYDIA3->c6_qtDVEN
		ZL_CLIENTE:= QRYDIA3->c6_CLI // ROGERIO - 14-10-08 - INCLUIDA A OPCAO DE PRODUTO
		SA1->(DBSEEK(XFILIAL("SA1")+QRYDIA3->c6_CLI))
		ZL_NOMCLI := SA1->A1_NOME      // ROGERIO - 14-10-08 - INCLUIDA A OPCAO DE PRODUTO
	endif
	msunlock()
	dbcommit()
	
	dbselectarea("QRYDIA3")
	DBSKIP()
end

aCampos := {}
dbselectarea("SZL")
DO CASE
	CASE MV_PAR04 = 1
		AADD(aCampos,{"ZL_PEDIDO","Pedido"})
		AADD(aCampos,{"ZL_ENTREG","Entrega"})
		AADD(aCampos,{"ZL_QTDVEN","Quant Pedido"})
		AADD(aCampos,{"ZL_CLIENTE","Codigo"})
		AADD(aCampos,{"ZL_NOMCLI","Nome"})
	
	OTHERWISE
ENDCASE

@ 020,010 To 450,550 Dialog oDLG3 Title "Clientes Da Ordem de Producao: "+numop + " Produto: "+produto+ " - "+sb1->b1_desc
@ 025,005 TO 220,260 BROWSE "SZL" FIELDS aCampos object _oTeste3
_oTeste3:oBrowse:bLDblClick := {|| _MFunc3()}

@ 350,400 Button "Sair" Size 50,10 Action (Close(oDlg3))
Activate Dialog oDLG3 Centered

////////////////////////

//	EnviaEmail()
//
RETURN                                    

static function _mfunc3()
msgalert("Tecle Esc para sair para o nivel anterior")
return

STATIC FUNCTION EXPEXCEL(AREA)
Local cPath	   := AllTrim(GetTempPath())
Local oExcelApp
Local cArquivo := "OPS"
dbSelectArea(AREA)             
X := cDirDocs+"\"+cArquivo+".DBF"
COPY TO &X VIA "DBFCDXADS"
CpyS2T( cDirDocs+"\"+cArquivo+".DBF" , cPath, .T. ) 
////
If ! ApOleClient( 'MsExcel' )
  MsgStop('MsExcel nao instalado') 
  Return Nil
EndIf
oExcelApp := MsExcel():New()
msgalert("Abrir Arquivo: "+cPath+cArquivo+".DBF")
oExcelApp:WorkBooks:Open( cPath+cArquivo+".DBF" ) // Abre uma planilha  
oExcelApp:SetVisible(.T.)
Return Nil

