#INCLUDE "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#include "ap5mail.ch"
#INCLUDE "PROTHEUS.CH"

User Function FTGR001()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local aDados := {}
Local nz:=0
Local dData
Local oRadio := {"Diario","Mensal","Anual"}
Local oDlg2
Private cTitulo:="Producao - "
Private cPerg := "FTGR01"
Private mv_par03:= 1
Private aGraph := {} // DATA, VALOR

Private cQuery := ""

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
	ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
	ฑฑณDescri…o ณ Funcao generica para montagem de dialog com grafico        ณฑฑ
	ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
	ฑฑณParametrosณ                                                            ณฑฑ
	ฑฑณ        01ณ ExpC1 = Titulo da Janela                                   ณฑฑ
	ฑฑณ        02ณ ExpL1 = Flag indicando se inicializa grafico em 3 dimensoesณฑฑ
	ฑฑณ        03ณ ExpL2 = Flag indicando se mostra menu para mudar caracterisณฑฑ
	ฑฑณ          ณ ticas do grafico como tipo e numero de dimensoes (2 ou 3)  ณฑฑ
	ฑฑณ        04ณ ExpL3 = Indica se muda a cor em cada barra ou faixa de vlr ณฑฑ
	ฑฑณ        05ณ ExpN1 = Indica o tipo inicial do grafico                   ณฑฑ
	ฑฑณ        06ณ ExpN2 = Indica a cor inicial dos valores apresentados      ณฑฑ
	
	ฑฑณ        07ณ ExpA1 = Array com os dados a serem apresentados. Dimensoes:ณฑฑ
	ฑฑณ          ณ [1] Nome a ser colocado no eixo x (Caracter)               ณฑฑ
	ฑฑณ          ณ [2] Valor do eixo y (Numerico)                             ณฑฑ
	
	ฑฑณ        08ณ ExpC2 = Alias do arquivo de trabalho que contem os dados   ณฑฑ
	
	ฑฑณ        09ณ ExpA2 = Array com os campos que devem ter o conteudo lido  ณฑฑ
	ฑฑณ          ณ [1] Nome do campo que tem os dados do eixo x (Caracter)    ณฑฑ
	ฑฑณ          ณ [2] Nome do campo que tem os valores do eixo y (Caracter)  ณฑฑ
	ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
	*/
	MatGraph(cTitulo,.F.,.T.,.T.,2,mv_par13,aGraph)
////////////////////////

//	dbselectarea("QRYDIA")

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),'QRYDIA1',.F.,.F.)                                       	
    memowrite("C:\TESTE.SQL",cQuery) 
	TcSetField("QRYDIA1","C2_QUANT" ,"N",14,2)
	TcSetField("QRYDIA1","C2_DATPRF" ,"D")

	aCampos := {}       
	dbselectarea("QRYDIA1")
	DO CASE
		CASE MV_PAR04 = 1
			
			AADD(aCampos,{"C2_DATPRF","Entrega"})
			AADD(aCampos,{"C2_QUANT","Quantidade"})
			
		CASE MV_PAR04 = 2
			
			AADD(aCampos,{"C2_PRODUTO","Produto"})
			AADD(aCampos,{"C2_DATPRF","Entrega"})
			AADD(aCampos,{"B1_DESC","Descricao"})
			AADD(aCampos,{"C2_QUANT","Quantidade"})
			
		CASE MV_PAR04 = 3
			
			AADD(aCampos,{"C2_DATPRF","Entrega"})
			AADD(aCampos,{"C2_NUM","Ordem de Producao"})
			AADD(aCampos,{"C2_QUANT","Quantidade"})
			
		OTHERWISE
	ENDCASE
	
	@ 010,010 To 450,550 Dialog oDLG1 Title "MAPA DE PRODUCAO"

    @ 015,015 TO 220,260 BROWSE "QRYDIA1" FIELDS aCampos //object _oTeste
//    _oTeste:oBrowse:bLDblClick := {|| _MinhaFuncao()}

	@ 350,400 Button "Sair" Size 50,10 Action (Close(oDlg1))
	Activate Dialog oDLG1 Centered
	dbCloseArea("QRYDIA1")
	dbCloseArea("QRYDIA")

////////////////////////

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

COMPLPERG()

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
memowrite("C:\teste2.SQL",cQuery)
TcQuery cQuery New Alias("QRYDIA")
If (mv_par03) == 1
	TCSETFIELD("QRYDIA","C2_DATPRF","D")
EndIf

dbSelectArea("QRYDIA")

While ! EOF()
	If mv_par03 == 1
		aAdd(aGraph,{DTOC(C2_DATPRF) +"-"+  ALLTRIM(C2_PRODUTO) +"."+ CHR(13)+CHR(10)+ B1_DESC, C2_QUANT, C2_PRODUTO })
	ElseIf mv_par03 ==2
		aAdd(aGraph,{SubStr(C2_DATPRF,5,2)+"/"+SubStr(C2_DATPRF,1,4) +"-"+  ALLTRIM(C2_PRODUTO) +"."+ CHR(13)+CHR(10)+ B1_DESC, C2_QUANT, C2_PRODUTO })
	Else
		aAdd(aGraph,{SubStr(C2_DATPRF,1,4) +"-"+ALLTRIM(C2_PRODUTO) +"."+ CHR(13)+CHR(10)+ B1_DESC, C2_QUANT, C2_PRODUTO })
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณENVIAEMAILบAutor  ณMicrosiga           บ Data ณ  12/12/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ENVIAEMAIL()

Local lResult   := .f.				// Resultado da tentativa de comunicacao com servidor de E-Mail
Local cTitulo1

cDestin := "EMAIL@DOMINIO.COM.BR"
cTitulo1:= "Aviso de visualiza็ใo"
cMensagem:= "O Grแfico "+cTitulo+" foi gerado pelo usuario "+SUBSTR(cUsuario,7,15);
+"no dia "+DTOC(DDATABASE)+" as "+SubStr(Time(),1,5)
cAnexo:= ""


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Tenta conexao com o servidor de E-Mail ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CONNECT SMTP                         ;
SERVER 	 GetMV("MV_RELSERV"); 	// Nome do servidor de e-mail
ACCOUNT  GetMV("MV_RELACNT"); 	// Nome da conta a ser usada no e-mail
PASSWORD GetMV("MV_RELPSW") ; 	// Senha
RESULT   lResult             	// Resultado da tentativa de conexใo

If !lResult
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Nao foi possivel estabelecer conexao com o servidor ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Help(" ",1,"ACAA170_01") 	// _cErro := MailGetErr()
	
Else
	
	SEND MAIL;
	FROM 		GetMV("MV_RELACNT");
	TO 		cDestin;
	SUBJECT 	cTitulo;
	BODY 		cMensagem;
	RESULT 	lResult
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Finaliza conexao com o servidor de E-Mail ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DISCONNECT SMTP SERVER
	
EndIf

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTGR001   บAutor  ณMicrosiga           บ Data ณ  12/10/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ValidPerg()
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

AADD(aRegs,{cPerg,"13","Cor do Grafico","","","mv_ch12","N",1,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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

RETURN

///////////////////////////////////////////////////////////////////////////////////////////

STATIC FUNCTION _MinhaFuncao()
    IF MV_PAR04 = 1
	msgalert("teste "+DTOC(QRYDIA1->C2_DATPRF)+" "+str(QRYDIA1->C2_QUANT,14,2))
    ELSEIF MV_PAR04 = 2
	msgalert("teste "+QRYDIA1->C2_PRODUTO+" "+str(QRYDIA1->C2_QUANT,14,2))
    ELSEIF MV_PAR04 = 3
	msgalert("teste "+QRYDIA1->C2_NUM+" "+str(QRYDIA1->C2_QUANT,14,2))
    ENDIF
return .t.
