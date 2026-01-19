#include "rwmake.ch"

/*/{Protheus.doc} checktop
Rotina para ajuste da tabela TOP_FIELD baseado na SX3
utilizando novos métodos de leitura para dicionários

@type function
@author Rafael Scheibler
@since 17/10/2018
@version P12.1.17 ou superior

@return nil
/*/

User Function checktop()
	Processa({|lEnd| U_checkproc()})
Return


//Rotina de execução
User Function checkproc()

Local cBanco
Local cQuery
Local cServer 	:= Space(30)
Local cDataBase := Space(30)
Local cEmpAnt
Local cArqSX2
Local aCamposCHK 	:= {}

Private aCamposSX3 	:= {}
Private cAliasX2	:= GetNextAlias()
Private cAliasX3  	:= GetNextAlias()
Private cUsertable 	:= ""
Private cmsgstopa  	:= "N"

If !MsgYesNo("Inicia a execução do CheckTOP S/N ? ",OemToAnsi('A T E N C A O'))
	Return
Endif

//Abertura da tabela SM0
If Select('SM0') == 0
	OpenSM0()
EndIf

dbSelectArea("SM0")
ProcRegua(SM0->(LastRec()))
dbGotop()
cEmpAnt := "@@"
While !Eof()
	IncProc()
	IF M0_CODIGO == cEmpAnt
		dbSkip()
		LOOP
	Endif
	cEmpAnt := M0_CODIGO

    cQuery := " SELECT FIELD_TABLE "
    cQuery += " FROM TOP_FIELD "
    cQuery += " WHERE FIELD_TABLE LIKE '%CHECKTOP%'  "
    dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), '__TOP', .F., .T.)

    cUserTable := substr(alltrim(FIELD_TABLE),1,AT(".",alltrim(FIELD_TABLE)))

    dbCloseArea("__TOP")

	if empty(cUserTable)
	   TCDelfile("CHECKTOP")
	Endif

	// Cria arquivo CHECKTOP DE LOG DE INFORMACOES ALTERADAS NA TABELA TOP_FIELD
	If TCCanOpen("CHECKTOP")
   	   TCSQLEXEC("TRUNCATE TABLE CHECKTOP")
    else
       AADD(aCamposCHK,{'CHK_TABLE','C',64,0})
       AADD(aCamposCHK,{'CHK_NAME' ,'C',32,0})
       AADD(aCamposCHK,{'CHK_TYPE' ,'C',2 ,0})
       AADD(aCamposCHK,{'CHK_PREC' ,'C',4 ,0})
       AADD(aCamposCHK,{'CHK_DEC'  ,'C',4 ,0})
       AADD(aCamposCHK,{'CHK_NUM'  ,'N',2 ,0})
       AADD(aCamposCHK,{'CHK_DAT'  ,'D',8 ,0})
       AADD(aCamposCHK,{'CHK_LOG'  ,'L',1 ,0})

       dbCreate("CHECKTOP",aCamposCHK,"TOPCONN")

       //oTempTable := FWTemporaryTable():New( "CHECKTOP", aCamposCHK ) //-> Objeto FWTemporaryTable
       //oTempTable:Create()

    Endif

	// Obtem Usuario para criar as tabelas
	cQuery := " SELECT FIELD_TABLE "
	cQuery += " FROM TOP_FIELD "
	cQuery += " WHERE FIELD_TABLE LIKE '%CHECKTOP%'  "
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), '__TOP', .F., .T.)

	cUserTable := substr(alltrim(FIELD_TABLE),1,AT(".",alltrim(FIELD_TABLE)))

    dbCloseArea("__TOP")

	if empty(cUserTable)
	   msgstop('Para dar continuidade neste processo; voce precisa reiniciar o servico do TOPCONNECT,; logo apos carregue este programa novamente.')
	   Return
	Endif

	//Abre a SX3
	OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,cAliasX3,"SX3",Nil,.F.)
	dbSelectArea(cAliasX3)
	(cAliasX3)->(dbSetOrder(1))

	//Abre a SX2
	OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,cAliasX2,"SX2",Nil,.F.)
	dbSelectArea(cAliasX2)
	(cAliasX2)->(dbSetOrder(1))

    SET FILTER TO
    (cAliasX2)->(dbGotop())

    cBanco := Alltrim(Upper(TCGetDb()))

	While (cAliasX2)->(!Eof())
		u_CheckTabela((cAliasX2)->X2_ARQUIVO,cBanco)
		dbSelectArea(cAliasX2)
		(cAliasX2)->(dbSkip())
	EndDo

	dbSelectArea("SM0")
	SM0->(dbSkip())
EndDo

msgstop("Processo concluido. ; Reinicialize o Servico do TopConnect; As modificacoes foram registradas na tabela CHECKTOP.")

Return(.T.)

//Rotina que faz a checagem da tabela no banco
User Function CheckTabela(cArquivo,cBanco)

Local aStru,ni,cQuery, cAlias, npos, npos1,npos2,npos3, lErro, lCria, ncount

cArquivo := Upper(Alltrim(cArquivo))
IF "."$cArquivo
	cArquivo := Subs(cArquivo,1,AT(".",cArquivo)-1)
Endif

IF !TCCanOpen(cArquivo)
	Return Nil
Endif

// Carrega Estrutura do dicionario de dados da tabela corrente
cAlias := substr(cArquivo,1,3)

aCamposSX3 := {}

dbSelectArea(cAliasX3)
(cAliasX3)->(dbSetOrder(1))

If (cAliasX3)->(dbSeek(cAlias))
	While (cAliasX3)->(!Eof()) .And. (cAliasX3)->X3_ARQUIVO == cAlias
	   If (cAliasX3)->X3_CONTEXT != "V" .and. (cAliasX3)->X3_TIPO $ "N|D|L"
		  AADD(aCamposSX3,{(cAliasX3)->X3_CAMPO,(cAliasX3)->X3_TIPO,(cAliasX3)->X3_TAMANHO,(cAliasX3)->X3_DECIMAL})
	   EndIf
	   (cAliasX3)->(DbSkip())
	EndDo
Endif

// Carrega Estrutura do dicionario de dados da tabela corrente em funçao da TOP_FIELD
// Este array terá somente os campos do Tipo Data, Numerico e Logico.
lErro 	:= .F. // Determina se a Estrutura esta com problemas
lCria 	:= .T. // Não existe nenhum registro da tabela corrente na top_field
nCount	:= 0   // Contador para checar se a quantidade de registro esta diferente
cQuery 	:= " SELECT FIELD_TABLE, FIELD_NAME, FIELD_TYPE, FIELD_PREC, FIELD_DEC "
cQuery 	+= " FROM TOP_FIELD "
cQuery 	+= " WHERE FIELD_TABLE LIKE '%"+cArquivo+"%' AND FIELD_TYPE <> 'X' "

dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TRBTOP', .F., .T.)
dbSelectArea("TRBTOP")

While TRBTOP->(!eof())
	lCria := .F.
	npos := AScan(acamposSX3,{|x| alltrim(x[1]) == alltrim(FIELD_NAME)} )
	if npos = 0
		lErro := .T.
		exit
	Endif
	cType := iif(alltrim(FIELD_TYPE)=='P','N',alltrim(FIELD_TYPE))
	if !(aCamposSX3[npos][2] == cType .and. alltrim(str(aCamposSX3[npos][3])) == alltrim(FIELD_PREC) .and. ;
		alltrim(str(aCamposSX3[npos][4])) == alltrim(FIELD_DEC) )
		lErro := .T.
	Endif
	nCount++
	TRBTOP->(dbskip())
EndDo
dbCloseArea("TRBTOP")

if lCria   // Verifica se existe campos necessarios a serem criados na TOP_FIELD
	npos1 := AScan(acamposSX3,{|x| alltrim(x[2]) == 'N' })
	npos2 := AScan(acamposSX3,{|x| alltrim(x[2]) == 'D' })
	npos3 := AScan(acamposSX3,{|x| alltrim(x[2]) == 'L' })

	if !(npos1=0 .and. npos2=0 .and. npos3=0)
		lErro := .T.
	Endif
Endif

if lErro .or. (nCount <> len(aCamposSX3)) // Se Verdadeiro deve recriar sua estrutura na top_field

	// Elimina estrutura da tabela original
    cQuery := " DELETE TOP_FIELD "
	cQuery += " WHERE FIELD_TABLE LIKE '%"+cArquivo+"%' "
    TCSQLEXEC(cQuery)
    IF substr(cBanco,1,6) == "ORACLE"
 	   TCSQLEXEC("COMMIT")
    Endif

    // Cria registro necessarios na TABELA TOP_FIELD
	For ni := 1 to len(aCamposSX3)
        cType := iif(aCamposSX3[ni][2]=='N','P',aCamposSX3[ni][2])

		// Atualiza TOP_FIELD
	    cQuery := " INSERT INTO TOP_FIELD (FIELD_TABLE, FIELD_NAME, FIELD_TYPE, FIELD_PREC, FIELD_DEC)  "
    	cQuery += " VALUES ('"+cUserTable+cArquivo+"','"+aCamposSX3[ni][1]+"','"+cType+"','"+alltrim(str(aCamposSX3[ni][3]))+"','"+alltrim(str(aCamposSX3[ni][4]))+"')"
    	TCSQLEXEC(cQuery)
	    IF substr(cBanco,1,6) == "ORACLE"
 		   TCSQLEXEC("COMMIT")
	    Endif

		// Atualiza tabela CHECKTOP
		cQuery := " SELECT MAX(R_E_C_N_O_) RECNO "
  	 	cQuery += " FROM CHECKTOP "
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), '__TOP', .F., .T.)

	    cQuery := " INSERT INTO CHECKTOP  (CHK_TABLE, CHK_NAME, CHK_TYPE, CHK_PREC, CHK_DEC, R_E_C_N_O_)  "
    	cQuery += " VALUES ('"+cUserTable+cArquivo+"','"+Alltrim(aCamposSX3[ni][1])+"','"+Alltrim(cType)+"','"+Alltrim(str(aCamposSX3[ni][3]))+"','"+Alltrim(str(aCamposSX3[ni][4], 0))+"',"+Alltrim(str(RECNO + 1, 0))+")"
    	dbCloseArea("__TOP")

    	TCSQLEXEC(cQuery)
	    IF substr(cBanco,1,6) == "ORACLE"
 		   TCSQLEXEC("COMMIT")
	    Endif
	next ni

	// Atualiza TOP_FIELD
    cQuery := " INSERT INTO TOP_FIELD (FIELD_TABLE, FIELD_NAME, FIELD_TYPE, FIELD_PREC, FIELD_DEC)  "
   	cQuery += " VALUES ('"+cUserTable+cArquivo+"','@@HAS_DFT_VAL@@','X','0','0') "
   	TCSQLEXEC(cQuery)
    IF substr(cBanco,1,6) == "ORACLE"
 	   TCSQLEXEC("COMMIT")
    Endif

	// Atualiza tabela CHECKTOP
	cQuery := " SELECT MAX(R_E_C_N_O_) RECNO "
 	cQuery += " FROM CHECKTOP "
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), '__TOP', .F., .T.)
   cQuery := " INSERT INTO CHECKTOP  (CHK_TABLE, CHK_NAME, CHK_TYPE, CHK_PREC, CHK_DEC, R_E_C_N_O_)  "
  	cQuery += " VALUES ('"+Alltrim(cUserTable+cArquivo)+"','@@HAS_DFT_VAL@@','X','0','0',"+str(RECNO + 1)+") "
  	dbCloseArea("__TOP")
  	TCSQLEXEC(cQuery)

    IF substr(cBanco,1,6) == "ORACLE"
 	   TCSQLEXEC("COMMIT")
    Endif
Endif

Return