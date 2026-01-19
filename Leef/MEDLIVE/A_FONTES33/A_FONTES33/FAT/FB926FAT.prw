#Include 'Protheus.ch'
#Include "TopConn.ch"

/*/{Protheus.doc} FB926FAT
Validacao SC9 para Expedicao	
@author Claudio Henrique Ferreira	
@since 02/02/2017
@version 1.0
@param pedido,item, produto, lote, qtd
@return lvalida
/*/

User Function FB926FAT(cPED,cITEM,cPROD, cLOTE, nQtd  )
	Local lValida:= .T.
	Local cCRLF		:= chr(13) + chr(10)

	cQuery := "  SELECT " + CRLF
	cQuery += "  C9_PEDIDO, C9_ITEM, C9_PRODUTO, C9_LOTECTL, C9_QTDLIB, C9_BLEST, C9_BLCRED " + CRLF
	cQuery += " FROM " + RetSqlTab("SC9") +cCRLF
	cQuery += " WHERE  "+cCRLF
	cQuery += "	SC9.D_E_L_E_T_ <> '*' "+cCRLF
	cQuery += " AND C9_FILIAL = '"+xFilial("SC9")+"' "+cCRLF
	cQuery += " AND C9_PEDIDO = '"+cPED+"' "+cCRLF
	cQuery += " AND C9_ITEM = '"+cITEM+"' "+cCRLF
	cQuery += " AND C9_PRODUTO = '"+cPROD+"' "+cCRLF
	cQuery += " AND C9_LOTECTL = '"+cLOTE+"' "+cCRLF
	
	MemoWrite( "C:\Temp\FB926FAT.TXT", cQuery )
	
	TCQUERY cQuery NEW ALIAS "TRB"
	
	TRB->( dbGoTop() )
	IF !TRB->( EOF() )
		//IF !( Empty( SC9->C9_BLCRED ) .OR. AllTrim( SC9->C9_BLCRED ) == "10" ) .OR. !( Empty( SC9->C9_BLEST ) .OR. AllTrim( SC9->C9_BLEST ) == "10" ) //!empty(TRB->C9_BLEST) .or. !empty(TRB->C9_BLCRED)
		IF !empty(TRB->C9_BLCRED)
		 	
		 	If AllTrim( SC9->C9_BLCRED ) <> "10"
			
				lValida:= .F.
				
				MsgInfo("Bloqueio por Credito", "FB926FAT - Validacao")
			
			Endif
			
		endif
		
		IF !empty(TRB->C9_BLEST)
		 	
		 	If AllTrim( SC9->C9_BLEST ) <> "10"
			
				lValida:= .F.
				
				MsgInfo("Bloqueio por Estoque", "FB926FAT - Validacao")
			
			Endif
			
		endif		
	
		IF lValida .and. (TRB->C9_QTDLIB < nQtd)
			lValida:= .F.
			MsgInfo("Bloqueio por Quantidade.", "FB926FAT - Validacao")
		endif
        
	else
		lValida:= .T.
		MsgInfo("Dados nao Encontrados.", "FB926FAT - Validacao")
	Endif
	
	TRB->( dbCloseArea() ) 
     
Return lValida

