#Include "RwMake.Ch"
#Include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ JORNAL   º Autor ³ Cesar Chena        º Data ³  02/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Novos Projetos - Jornal do Projeto            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP10 - Rust Engenharia                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Jornal()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL wnrel
LOCAL Tamanho  := "P"
LOCAL cDesc1   := "Jornal do Projeto"
LOCAL cDesc2   := ""
LOCAL cDesc3   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo Private padrao de todos os relatorios         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE nomeprog := "JORNAL"
PRIVATE aReturn  := { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 1, 2, 1, "",1 }
PRIVATE nLastKey := 0
PRIVATE cPerg	:= "JORNAL"
PRIVATE titulo   := "Jornal do Projeto"

cString := "SZP"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PRIVATE li := 70 ,m_pag := 1

AjustaSx1()
If ! Pergunte(cPerg,.T.)
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,Tamanho)

If nLastKey = 27
	Set Filter To
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| R440Imp(@lEnd,tamanho,wnrel,cString)},Titulo)

Return .T.

****************************************************
Static Function R440Imp(lEnd,tamanho,wnrel,cString)

LOCAL nCntImpr := 0
LOCAL cRodaTxt := ""
LOCAL nTipo    := 0
LOCAL cabec1,cabec2,cabec3
LOCAL cQUERY := cALIASTOP := ""
LOCAL _nLCCALC := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os Cabecalhos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cabec1 := "0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789"
//cabec1 := "0       1         2         3         4         5         6         7         8         9         0         1         3         4         5         6         7         8         9         0         1         3         4         "

//cabec1 := "Periodo de:  "+dtoc(mv_par03)+ " até: "+dtoc(mv_par04)+ "          Produto de:  "+(mv_par01)+ "  até:  " +(mv_par02)+"          Fornecedor de:  "+(mv_par05)+ "  até:  " +(mv_par06)
//cabec1 := "Cod     Cliente                      Lj  Est Municipio        Prod       Descrição                         UM       Quant      MO     Custo       Custo      Preço        Valor         IPI        ICM      Margem    Margem"
cabec1 := ""
//cabec2 := "                                                                                                                                       Unit       Total      Venda        Total                                %        R$ "
cabec2 := ""

cAliasTop1 := GetNextAlias()

/*
SELECT ZP_NUM, ZP_DTINCLU, ZP_NOME, ZP_UFPROJ, ZP_CLIENTE, ZP_LOJA, ZP_ORIGEM, ZP_DTINI, ZP_DTFIM, ZP_VALINV, ZP_VALPRJ, ZP_GERTE, ZP_DESCRIC, ZP_STATUS, ZP_USER, ZP_DATAALT, ZP_HORAALT, ZP_PRIORID, ZP_GERTE2
FROM SZP010 
WHERE SZP010.D_E_L_E_T_ <> '*' --AND ZP_NUM = '000001'  
ORDER BY ZP_NUM
*/

cQuery1 := " SELECT ZP_NUM, ZP_DTINCLU, ZP_NOME, ZP_UFPROJ, ZP_CLIENTE, ZP_LOJA, ZP_ORIGEM, ZP_DTINI, ZP_DTFIM, ZP_VALINV, ZP_VALPRJ, ZP_GERTE, ZP_DESCRIC,"
cQuery1 += " ZP_STATUS, ZP_USER, ZP_DATAALT, ZP_HORAALT, ZP_PRIORID, ZP_GERTE1, ZP_GERTE2"
cQuery1 += " FROM " +retsqlname("SZP") 
cQuery1 += " WHERE " +retsqlname("SZP")+".D_E_L_E_T_ <> '*' "
cQuery1 += " AND ZP_NUM >= '"+(MV_PAR01)+"' AND ZP_NUM <= '"+(MV_PAR02)+"' "  
cQuery1 += " AND ZP_CLIENTE >= '"+(MV_PAR03)+"' AND ZP_CLIENTE <= '"+(MV_PAR05)+"' "  
cQuery1 += " AND ZP_LOJA >= '"+(MV_PAR04)+"' AND ZP_LOJA <= '"+(MV_PAR06)+"' "
cQuery1 += " AND ((ZP_DTINI >= '"+DTOS(MV_PAR07)+"' AND ZP_DTINI <= '"+DTOS(MV_PAR08)+"') OR (ZP_DTINI = '')) "
cQuery1 += " AND ((ZP_DTFIM >= '"+DTOS(MV_PAR09)+"' AND ZP_DTFIM <= '"+DTOS(MV_PAR10)+"') OR (ZP_DTFIM = '')) "
If alltrim(MV_PAR11)<>""
	cQuery1 += " AND (ZP_ORIGEM = '"+(MV_PAR11)+"' "
	cQuery1 += " OR ZP_NUM = '"+(MV_PAR11)+"') "
Endif
If alltrim(MV_PAR12)<>""
	cQuery1 += " AND ZP_GERTE = '"+(MV_PAR12)+"' "
Endif
If alltrim(MV_PAR12)<>""
	cQuery1 += " AND ZP_GERTE1 = '"+(MV_PAR12)+"' "
Endif
If alltrim(MV_PAR12)<>""
	cQuery1 += " AND ZP_GERTE2 = '"+(MV_PAR12)+"' "
Endif
If alltrim(MV_PAR13)<>""
	cQuery1 += " AND ZP_UFPROJ = '"+(MV_PAR13)+"' "
Endif
If alltrim(MV_PAR14)<>""
	cQuery1 += " AND ZP_STATUS = '"+(MV_PAR14)+"' "
Endif
cQuery1 += " ORDER BY ZP_NUM"

//msgstop(cQuery1)

/*
SELECT ZP_NUM, ZP_DTINCLU, ZP_NOME, ZP_UFPROJ, ZP_CLIENTE, ZP_LOJA, ZP_ORIGEM, ZP_DTINI, ZP_DTFIM, ZP_VALINV, ZP_VALPRJ, ZP_GERTE, ZP_DESCRIC, ZP_STATUS, ZP_USER, ZP_DATAALT, ZP_HORAALT, ZP_PRIORID, ZP_GERTE2
FROM SZP010 
WHERE SZP010.D_E_L_E_T_ <> '*'  
ORDER BY ZP_NUM
*/

//memowrite("c:\FatXCliente.sql",cQuery1)
//dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

cQuery := ChangeQuery(cQuery1)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasTop1,.T.,.T.)  

dbSelectArea(cAliasTop1) 

SETREGUA(RecCount())
DBGOTOP()

// imprime dados do projeto

While !Eof()

	If lEnd
		@PROW()+1,001 PSAY "CANCELADO PELO OPERADOR"
		Exit
	Endif
	
	IncRegua()
	
	If li > 35
		li := 7
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
	EndIf
	
	@ li,0000  PSAY  "Projeto: "+(cALIASTOP1)->ZP_NUM + " - " + (cALIASTOP1)->ZP_NOME
	li := li + 2
	@ li,0000  PSAY  oemtoansi("Data de Inclusão: ")
	@ li,0018  PSAY  stod((cALIASTOP1)->ZP_DTINCLU)
	@ li,0034  PSAY  "Estado: "+(cALIASTOP1)->ZP_UFPROJ
	li := li + 2
	@ li,0000  PSAY  "Cod.Cliente: "+(cALIASTOP1)->ZP_CLIENTE + "/"+(cALIASTOP1)->ZP_LOJA + " - " + POSICIONE("SZQ",1,XFILIAL("SZQ")+(cALIASTOP1)->ZP_CLIENTE+(cALIASTOP1)->ZP_LOJA,"ZQ_NOME")  
	li := li + 2
	@ li,0000  PSAY  "Projeto Origem: "+(cALIASTOP1)->ZP_ORIGEM + " - " + POSICIONE("SZP",1,XFILIAL("SZP")+(cALIASTOP1)->ZP_ORIGEM,"ZP_NOME")    
	li := li + 2
	@ li,0000  PSAY  "Data Inicio Projeto: " 
	@ li,0021  PSAY   stod((cALIASTOP1)->ZP_DTINI) 
	@ li,0035  PSAY   "Data Fim Projeto: " 
	@ li,0053  PSAY   stod((cALIASTOP1)->ZP_DTFIM)
	li := li + 2
	@ li,0000  PSAY  "Valor Investimento: " 
	@ li,0024  PSAY  (cALIASTOP1)->ZP_VALINV PICTURE "@E 999,999,999,999.99" 
	li := li + 2
	@ li,0000  PSAY  "Valor Projeto: " 
	@ li,0024  PSAY  (cALIASTOP1)->ZP_VALPRJ PICTURE "@E 999,999,999,999.99" 
	li := li + 2
	@ li,0000  PSAY  "Diretor: " + rtrim((cALIASTOP1)->ZP_GERTE) + " - " + POSICIONE("SA3",1,XFILIAL("SA3")+(cALIASTOP1)->ZP_GERTE,"A3_NOME")
	li := li + 2
	@ li,0000  PSAY  "Gerente 1: " + rtrim((cALIASTOP1)->ZP_GERTE1) + " - " + POSICIONE("SA3",1,XFILIAL("SA3")+(cALIASTOP1)->ZP_GERTE1,"A3_NOME")
	li := li + 2
	@ li,0000  PSAY  "Gerente 2: " + rtrim((cALIASTOP1)->ZP_GERTE2) + " - " + POSICIONE("SA3",1,XFILIAL("SA3")+(cALIASTOP1)->ZP_GERTE2,"A3_NOME")
	li := li + 2
	Do Case
	case (cALIASTOP1)->ZP_PRIORID = "B"
		cPriorid := "Baixa"
	case (cALIASTOP1)->ZP_PRIORID = "M"
		cPriorid := "Média"
	case (cALIASTOP1)->ZP_PRIORID = "A"
		cPriorid := "Alta"
	otherwise
		cPriorid := ""
	EndCase
	@ li,0000  PSAY  "Prioridade do Projeto: " + oemtoansi(cPriorid)
	li := li + 2
	Do Case
	case (cALIASTOP1)->ZP_STATUS = "1"
		cStatus := "Início de Projeto (0-20%)"
	case (cALIASTOP1)->ZP_STATUS = "2"
		cStatus := "Proj.em Desenvolvimento (21-50%)"
	case (cALIASTOP1)->ZP_STATUS = "3"
		cStatus := "Proj.em Desenvolvimento (51-70%)"
	case (cALIASTOP1)->ZP_STATUS = "4"
		cStatus := "Proj.em Desenvolvimento (71-99%)"
	case (cALIASTOP1)->ZP_STATUS = "E"
		cStatus := "Projeto Efetivado"
	case (cALIASTOP1)->ZP_STATUS = "P"
		cStatus := "Projeto Perdido"
	case (cALIASTOP1)->ZP_STATUS = "C"
		cStatus := "Projeto Cancelado"
	EndCase
	@ li,0000  PSAY  "Status do Projeto: " + oemtoansi(cStatus)
	li := li + 2
	// Imprime Campo Memo
	@ li,0000  PSAY  oemtoansi("Descrição do Projeto: ")
	li++             
	DBSELECTAREA("SZP")
	DBSETORDER(1)
	DBSEEK(XFILIAL("SZP")+(cALIASTOP1)->ZP_NUM)
	_cDescric  := SZP->ZP_DESCRIC     
	For _ni := 1 to MlCount(_cDescric,80)
		_cLine := Memoline(_cDescric,80,_ni,,.T.)
		@ li,0000  PSAY  oemtoansi(_cLine)
		li++ 
		If li > 58
			li := 7
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		EndIf
	Next _ni

	li++ 
	@ li,0000  PSAY  oemtoansi("Última alteração: ") + RTRIM((cALIASTOP1)->ZP_USER) + " - Em: " + dtoc(stod((cALIASTOP1)->ZP_DATAALT)) + " As: " + (cALIASTOP1)->ZP_HORAALT + " hs"
	li := li + 2    
	@ li,0000  PSAY  REPL("_",80)
	li := li + 2    
	
	// imprime reunioes / eventos

	cAliasTop2 := GetNextAlias()

	cQuery2 := " SELECT ZR_COD, ZR_TIPO, ZR_DATA, ZR_CODPRJ, ZR_CODCONT, ZR_LOCAL, ZR_ASSUNTO, ZR_DESCRIC, ZR_USER, ZR_DATAALT, ZR_HORAALT, ZR_COD,"
	cQuery2 += " ZR_TIPO, ZR_DATA, ZR_CODPRJ, ZR_CODCLI, ZR_LOJCLI, ZR_CODCONT, ZR_LOCAL, ZR_ASSUNTO, ZR_DESCRIC, ZR_USER, ZR_DATAALT, ZR_HORAALT"
	cQuery2 += " FROM " +retsqlname("SZR") 
	cQuery2 += " WHERE " +retsqlname("SZR")+".D_E_L_E_T_ <> '*' "
	cQuery2 += " AND ZR_CODPRJ = '"+(cALIASTOP1)->ZP_NUM+"' "  
	cQuery2 += " ORDER BY ZR_COD"   
	
	/*
	SELECT ZR_COD, ZR_LOJA, ZQ_NOME, ZQ_CNPJ, ZQ_END, ZQ_BAIRRO, ZQ_MUN, ZQ_UF, ZQ_CEP, ZQ_FONE, ZQ_FAX, ZQ_HOME, ZQ_INSCEST, ZQ_INSCMUN
	FROM SZR010 
	WHERE SZR010.D_E_L_E_T_ <> '*' 
	ORDER BY ZR_COD
	*/
	
	cQuery := ChangeQuery(cQuery2)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasTop2,.T.,.T.)  

	dbSelectArea(cAliasTop2)
	DBGOTOP()
	
	While !Eof()
	
		If li > 35
			li := 7
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		EndIf
	
		@ li,0000  PSAY  OEMTOANSI("--- EVENTO ---")
		li := li + 2
		@ li,0000  PSAY  "Projeto: "+(cALIASTOP2)->ZR_CODPRJ + " - " + (cALIASTOP1)->ZP_NOME
		li := li + 2
		@ li,0000  PSAY  oemtoansi("Data do Evento: ")
		@ li,0018  PSAY  stod((cALIASTOP2)->ZR_DATA)
		Do Case
		case (cALIASTOP2)->ZR_TIPO = "1"
			cTipo := "Reunião"
		case (cALIASTOP2)->ZR_TIPO = "2"
			cTipo := "Telefonema"
		case (cALIASTOP2)->ZR_TIPO = "3"
			cTipo := "E-mail"
		EndCase	
		@ li,0034  PSAY  oemtoansi("Tipo do Evento: ")+oemtoansi(cTipo)
		li := li + 2
		@ li,0000  PSAY  "Cod.Cliente: "+(cALIASTOP2)->ZR_CODCLI + "/"+(cALIASTOP2)->ZR_LOJCLI + " - " + POSICIONE("SZQ",1,XFILIAL("SZQ")+(cALIASTOP2)->ZR_CODCLI+(cALIASTOP2)->ZR_LOJCLI,"ZQ_NOME")  
		li := li + 2
		@ li,0000  PSAY  oemtoansi("Data do Evento: ") 
		@ li,0021  PSAY   stod((cALIASTOP2)->ZR_DATA) 
		li := li + 2
		@ li,0000  PSAY  "Contato: " + rtrim((cALIASTOP2)->ZR_CODCONT) + " - " + POSICIONE("SZS",3,XFILIAL("SZS")+(cALIASTOP2)->ZR_CODCONT,"ZS_CONTATO")
		li := li + 2
		@ li,0000  PSAY  "Cargo do Contato: " + POSICIONE("SZS",1,XFILIAL("SZS")+(cALIASTOP2)->ZR_CODCONT,"ZS_CARGO")
		li := li + 2
		@ li,0000  PSAY  oemtoansi("Assunto do Evento: ")+(cALIASTOP2)->ZR_ASSUNTO
		li := li + 2
		@ li,0000  PSAY  oemtoansi("Local do Evento: ")+(cALIASTOP2)->ZR_LOCAL
		li := li + 2
		// Imprime Campo Memo
		@ li,0000  PSAY  oemtoansi("Descrição do Evento: ")
		li++             
		DBSELECTAREA("SZR")
		DBSETORDER(1)
		DBSEEK(XFILIAL("SZR")+(cALIASTOP2)->ZR_COD)
		_cDescric  := SZR->ZR_DESCRIC     
		For _ni := 1 to MlCount(_cDescric,80)
			_cLine := Memoline(_cDescric,80,_ni,,.T.)
			@ li,0000  PSAY  oemtoansi(_cLine)
			li++ 
			If li > 58
				li := 7
				Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
			EndIf
		Next _ni

		li++ 
		@ li,0000  PSAY  oemtoansi("Última alteração: ") + RTRIM((cALIASTOP2)->ZR_USER) + " - Em: " + dtoc(stod((cALIASTOP2)->ZR_DATAALT)) + " As: " + (cALIASTOP2)->ZR_HORAALT + " hs"
		li := li + 2    
		@ li,0000  PSAY  REPL("_",80)
		li := li + 2    

		dbSelectArea(cALIASTOP2)
		dbSkip()

	End

	// imprime pendencias

	cAliasTop3 := GetNextAlias()

	cQuery3 := " SELECT ZT_COD, ZT_PROJETO, ZT_CODCLI, ZT_LOJACLI, ZT_INFORMA, ZT_OBSERV, ZT_PENDENC, ZT_DTLIMIT, ZT_STATUS, ZT_USER, ZT_DATAALT, ZT_HORAALT"
	cQuery3 += " FROM " +retsqlname("SZT") 
	cQuery3 += " WHERE " +retsqlname("SZT")+".D_E_L_E_T_ <> '*' "
	cQuery3 += " AND ZT_PROJETO = '"+(cALIASTOP1)->ZP_NUM+"' "  
	cQuery3 += " ORDER BY ZT_COD"
	
	/*
	SELECT ZT_COD, ZT_PROJETO, ZT_CODCLI, ZT_LOJACLI, ZT_INFORMA, ZT_OBSERV, ZT_PENDENC, ZT_DTLIMIT, ZT_STATUS, ZT_USER, ZT_DATAALT, ZT_HORAALT
	FROM SZT010 
	WHERE SZT010.D_E_L_E_T_ <> '*' 
	ORDER BY ZT_COD 
	*/
	
	cQuery := ChangeQuery(cQuery3)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasTop3,.T.,.T.)  

	dbSelectArea(cAliasTop3)
	DBGOTOP()

	While !Eof()
	
		If li > 35
			li := 7
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		EndIf
	
		@ li,0000  PSAY  OEMTOANSI("--- PENDÊNCIA ---")
		li := li + 2
		@ li,0000  PSAY  "Projeto: "+(cALIASTOP3)->ZT_PROJETO + " - " + (cALIASTOP1)->ZP_NOME
		li := li + 2
		@ li,0000  PSAY  oemtoansi("Data Limite da Pendência: ")                                         
		@ li,0028  PSAY  stod((cALIASTOP3)->ZT_DTLIMIT)
		li := li + 2
		@ li,0000  PSAY  "Cod.Cliente: "+(cALIASTOP3)->ZT_CODCLI + "/"+(cALIASTOP3)->ZT_LOJACLI + " - " + POSICIONE("SZQ",1,XFILIAL("SZQ")+(cALIASTOP3)->ZT_CODCLI+(cALIASTOP3)->ZT_LOJACLI,"ZQ_NOME")  
		li := li + 2
		
		// Imprime Campo Memo
		@ li,0000  PSAY  oemtoansi("Informações da Pendência: ")
		li++             
		DBSELECTAREA("SZT")
		DBSETORDER(1)
		DBSEEK(XFILIAL("SZT")+(cALIASTOP3)->ZT_COD)
		_cInforma  := SZT->ZT_INFORMA
		For _ni := 1 to MlCount(_cInforma,80)
			_cLine := Memoline(_cInforma,80,_ni,,.T.)
			@ li,0000  PSAY  oemtoansi(_cLine)
			li++ 
			If li > 58
				li := 7
				Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
			EndIf
		Next _ni   
		
		li := li + 2
		
		// Imprime Campo Memo
		@ li,0000  PSAY  oemtoansi("Observações da Pendência: ")
		li++             
		DBSELECTAREA("SZT")
		DBSETORDER(1)
		DBSEEK(XFILIAL("SZT")+(cALIASTOP3)->ZT_COD)
		_cObserv  := SZT->ZT_OBSERV     
		For _ni := 1 to MlCount(_cObserv,80)
			_cLine := Memoline(_cObserv,80,_ni,,.T.)
			@ li,0000  PSAY  oemtoansi(_cLine)
			li++ 
			If li > 58
				li := 7
				Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
			EndIf
		Next _ni   

		li := li + 2
		
		// Imprime Campo Memo
		@ li,0000  PSAY  oemtoansi("Dados da Pendência: ")
		li++             
		DBSELECTAREA("SZT")
		DBSETORDER(1)
		DBSEEK(XFILIAL("SZT")+(cALIASTOP3)->ZT_COD)
		_cPendenc  := SZT->ZT_PENDENC
		For _ni := 1 to MlCount(_cPendenc,80)
			_cLine := Memoline(_cPendenc,80,_ni,,.T.)
			@ li,0000  PSAY  oemtoansi(_cLine)
			li++ 
			If li > 58
				li := 7
				Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
			EndIf
		Next _ni   
	
		li++ 
		Do Case
		case (cALIASTOP3)->ZT_STATUS = "A"
			cStatus := "Aberta"
		case (cALIASTOP3)->ZT_STATUS = "F"
			cStatus := "Fechada"
		EndCase	
		@ li,0000  PSAY  oemtoansi("Status da Pendência: ")+oemtoansi(cStatus)
		li := li + 2    
		@ li,0000  PSAY  oemtoansi("Última alteração: ") + RTRIM((cALIASTOP3)->ZT_USER) + " - Em: " + dtoc(stod((cALIASTOP3)->ZT_DATAALT)) + " As: " + (cALIASTOP3)->ZT_HORAALT + " hs"
		li := li + 2    
		@ li,0000  PSAY  REPL("_",80)
		li := li + 2    

		dbSelectArea(cAliasTop3) 
		dbSkip() 

	End

    // imprime concorrentes
    
	cAliasTop4 := GetNextAlias()

	cQuery4 := " SELECT ZV_COD, ZV_CODPROJ, ZV_NOME, ZV_CONTATO, ZV_CARGO, ZV_FONE, ZV_CELULAR, ZV_NEXTEL, ZV_FAX, ZV_EMAIL, ZV_SITE, ZV_OBSERV, ZV_CIDADE, ZV_UF, ZV_USER, ZV_DATAALT, ZV_HORAALT"
	cQuery4 += " FROM " +retsqlname("SZV") 
	cQuery4 += " WHERE " +retsqlname("SZV")+".D_E_L_E_T_ <> '*' "
	cQuery4 += " AND ZV_CODPROJ = '"+(cALIASTOP1)->ZP_NUM+"' "  
	cQuery4 += " ORDER BY ZV_COD"

	/*
	SELECT ZV_COD, ZV_CODPROJ, ZV_NOME, ZV_CONTATO, ZV_CARGO, ZV_FONE, ZV_CELULAR, ZV_NEXTEL, ZV_FAX, ZV_EMAIL, ZV_SITE, ZV_OBSERV, ZV_CIDADE, ZV_UF, ZV_USER, ZV_DATAALT, ZV_HORAALT
	FROM SZV010 
	WHERE SZV010.D_E_L_E_T_ <> '*' 
	ORDER BY ZV_COD
    */

	cQuery := ChangeQuery(cQuery4)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasTop4,.T.,.T.)  

	dbSelectArea(cAliasTop4)
	DBGOTOP()

	While !Eof()
	
		If li > 35
			li := 7
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		EndIf

		@ li,0000  PSAY  OEMTOANSI("--- CONCORRENTE ---")
		li := li + 2
		@ li,0000  PSAY  "Projeto: "+(cALIASTOP4)->ZV_CODPROJ + " - " + (cALIASTOP1)->ZP_NOME
		li := li + 2
		@ li,0000  PSAY  "Cod.Cliente: "+(cALIASTOP1)->ZP_CLIENTE + "/"+(cALIASTOP1)->ZP_LOJA + " - " + POSICIONE("SZQ",1,XFILIAL("SZQ")+(cALIASTOP1)->ZP_CLIENTE+(cALIASTOP1)->ZP_LOJA,"ZQ_NOME")  
		li := li + 2
		@ li,0000  PSAY  "Concorrente: "+(cALIASTOP4)->ZV_NOME
		li := li + 2
		@ li,0000  PSAY  "Contato: "+(cALIASTOP4)->ZV_CONTATO
		@ li,0050  PSAY  "Cargo: "+(cALIASTOP4)->ZV_CARGO
		li := li + 2
		@ li,0000  PSAY  "Fone: "+(cALIASTOP4)->ZV_FONE
		@ li,0050  PSAY  "Celular: "+(cALIASTOP4)->ZV_CELULAR
		li := li + 2
		@ li,0000  PSAY  "Nextel: "+(cALIASTOP4)->ZV_NEXTEL
		@ li,0050  PSAY  "Fax: "+(cALIASTOP4)->ZV_FAX
		li := li + 2
		@ li,0000  PSAY  "E-mail: "+(cALIASTOP4)->ZV_EMAIL
		li := li + 2
		@ li,0000  PSAY  "Site: "+(cALIASTOP4)->ZV_SITE
		li := li + 2
		@ li,0000  PSAY  "Cidade: "+(cALIASTOP4)->ZV_CIDADE
		@ li,0050  PSAY  "Estado: "+(cALIASTOP4)->ZV_UF
		li := li + 2    

		// Imprime Campo Memo
		@ li,0000  PSAY  oemtoansi("Observações do Concorrente: ")
		li++             
		DBSELECTAREA("SZV")
		DBSETORDER(1)
		DBSEEK(XFILIAL("SZV")+(cALIASTOP4)->ZV_COD)
		_cObserv  := SZV->ZV_OBSERV     
		For _ni := 1 to MlCount(_cObserv,80)
			_cLine := Memoline(_cObserv,80,_ni,,.T.)
			@ li,0000  PSAY  oemtoansi(_cLine)
			li++ 
			If li > 58
				li := 7
				Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
			EndIf
		Next _ni   
		li := li + 2    
		@ li,0000  PSAY  oemtoansi("Última alteração: ") + RTRIM((cALIASTOP4)->ZV_USER) + " - Em: " + dtoc(stod((cALIASTOP4)->ZV_DATAALT)) + " As: " + (cALIASTOP4)->ZV_HORAALT + " hs"
		li := li + 2    
		@ li,0000  PSAY  REPL("_",80)
		li := li + 2    

		dbSelectArea(cALIASTOP4) 
		dbSkip() 

	End

    // imprime contatos
    
	cAliasTop5 := GetNextAlias()

	cQuery5 := " SELECT ZS_COD, ZS_CONTATO, ZS_CODCLI, ZS_LOJACLI, ZS_CARGO, ZS_LOCALIZ, ZS_FONE, ZS_CEL, ZS_NEXTEL, ZS_FAX, ZS_EMAIL, ZS_INFLUI, ZS_OBSERV, ZS_USER, ZS_DATAALT, ZS_HORAALT"
	cQuery5 += " FROM " +retsqlname("SZS") 
	cQuery5 += " WHERE " +retsqlname("SZS")+".D_E_L_E_T_ <> '*' "
	cQuery5 += " AND ZS_CODCLI = '"+(cALIASTOP1)->ZP_CLIENTE+"' "
	cQuery5 += " AND ZS_LOJACLI = '"+(cALIASTOP1)->ZP_LOJA+"' "
	cQuery5 += " ORDER BY ZS_COD"

    /*
	SELECT ZS_COD, ZS_CONTATO, ZS_CODCLI, ZS_LOJACLI, ZS_CARGO, ZS_LOCALIZ, ZS_FONE, ZS_CEL, ZS_NEXTEL, ZS_FAX, ZS_EMAIL, ZS_INFLUI, ZS_OBSERV, ZS_USER, ZS_DATAALT, ZS_HORAALT
	FROM SZS010 
	WHERE SZS010.D_E_L_E_T_ <> '*' 
	ORDER BY ZS_COD
    */

	cQuery := ChangeQuery(cQuery5)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasTop5,.T.,.T.)  

	dbSelectArea(cAliasTop5)
	DBGOTOP()

	While !Eof()
	
		If li > 35
			li := 7
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		EndIf

		@ li,0000  PSAY  OEMTOANSI("--- CONTATO ---")
		li := li + 2
		@ li,0000  PSAY  "Cod.Cliente: "+(cALIASTOP5)->ZS_CODCLI + "/"+(cALIASTOP5)->ZS_LOJACLI + " - " + POSICIONE("SZQ",1,XFILIAL("SZQ")+(cALIASTOP5)->ZS_CODCLI+(cALIASTOP5)->ZS_LOJACLI,"ZQ_NOME")  
		li := li + 2
		@ li,0000  PSAY  "Contato: "+(cAliasTop5)->ZS_CONTATO
		@ li,0050  PSAY  "Cargo: "+(cAliasTop5)->ZS_CARGO
		li := li + 2
		@ li,0000  PSAY  oemtoansi("Localização: ")+(cAliasTop5)->ZS_LOCALIZ
		li := li + 2
		@ li,0000  PSAY  "Fone: "+(cAliasTop5)->ZS_FONE
		@ li,0050  PSAY  "Celular: "+(cAliasTop5)->ZS_CEL
		li := li + 2
		@ li,0000  PSAY  "Nextel: "+(cAliasTop5)->ZS_NEXTEL
		@ li,0050  PSAY  "Fax: "+(cAliasTop5)->ZS_FAX
		li := li + 2
		@ li,0000  PSAY  "E-mail: "+(cAliasTop5)->ZS_EMAIL
		li := li + 2
		Do Case
		case (cALIASTOP5)->ZS_INFLUI = "1"
			cStatus := "Decisor"
		case (cALIASTOP5)->ZS_INFLUI = "2"
			cStatus := "Informante"
		case (cALIASTOP5)->ZS_INFLUI = "3"
			cStatus := "Especificador"
		case (cALIASTOP5)->ZS_INFLUI = "4"
			cStatus := "Sugere Investimento"
		EndCase	
		@ li,0000  PSAY  oemtoansi("Influência do Contato: ")+oemtoansi(cStatus)
		li := li + 2

		// Imprime Campo Memo
		@ li,0000  PSAY  oemtoansi("Observações do Contato: ")
		li++             
		DBSELECTAREA("SZS")
		DBSETORDER(1)
		DBSEEK(XFILIAL("SZS")+(cAliasTop5)->ZS_COD)
		_cObserv  := SZS->ZS_OBSERV     
		For _ni := 1 to MlCount(_cObserv,80)
			_cLine := Memoline(_cObserv,80,_ni,,.T.)
			@ li,0000  PSAY  oemtoansi(_cLine)
			li++ 
			If li > 58
				li := 7
				Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
			EndIf
		Next _ni   
		li := li + 2    
		@ li,0000  PSAY  oemtoansi("Última alteração: ") + RTRIM((cAliasTop5)->ZS_USER) + " - Em: " + dtoc(stod((cAliasTop5)->ZS_DATAALT)) + " As: " + (cAliasTop5)->ZS_HORAALT + " hs"
		li := li + 2    
		@ li,0000  PSAY  REPL("_",80)
		li := li + 2    

		dbSelectArea(cALIASTOP5) 
		dbSkip() 

	End

	dbSelectArea(cALIASTOP1)
	dbSkip()

EndDo
li++

DbSelectArea(cAliasTOP1)
DbCloseArea()

//DbSelectArea(cAliasTOP2)
//DbCloseArea()

//DbSelectArea(cAliasTOP3)
//DbCloseArea()

//DbSelectArea(cAliasTOP4)
//DbCloseArea()

//DbSelectArea(cAliasTOP5)
//DbCloseArea()

If li > 70
	Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
EndIf

/*
@ li,00 PSAY "__________________________________________________________________________________________________________________________________________________________________________________________________________________________"
@ li,005 PSAY "Total Kg --> "// + cValToChar(_TotalKg) 
@ li,020 PSAY _TotalKg PICTURE "@E 999,999,999.99"
@ li,040 PSAY "Total Litros --> "// + cValToChar(_TotalL)
@ li,060 PSAY _TotalL PICTURE "@E 999,999,999.99"
@ li,082  PSAY "Liquido R$ --> " //+ cValToChar(_Total)
@ li,100  PSAY _Total PICTURE "@E 999,999,999.99"
@ li,0125  PSAY "Total IPI --> " //+ cValToChar(_IPI) 
@ li,0140  PSAY _IPI PICTURE "@E 999,999,999.99"
@ li,0155  PSAY "Total ICM --> " //+ cValToChar(_ICM) 
@ li,0170  PSAY _ICM PICTURE "@E 999,999,999.99"
@ li,0185  PSAY "Bruto R$ --> " //+ cValToChar(_tBruto) 
@ li,0200  PSAY _tBruto  PICTURE "@E 999,999,999.99"
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea(cString)
Set Filter To
Set Order To 1

If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return .T.

Static Function AjustaSX1()

Local aArea := GetArea()
PutSx1(cPerg,"01","Data de:    "," "," ","mv_ch1","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","",""," ",	" "," ",{"Data Inicial"},{"Data Inicial"},{"Data Inicial"})
PutSx1(cPerg,"02","Data até:   "," "," ","mv_ch2","D",08,0,0,"G","","","","","mv_par02","","","","","","","","","","","","",""," ",	" "," ",{"Data Final"},{"Data Final"},{"Data Final"})
PutSx1(cPerg,"03","Cliente de: "," "," ","mv_ch3","C",06,0,0,"G","","","","","mv_par03","","","","","","","","","","","","",""," ",	" "," ",{"Cliente Inicial"},{""},{""})
PutSx1(cPerg,"04","Cliente até:"," "," ","mv_ch4","C",06,0,0,"G","","","","","mv_par04","","","","","","","","","","","","",""," ",	" "," ",{"Cliente Final"},{""},{""})
PutSx1(cPerg,"05","Prod de:    "," "," ","mv_ch5","C",09,0,0,"G","","","","","mv_par05","","","","","","","","","","","","",""," ",	" "," ",{"Prod Inicial"},{""},{""})
PutSx1(cPerg,"06","Prod até:   "," "," ","mv_ch6","C",09,0,0,"G","","","","","mv_par06","","","","","","","","","","","","",""," ",	" "," ",{"Prod Final"},{""},{""})
PutSx1(cPerg,"06","Tipo Venda: "," "," ","mv_ch7","C",02,0,0,"G","","","","","mv_par06","","","","","","","","","","","","",""," ",	" "," ",{"Prod Final"},{""},{""})
PutSx1(cPerg,"06","Estado ?: "," "," ","mv_ch7","C",02,0,0,"G","","","","","mv_par06","","","","","","","","","","","","",""," ",   " "," ",{"Informe Estado ou Vazio para Todos"},{""},{""})

RestArea(aArea)

Return
