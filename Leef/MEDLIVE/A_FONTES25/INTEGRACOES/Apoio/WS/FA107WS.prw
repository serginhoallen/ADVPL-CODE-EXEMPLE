#Include 'Protheus.ch'
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"
#define  DIAS_FAIXA 2	// -- definido por convensao dois dias para buscar dados
#define  LN chr(13) + chr(10)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FB107ws   ³ Autor ³ Alisson R. Teles           ³ Data ³ 11/08/15  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ alisson.teles@totvs.com.br            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄsÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de atualizacao de cotacoes a ser rodado em schedule        ³±±
±±³          ³BIONEXO                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³  /  /  ³                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FA107WS(aParam)
	Local aTRB    := GetArea()
	Local cQuery  := ''
	Local   nHdl         := 0
	
	// -- faixa de datas a ser filtrado as cotacoes
	Local cDataDe := dtos(date())
	Local cDataAte:= dtos(date()-DIAS_FAIXA)
	
	// -- prepara ambiente para schedule
	IF Valtype(aParam) == "A"
		RpcSetType(3)
		RpcSetEnv(aParam[1],aParam[2],,,"FAT")

		Set(_SET_DATEFORMAT, 'dd/mm/yyyy')
		
		// -- validacao de semaforo
		nHdl := u_Sem006Apoio("atualiza_cotacoes_apoio"+aParam[1])
	                                              
		IF nHdl == 0
		   CONOUT("[APOIO FA107WS]"+padl(procline(),4,'0')+"atualiza cotacoes ja em uso")
		   RpcClearEnv()
		   Return
		endif
	endif
	
	// -- filtra todos as cotacoes compreendidas na faixa de dois dias
	cQuery += 'SELECT Z7_COD' 
	cQuery += ' FROM  '  + retSQLTab(TRB_COTA)
	cQuery += ' WHERE ' 
	cQuery += " Z7_DTVENC BETWEEN "+"'" + cDataAte + "'"+" AND '" +cDataDe +"' AND " + "Z7_ORIGEM = 'A'" 	

	// -- gera arquivo temporario com os filtros
	cQuery := ChangeQuery(cQuery)
	DbUseArea( .t., "TOPCONN", TcGenQry( ,,cQuery ), "TESTE", .f., .t. )
	
	TESTE->(dbGoTop())
	
	// -- manda as cotacoes para atualizacao de horarios
	While TESTE->( !EOF() )

		// -- busca codigo de cotacao  
		cCodCot := TESTE->Z7_COD
		
		// -- chama funcao de download de rotina para atualizar cotacoes
		u_fa102ws(,cCodCot)

		TESTE->(dbSkip())
	EndDo
	
	TESTE->(dbCloseArea())
	
	IF Valtype(aParam) == "A"
		RpcClearEnv()
	endif
	
	If nHdl > 0
	   u_Sem006Apoio(nHdl)
	   nHdl := 0
	Endif
	RestArea(aTRB)
Return nil


