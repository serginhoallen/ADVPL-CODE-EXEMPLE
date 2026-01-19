#INCLUDE "RWMake.ch"
#include "TBIConn.ch"
#Include "TopConn.ch"
#Include "Protheus.ch"
#INCLUDE "TOTVS.CH"
#include "tryexception.ch"

User Function EST_001()
	MsgRun("Atualizando itens  , Aguarde...","",{|| CursorWait(),  U_SQLSB1(1), CursorArrow()})
Return()
User Function TD_001()
	MsgRun("Atualizando itens  , Aguarde...","",{|| CursorWait(),  U_SQLSB1(0), CursorArrow()})
Return()
User function SQLSB1(nTipo)
	Local cQry   := ""                 // guarda a query
	Local cBDProd := U_DBPostgre()     // comunicação com BD SQL Server
	Local cIPBD    := U_SPostgre()    // IP do servidor a ser acessado
	Local _nTcConn                    // Conectar
	Local cDir:=""
	Local cDirLoc:=""
	Local cComando :=""
	Local _cLogInt := ""
	Local _cCRLF 	   := Chr(13) + Chr(10)
	Local cQry2:=""

	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
	_cLogInt+= "++++++++++++++++++++++++++++++INICIO++++++++++++++++++++++++++++++++++"+  _cCRLF
	_cLogInt+= "conexã OK "
	// query para buscar um cliente no MySql
	cQry := "SELECT fumo_classe.desc_classe  ,estq_produto_totvs.cod_prod ,fumo_classe.seq_safra ,fumo_embalagem.peso_maximo FROM [UTC].[utc].[public].estq_produto_totvs INNER JOIN "
	cQry += "[UTC].[utc].[public].fumo_classe ON estq_produto_totvs.seq_produto=fumo_classe.seq_produto "
	cQry += "INNER JOIN [UTC].[utc].[public].fumo_embalagem  ON fumo_embalagem.id_embalagem=fumo_classe.id_embalagem"


	If nTipo==0
		cQry2+= " WHERE estq_produto_totvs.cod_prod IN(SELECT distinct estq_produto_modificacao_campo.seq_produto "
		cQry2+= " FROM [UTC].[utc].[public].estq_produto_modificacao"
		cQry2+= " INNER JOIN [UTC].[utc].[public].estq_produto_modificacao_campo"
		cQry2+=        "ON estq_produto_modificacao_campo.seq_produto = estq_produto_modificacao.seq_produto"
		cQry2+=         "AND estq_produto_modificacao_campo.seq_modificacao = estq_produto_modificacao.seq_modificacao"
		cQry2+=      " WHERE data_modificacao  >='"+ AllTrim(DtoS(Date())) + "'"
		cQry2+=        "AND desc_campo <> 'Dataalteracao')"
	EndIf



	_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
	_cLogInt+= "++++++++++++++++++++++++++++++cQry++++++++++++++++++++++++++++++++++"+  _cCRLF
	_cLogInt+= cQry +  _cCRLF
	TcQuery cQry New Alias "TCL"
	While !TCL->(EOF())

		_cLogInt+=  _cCRLF
		_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
		_cLogInt+= "Encontrado Item:  " + ALLTRIM(TCL->cod_prod) +  _cCRLF
		_cLogInt+= "Encontrado safra:  " + cValToChar(TCL->seq_safra) +  _cCRLF
		_cLogInt+= "Encontrado classe:  " + cValToChar(TCL->desc_classe) +  _cCRLF
		_cLogInt+= "Encontrado KG:  "+ cValToChar(TCL->peso_maximo)  +  _cCRLF
		MsgRun("Atualizando itens  , Aguarde..." + ALLTRIM(TCL->cod_prod)  ,"",{|| CursorWait(),  TCL->cod_prod , CursorArrow()})
		cComando := "UPDATE SB1010 SET B1_CFUMO='"+ cValToChar(TCL->desc_classe) + "',B1_SFUMO='"+ cValToChar(TCL->seq_safra) + "',B1_KG_CX=" + cValToChar(TCL->peso_maximo)
		cComando += " WHERE B1_COD='"+ ALLTRIM(TCL->cod_prod) + "'"
		_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
		_cLogInt+= cComando +  _cCRLF

		If TCSQLExec(cComando) < 0
			_cLogInt+= "ERRO !!!"+ cBDProd +  _cCRLF
		Else
			_cLogInt+= "Executado com Sucesso!!!"+ cBDProd +  _cCRLF
			//MsgInfo( "Executado com Sucesso!!!", cBDProd )
		Endif
		_cLogInt+= "COMMIT OK"+  _cCRLF

		_cLogInt+= "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++"+  _cCRLF
		_cLogInt+=  _cCRLF
		Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "EST_001" +ALLTRIM(TCL->cod_prod)  + ".txt", _cLogInt)
		_cLogInt:=""

		TCL->(dbSkip())
	Enddo
	TCL->(DbCloseArea())


	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "EST_001" + ".txt", _cLogInt)
return