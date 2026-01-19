#include "Totvs.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ZENTRG010 ³ Autor ³ Denis Rodrigues    ³ Data ³ 19/08/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que instala uma trigger nas tabela abaixo para      ³±±
±±³          ³ gravar a Data + Hora de inclusao, alteracao e exclusao de  ³±±
±±³          ³ registros.                                                 ³±±
±±³          ³ Tabelas:                                                   ³±±
±±³          ³ Cadastro de Clientes (SA1)                                 ³±±
±±³          ³ Contas a Receber (SE1)                                     ³±±
±±³          ³ Pedido de Venda (SC5)                                      ³±±
±±³          ³ Contato (SU5)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Cliente ZENVIA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ZENTRG010()

	Local oDlg
	Local oPanel
	Local cQuery	 := ""
	Local cSQL		 := ""
	Local cAliasT	 := ""
	Local cMsg		 := ""
	// 
	Local oCliente 	 
	Local oContRec 	 
	Local oPedVenda	 
	Local oContatos	 
	Local oContrato  
	Local oPapel     
	Local oNotaRPS   
	Local oNotaEletr 
	// 
	Local cCliente 	 := "1"
	Local cContRec 	 := "1"
	Local cPedVenda	 := "1"
	Local cContatos	 := "1"
	Local cContrato  := "1"
	Local cPapel     := "1"
	Local cNotaRPS   := "1"
	Local cNotaRPS   := "1" 
	//
	Local aCliente 	 := {"S=Sim","N=Nao"}
	Local aContRec 	 := {"S=Sim","N=Nao"}
	Local aPedVenda	 := {"S=Sim","N=Nao"}
	Local aContatos	 := {"S=Sim","N=Nao"}
	Local aContrato  := {"S=Sim","N=Nao"}
	Local aPapel     := {"S=Sim","N=Nao"}
	Local aNotaRPS   := {"S=Sim","N=Nao"}
	Local aNotaEletr := {"S=Sim","N=Nao"}

	Local bProcess := {|| Executa( cCliente, cContatos, cContrato, cPapel, cContRec, cPedVenda, cNotaRPS, cNotaRPS ), oDlg:End()  }

	If !(TCIsConnected())
		Return MsgAlert("Você precisa abrir uma conexão com o banco de dados","ZENTRG010")
	EndIf

	If !("MSSQL"$TCGetDB())
	    Return MsgStop(TCGetDB() + " - Nao tratado!","ZENTRG010")
	EndIf

	DEFINE DIALOG oDlg TITLE "Instalador de Triggers" FROM 005,005 TO 500,400 PIXEL
	@ 005,005 TO 210,195 Label "" PIXEL OF oPanel
	
		@ 010,010 SAY "Instalador/Desinstalador de Trigger: "		OF oDlg PIXEL
		@ 020,010 SAY "Configure a Trigger e clique em SALVAR: "	OF oDlg PIXEL
		
		// Cadastros

		@ 050,010 Say "Ativar Cliente (SA1):"        				OF oDlg PIXEL
		@ 048,100 COMBOBOX oCliente   VAR cCliente   ITEMS aCliente	 SIZE 50,010 OF oDlg PIXEL

		@ 070,010 Say "Ativar Contrato (SZ1):"				        OF oDlg PIXEL
		@ 068,100 COMBOBOX oContrato  VAR cContrato  ITEMS aContrato	 SIZE 50,010 OF oDlg PIXEL		

		@ 090,010 Say "Ativar Contato (SU5):"	    			    OF oDlg PIXEL
		@ 088,100 COMBOBOX oContatos  VAR cContatos  ITEMS aContatos	 SIZE 50,010 OF oDlg PIXEL		

		@ 110,010 Say "Ativar Papel (SZ2):"	    				    OF oDlg PIXEL
		@ 108,100 COMBOBOX oPapel     VAR cPapel     ITEMS aPapel	 SIZE 50,010 OF oDlg PIXEL

		// Movimentos

		@ 130,010 Say "Ativar Contas Receber (SE1):"				OF oDlg PIXEL
		@ 128,100 COMBOBOX oContRec   VAR cContRec   ITEMS aContRec	 SIZE 50,010 OF oDlg PIXEL		
                          
		@ 150,010 Say "Ativar Pedido de Venda (SC5):"	      	    OF oDlg PIXEL
		@ 148,100 COMBOBOX oPedVenda  VAR cPedVenda  ITEMS aPedVenda	 SIZE 50,010 OF oDlg PIXEL		

		@ 170,010 Say "Ativar Nota Fiscal - RPS (SF2):"	    		OF oDlg PIXEL
		@ 168,100 COMBOBOX oNotaRPS   VAR cNotaRPS   ITEMS aNotaRPS	 SIZE 50,010 OF oDlg PIXEL
				
		@ 190,010 Say "Ativar Nota Fiscal - Eletronica (SF3):"	    OF oDlg PIXEL
		@ 188,100 COMBOBOX oNotaEletr VAR cNotaEletr ITEMS aNotaEletr SIZE 50,010 OF oDlg PIXEL

		@ 230,050 BUTTON "&Salvar"	SIZE 38,12 PIXEL ACTION( Eval( bProcess ) ) OF oDlg PIXEL   
		@ 228,130 BUTTON "&Sair"	SIZE 38,12 PIXEL ACTION( oDlg:End()       ) OF oDlg PIXEL	
	
	ACTIVATE DIALOG oDlg CENTERED
	
	
Return NIL

Static Function Executa( cCliente, cContatos, cContrato, cPapel, cContRec, cPedVenda, cNotaRPS, cNotaRPS )
Local aTrigger := {}
	
	Aadd( aTrigger, cCliente )
	Aadd( aTrigger, cContato )
	Aadd( aTrigger, cPapel   )
	Aadd( aTrigger, cContrato )
	Aadd( aTrigger, cContRec )
	Aadd( aTrigger, cPedVenda )
	Aadd( aTrigger, cNotaRPS )
	Aadd( aTrigger, cNotaRPS )		

	For nIndice = 1  to Len( aTrigger )
	

						
    Next      

Return NIL
	
//+------------------------------------------------------+			
//| Verifica se existe a Trigger no Cadastro de Clientes |
//| Se existe altera a Trigger do contrario cria         |
//+------------------------------------------------------+
	cAliasT := GetNextAlias()
	cQuery := " SELECT name, OBJECT_NAME(parent_obj) AS TABELA"
	cQuery += " FROM sys.sysobjects"
	cQuery += " WHERE xtype = 'TR'"
	cQuery += "   AND name  = 'DATAHORACLIENTE'"
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
	
	If Empty( ( cAliasT )->TABELA )
		
		cSQL := " CREATE TRIGGER [dbo].[DATAHORACLIENTE]"
		cMsg := "Trigger Cliente (SA1) CRIADA."

	Else
	
		cSQL := " ALTER TRIGGER [dbo].[DATAHORACLIENTE]"
		cMsg := "Trigger Cliente (SA1) ALTERADA."
		
	EndIf
	
	( cAliasT )->( dbCloseArea() )
	
	cSQL += " ON [dbo].[SA1010]"
	cSQL += " AFTER INSERT, UPDATE, DELETE AS"
	cSQL += " Declare"
	cSQL += "     @LNOTA INT"
	cSQL += " Begin"  
	cSQL += "    Select @LNOTA = R_E_C_N_O_"
	cSQL += "    From INSERTED"
	cSQL += "    	UPDATE SA1010" 
	cSQL += "    	SET A1_ZENDTHR = SYSDATETIME()"
	cSQL += "  		FROM SA1010"
	cSQL += "		WHERE @LNOTA = SA1010.R_E_C_N_O_"      
	cSQL += " End"
	
	If ( TCSQLExec( cSQL ) < 0 )
	
	    Return MsgStop( "TCSQLError() " + TCSQLError() )
		cSQL := ""
	     
	Else
	
		MsgInfo(cMsg)
		cSQL := ""
		
	EndIf		
//+======================================================+	

//+======================================================+

	//+----------------------------------------------+			
	//| Verifica se existe a Trigger no Contatos     |
	//| Se existe altera a Trigger do contrario cria |
	//+----------------------------------------------+
	cAliasT := GetNextAlias()
	cQuery := " SELECT name, OBJECT_NAME(parent_obj) AS TABELA"
	cQuery += " FROM sys.sysobjects"
	cQuery += " WHERE xtype = 'TR'"
	cQuery += "   AND name  = 'DATAHORACONTATOS'"
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
	
	If Empty( ( cAliasT )->TABELA )
		
		cSQL := " CREATE TRIGGER [dbo].[DATAHORACONTATOS]"
		cMsg := "Trigger Contatos (SU5) CRIADA."

	Else
	
		cSQL := " ALTER TRIGGER [dbo].[DATAHORACONTATOS]"
		cMsg := "Trigger Contatos (SU5) ALTERADA."
		
	EndIf
	
	( cAliasT )->( dbCloseArea() )
	
	cSQL += " ON [dbo].[SU5010]"
	cSQL += " AFTER INSERT, UPDATE, DELETE AS"
	cSQL += " Declare"
	cSQL += "     @LNOTA INT"
	cSQL += " Begin"  
	cSQL += "    Select @LNOTA = R_E_C_N_O_"
	cSQL += "    From INSERTED"
	cSQL += "    	UPDATE SU5010" 
	cSQL += "    	SET U5_ZENDTHR = SYSDATETIME()"
	cSQL += "  		FROM SU5010"
	cSQL += "		WHERE @LNOTA = SU5010.R_E_C_N_O_"      
	cSQL += " End"
	
	If ( TCSQLExec( cSQL ) < 0 )
	
	    Return MsgStop( "TCSQLError() " + TCSQLError() )
		cSQL := ""
	     
	Else
	
		MsgInfo(cMsg)
		cSQL := ""
		
	EndIf		

//+======================================================+

//+--------------------------------------------------+			
//| Verifica se existe a Trigger no Contrato Zenvia  |
//| Se existe altera a Trigger do contrario cria     |
//+--------------------------------------------------+
	cAliasT := GetNextAlias()
	cQuery := " SELECT name, OBJECT_NAME(parent_obj) AS TABELA"
	cQuery += " FROM sys.sysobjects"
	cQuery += " WHERE xtype = 'TR'"
	cQuery += "   AND name  = 'DATAHORACONTRATOZENVIA'"
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
	
	If Empty( ( cAliasT )->TABELA )
		
		cSQL := " CREATE TRIGGER [dbo].[DATAHORACONTRATOZENVIA]"
		cMsg := "Trigger Contrato Zenvia (SZ1) CRIADA."

	Else
	
		cSQL := " ALTER TRIGGER [dbo].[DATAHORACONTRATOZENVIA]"
		cMsg := "Trigger Contrato Zenvia (SZ1) ALTERADA."
		
	EndIf
	
	( cAliasT )->( dbCloseArea() )
	
	cSQL += " ON [dbo].[SZ1010]"
	cSQL += " AFTER INSERT, UPDATE, DELETE AS"
	cSQL += " Declare"
	cSQL += "     @LNOTA INT"
	cSQL += " Begin"  
	cSQL += "    Select @LNOTA = R_E_C_N_O_"
	cSQL += "    From INSERTED"
	cSQL += "    	UPDATE SZ1010" 
	cSQL += "    	SET Z1_ZENDTHR = SYSDATETIME()"
	cSQL += "  		FROM SZ1010"
	cSQL += "		WHERE @LNOTA = SZ1010.R_E_C_N_O_"      
	cSQL += " End"
	
	If ( TCSQLExec( cSQL ) < 0 )
	
	    Return MsgStop( "TCSQLError() " + TCSQLError() )
		cSQL := ""
	     
	Else
	
		MsgInfo(cMsg)
		cSQL := ""
		
	EndIf		
//+======================================================+

//+------------------------------------------------------------+			
//| Verifica se existe a Trigger no Contrato X Contato Zenvia  |
//| Se existe altera a Trigger do contrario cria               |
//+------------------------------------------------------------+
	cAliasT := GetNextAlias()
	cQuery := " SELECT name, OBJECT_NAME(parent_obj) AS TABELA"
	cQuery += " FROM sys.sysobjects"
	cQuery += " WHERE xtype = 'TR'"
	cQuery += "   AND name  = 'DATAHORACTOCONTZENVIA'"
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
	
	If Empty( ( cAliasT )->TABELA )
		
		cSQL := " CREATE TRIGGER [dbo].[DATAHORACTOCONTZENVIA]"
		cMsg := "Trigger Contrato x Contato Zenvia (SZ2) CRIADA."

	Else
	
		cSQL := " ALTER TRIGGER [dbo].[DATAHORACTOCONTZENVIA]"
		cMsg := "Trigger Contrato x Contato Zenvia (SZ2) ALTERADA."
		
	EndIf
	
	( cAliasT )->( dbCloseArea() )
	
	cSQL += " ON [dbo].[SZ2010]"
	cSQL += " AFTER INSERT, UPDATE, DELETE AS"
	cSQL += " Declare"
	cSQL += "     @LNOTA INT"
	cSQL += " Begin"  
	cSQL += "    Select @LNOTA = R_E_C_N_O_"
	cSQL += "    From INSERTED"
	cSQL += "    	UPDATE SZ2010" 
	cSQL += "    	SET Z2_ZENDTHR = SYSDATETIME()"
	cSQL += "  		FROM SZ2010"
	cSQL += "		WHERE @LNOTA = SZ2010.R_E_C_N_O_"      
	cSQL += " End"
	
	If ( TCSQLExec( cSQL ) < 0 )
	
	    Return MsgStop( "TCSQLError() " + TCSQLError() )
		cSQL := ""
	     
	Else
	
		MsgInfo(cMsg)
		cSQL := ""
		
	EndIf		



//+--------------------------------------------------+			
//| Verifica se existe a Trigger no Contas a Receber |
//| Se existe altera a Trigger do contrario cria     |
//+--------------------------------------------------+
	cAliasT := GetNextAlias()
	cQuery := " SELECT name, OBJECT_NAME(parent_obj) AS TABELA"
	cQuery += " FROM sys.sysobjects"
	cQuery += " WHERE xtype = 'TR'"
	cQuery += "   AND name  = 'DATAHORACONTARECEBER'"
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
	
	If Empty( ( cAliasT )->TABELA )
		
		cSQL := " CREATE TRIGGER [dbo].[DATAHORACONTARECEBER]"
		cMsg := "Trigger Contas a Receber (SE1) CRIADA."

	Else
	
		cSQL := " ALTER TRIGGER [dbo].[DATAHORACONTARECEBER]"
		cMsg := "Trigger Contas a Receber (SE1) ALTERADA."
		
	EndIf
	
	( cAliasT )->( dbCloseArea() )
	
	cSQL += " ON [dbo].[SE1010]"
	cSQL += " AFTER INSERT, UPDATE, DELETE AS"
	cSQL += " Declare"
	cSQL += "     @LNOTA INT"
	cSQL += " Begin"  
	cSQL += "    Select @LNOTA = R_E_C_N_O_"
	cSQL += "    From INSERTED"
	cSQL += "    	UPDATE SE1010" 
	cSQL += "    	SET E1_ZENDTHR = SYSDATETIME()"
	cSQL += "  		FROM SE1010"
	cSQL += "		WHERE @LNOTA = SE1010.R_E_C_N_O_"      
	cSQL += "		  AND SE1010.E1_PREFIXO <> '" + "GES" + "'" 
	cSQL += " End"
	
	If ( TCSQLExec( cSQL ) < 0 )
	
	    Return MsgStop( "TCSQLError() " + TCSQLError() )
		cSQL := ""
	     
	Else
	
		MsgInfo(cMsg)
		cSQL := ""
		
	EndIf		
//+======================================================+	

//+--------------------------------------------------+			
//| Verifica se existe a Trigger no Pedido de Venda  |
//| Se existe altera a Trigger do contrario cria     |
//+--------------------------------------------------+
	cAliasT := GetNextAlias()
	cQuery := " SELECT name, OBJECT_NAME(parent_obj) AS TABELA"
	cQuery += " FROM sys.sysobjects"
	cQuery += " WHERE xtype = 'TR'"
	cQuery += "   AND name  = 'DATAHORAPEDIDOVENDA'"
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
	
	If Empty( ( cAliasT )->TABELA )
		
		cSQL := " CREATE TRIGGER [dbo].[DATAHORAPEDIDOVENDA]"
		cMsg := "Trigger Pedido de Venda (SC5) CRIADA."

	Else
	
		cSQL := " ALTER TRIGGER [dbo].[DATAHORAPEDIDOVENDA]"
		cMsg := "Trigger Pedido de Venda (SC5) ALTERADA."
		
	EndIf
	
	( cAliasT )->( dbCloseArea() )
	
	cSQL += " ON [dbo].[SC5010]"
	cSQL += " AFTER INSERT, UPDATE, DELETE AS"
	cSQL += " Declare"
	cSQL += "     @LNOTA INT"
	cSQL += " Begin"  
	cSQL += "    Select @LNOTA = R_E_C_N_O_"
	cSQL += "    From INSERTED"
	cSQL += "    	UPDATE SC5010" 
	cSQL += "    	SET C5_ZENDTHR = SYSDATETIME()"
	cSQL += "  		FROM SC5010"
	cSQL += "		WHERE @LNOTA = SC5010.R_E_C_N_O_"      
	cSQL += " End"
	
	If ( TCSQLExec( cSQL ) < 0 )
	
	    Return MsgStop( "TCSQLError() " + TCSQLError() )
		cSQL := ""
	     
	Else
	
		MsgInfo(cMsg)
		cSQL := ""
		
	EndIf		
//+======================================================+	

/*
//+--------------------------------------------------+			
//| Verifica se existe a Trigger no Pedido de Venda  |
//| Se existe altera a Trigger do contrario cria     |
//+--------------------------------------------------+
	cAliasT := GetNextAlias()
	cQuery := " SELECT name, OBJECT_NAME(parent_obj) AS TABELA"
	cQuery += " FROM sys.sysobjects"
	cQuery += " WHERE xtype = 'TR'"
	cQuery += "   AND name  = 'DATAHORAPEDIDOVENDA'"
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
	
	If Empty( ( cAliasT )->TABELA )
		
		cSQL := " CREATE TRIGGER [dbo].[DATAHORAPEDIDOVENDA]"
		cMsg := "Trigger Pedido de Venda (SC6) CRIADA."

	Else
	
		cSQL := " ALTER TRIGGER [dbo].[DATAHORAPEDIDOVENDA]"
		cMsg := "Trigger Pedido de Venda (SC6) ALTERADA."
		
	EndIf
	
	( cAliasT )->( dbCloseArea() )
	
	cSQL += " ON [dbo].[SC6010]"
	cSQL += " AFTER INSERT, UPDATE, DELETE AS"
	cSQL += " Declare"
	cSQL += "     @LNOTA INT"
	cSQL += " Begin"  
	cSQL += "    Select @LNOTA = R_E_C_N_O_"
	cSQL += "    From INSERTED"
	cSQL += "    	UPDATE SC5010" 
	cSQL += "    	SET C5_ZENDTHR = SYSDATETIME()"
	cSQL += "  		FROM SC5010"
	cSQL += "		WHERE @LNOTA = SC5010.R_E_C_N_O_"      
	cSQL += " End"
	
	If ( TCSQLExec( cSQL ) < 0 )
	
	    Return MsgStop( "TCSQLError() " + TCSQLError() )
		cSQL := ""
	     
	Else
	
		MsgInfo(cMsg)
		cSQL := ""
		
	EndIf		
*/

//+======================================================+

//+----------------------------------------------+			
//| Verifica se existe a Trigger na Nota Fiscal  |
//| Se existe altera a Trigger do contrario cria |
//+----------------------------------------------+
	cAliasT := GetNextAlias()
	cQuery := " SELECT name, OBJECT_NAME(parent_obj) AS TABELA"
	cQuery += " FROM sys.sysobjects"
	cQuery += " WHERE xtype = 'TR'"
	cQuery += "   AND name  = 'DATAHORANOTAFISCAL'"
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
	
	If Empty( ( cAliasT )->TABELA )
		
		cSQL := " CREATE TRIGGER [dbo].[DATAHORANOTAFISCAL]"
		cMsg := "Trigger Nota Fiscal (SF2) CRIADA."

	Else
	
		cSQL := " ALTER TRIGGER [dbo].[DATAHORANOTAFISCAL]"
		cMsg := "Trigger Nota Fiscal (SF2) ALTERADA."
		
	EndIf
	
	( cAliasT )->( dbCloseArea() )
	
	cSQL += " ON [dbo].[SF2010]"
	cSQL += " AFTER INSERT, UPDATE, DELETE AS"
	cSQL += " Declare"
	cSQL += "     @LNOTA INT"
	cSQL += " Begin"  
	cSQL += "    Select @LNOTA = R_E_C_N_O_"
	cSQL += "    From INSERTED"
	cSQL += "    	UPDATE SF2010" 
	cSQL += "    	SET F2_ZENDTHR = SYSDATETIME()"
	cSQL += "  		FROM SF2010"
	cSQL += "		WHERE @LNOTA = SF2010.R_E_C_N_O_"      
	cSQL += " End"
	
	If ( TCSQLExec( cSQL ) < 0 )
	
	    Return MsgStop( "TCSQLError() " + TCSQLError() )
		cSQL := ""
	     
	Else
	
		MsgInfo(cMsg)
		cSQL := ""
		
	EndIf		
//+======================================================+

//+----------------------------------------------+			
//| Verifica se existe a Trigger na Nota Fiscal  |
//| Se existe altera a Trigger do contrario cria |
//+----------------------------------------------+
	cAliasT := GetNextAlias()
	cQuery := " SELECT name, OBJECT_NAME(parent_obj) AS TABELA"
	cQuery += " FROM sys.sysobjects"
	cQuery += " WHERE xtype = 'TR'"
	cQuery += "   AND name  = 'DATAHORANOTAFISCALF3'"
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
	
	If Empty( ( cAliasT )->TABELA )
		
		cSQL := " CREATE TRIGGER [dbo].[DATAHORANOTAFISCALF3]"
		cMsg := "Trigger Nota Fiscal (SF3) CRIADA."

	Else
	
		cSQL := " ALTER TRIGGER [dbo].[DATAHORANOTAFISCALF3]"
		cMsg := "Trigger Nota Fiscal (SF3) ALTERADA."
		
	EndIf
	
	( cAliasT )->( dbCloseArea() )
	
	cSQL += " ON [dbo].[SF3010]"
	cSQL += " AFTER INSERT, UPDATE, DELETE AS"
	cSQL += " Declare"
	cSQL += "     @LNOTA INT"
	cSQL += " Begin"  
	cSQL += "    Select @LNOTA = R_E_C_N_O_"
	cSQL += "    From INSERTED"
	cSQL += "    	UPDATE SF3010" 
	cSQL += "    	SET F3_ZENDTHR = SYSDATETIME()"
	cSQL += "  		FROM SF3010"
	cSQL += "		WHERE @LNOTA = SF3010.R_E_C_N_O_"      
	cSQL += " End"
	
	If ( TCSQLExec( cSQL ) < 0 )
	
	    Return MsgStop( "TCSQLError() " + TCSQLError() )
		cSQL := ""
	     
	Else
	
		MsgInfo(cMsg)
		cSQL := ""
		
	EndIf		
//+======================================================+

/*

//+------------------------------------------------------------+			
//| Verifica se existe a Trigger no Contrato X Contato Zenvia  |
//| Se existe altera a Trigger do contrario cria               |
//+------------------------------------------------------------+
	cAliasT := GetNextAlias()
	cQuery := " SELECT name, OBJECT_NAME(parent_obj) AS TABELA"
	cQuery += " FROM sys.sysobjects"
	cQuery += " WHERE xtype = 'TR'"
	cQuery += "   AND name  = 'ZENVIAPREPAGO_NRONFE'"
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T. )
	
	If Empty( ( cAliasT )->TABELA )
		
		cSQL := " CREATE TRIGGER [dbo].[ZENVIAPREPAGO_NRONFE]"
		cMsg := "Trigger Link Pre-Pago x Nota Fiscal Zenvia (SF3) CRIADA."

	Else
	
		cSQL := " ALTER TRIGGER [dbo].[ZENVIAPREPAGO_NRONFE]"
		cMsg := "Trigger Link Pre-Pago x Nota Fiscal Zenvia (SF3) CRIADA."
		
	EndIf
	
	( cAliasT )->( dbCloseArea() )
	
	cSQL += " ON [dbo].[SF3010]"
	cSQL += " AFTER UPDATE AS"
	cSQL += " Declare"
	cSQL += "     @LNOTA INT"
	cSQL += " Begin"  
	cSQL += "    Select @LNOTA = R_E_C_N_O_"
	cSQL += "    From INSERTED"
	cSQL += "    	UPDATE SE1010" 
	cSQL += "    	SET E1_NFELTR = F3_NFELETR"
	cSQL += "  		FROM SE1010 SE1, SF3010 SF3"
	cSQL += "		WHERE SE1.E1_FILIAL = SF3.F3_FILIAL"
	cSQL += "         AND SE1.E1_
	
	cSQL += " End"
	
	If ( TCSQLExec( cSQL ) < 0 )
	
	    Return MsgStop( "TCSQLError() " + TCSQLError() )
		cSQL := ""
	     
	Else
	
		MsgInfo(cMsg)
		cSQL := ""
		
	EndIf		
//+=============

*/


		
Return

