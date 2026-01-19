#include 'protheus.ch'
#include 'parmtype.ch'
#include 'Totvs.ch'

/*--------------------------------------------------------------------------------------------------*
| Func:  MT410TOK()                                                     									 |
| Autor: Valmor Marchi                                              											 |
| Data:  18/11/2021                                                   									 	 |
| Desc:  Este ponto de entrada é executado ao clicar no botão OK e pode ser usado para validar a    |
         confirmação das operações: incluir,  alterar, copiar, excluir                              |	
|		 https://tdn.totvs.com/pages/releaseview.action?pageId=6784353						 					 |
|																																	 |
| Alterações .:  /                                                            						    |
*--------------------------------------------------------------------------------------------------*/

User Function MT410TOK()
   Local _lRet := .T.
   Local _sUsuario := ""
   Local _sInfMot := ""
   Local _nOpc := PARAMIXB[1] // Ex: 1 - Exclusão, 2-Visualização, 3-Inclusão, 4-Alteração
   Local _aCli := {}
		
   If _nOpc = 1 //Exclusao
      _sUsuario := UsrRetname(RetCodUsr())
      While Empty(Alltrim(_sInfMot))
         _sInfMot := Alltrim( U__Get("Informe o motivo da Exclusão do Pedido", ;
         "C", ;
         200, ;
         "", ;
         "", ;
         SPACE(200),;
         "Exclusão de Pedido"))
         
         If Empty(Alltrim(_sInfMot))
            MSGALERT("É obrigatório informar o motivo da exclusão do Pedido de Venda.")
             _lRet := .F.
            Exit
         EndIf
      EndDo	

      If _lRet
         RecLock("SC5",.F.)
            SC5->C5_MOTEXC  := "EXC - "+_sInfMot
            SC5->C5_USREXC  := Alltrim(_sUsuario)
            SC5->C5_DTEXC   := DTOS(Date())
         MsUnlock()
      EndIf
   ElseIf _nOpc = 3 //Inclusão
      //20211123 - Marchi - Em caso de cópia de pedido, altera o ID do B2B do pedido de Origem
      If !Empty(M->C5_B2BPDID) .And. SC5->C5_B2BPDID == M->C5_B2BPDID
         RecLock("SC5", .F.)
            SC5->C5_B2BPDID := Alltrim(SC5->C5_B2BPDID)+"C"
         MsUnlock()        
      Endif  
   EndIf
  
   // Verifica se tem títulos em atrasado e manda email
   If _nOpc = 3 //Inclusão
      EnvMail(M->C5_CLIENTE)
   EndIf

Return _lRet


Static Function EnvMail(_Cliente)

	Local _aTit := {}

	//Carrega informações dos títulos
	_cddAtraz := alltrim(Str(1))     
	_cDATA    := " GETDATE()"
	cAliasTMP := GetNextAlias() //20181009

	_sQuery := " SELECT E1_CLIENTE, A1_NREDUZ, A1_NOME, A1_EMAIL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_EMISSAO, E1_VENCREA, E1_VALOR, "
	_sQuery += " E1_SALDO, E1_PORTADO, E1_CONTA, E1_AGEDEP, E1_VEND1, DATEDIFF(DD, E1_VENCREA, "+_cDATA+") as DIAS"
	_sQuery += " FROM " + RetSQLName ("SE1") + " SE1, " + RetSQLName ("SA1") + " SA1 "
	_sQuery += " WHERE SE1.D_E_L_E_T_ = '' "
	_sQuery += " AND SA1.D_E_L_E_T_ = '' "
	_sQuery += " AND A1_COD = E1_CLIENTE AND A1_LOJA = E1_LOJA"
	_sQuery += " AND E1_SALDO > 0 "
	_sQuery += " AND E1_CLIENTE = '"+ _Cliente +"'"
   _sQuery += " AND E1_TIPO IN ('NF ','CH ','DP ') " 
	_sQuery += " AND DATEDIFF(DD, E1_VENCREA, "+_cDATA+") > " + _cddAtraz + " "
	_sQuery += " ORDER BY E1_CLIENTE, E1_LOJA, E1_PREFIXO, E1_NUM, E1_PARCELA "


	DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), cAliasTMP, .F., .T.)
	dbselectarea(cAliasTMP)
	dbgotop()

	Do While (cAliasTMP)->(!Eof())
		
		AADD(_aTit, {(cAliasTMP)->E1_NUM,(cAliasTMP)->E1_PARCELA,STOD((cAliasTMP)->E1_EMISSAO),STOD((cAliasTMP)->E1_VENCREA),(cAliasTMP)->E1_SALDO,(cAliasTMP)->DIAS, M->C5_NUM,(cAliasTMP)->E1_CLIENTE+" - "+(cAliasTMP)->A1_NOME})

		(cAliasTMP)->(DbSkip())

	ENDDO

	if Len(_aTit) > 0
		EnvMail2(_aTit)
	endif	

	DbCloseArea(cAliasTMP)

Return

Static Function EnvMail2(_aPedImp) 
	Local _cDest := "financeiro@diwibom.com.br;financeiro01@diwibom.com.br;ti@diwibom.com.br"
	Local i := 0
	
	_cNomeFrom := "Diwibom - Pedido Bloqueado: " + M->C5_NUM
	_cFrom     := SuperGetMv("DW_MEDIFRO")
	_aFiles    := {}

	If Len (_aPedImp) > 0
		oProcess := Nil
		oProcess := TWFProcess():New( "WMW", "Diwibom - Pedido Bloqueado: " + M->C5_NUM )
		oProcess:NewTask("WMW", "\workflow\fontes\pedBloqt.html") 
		oHtml := oProcess:oHTML

		oProcess:cSubject :=  "Diwibom - Pedido Bloqueado: " + M->C5_NUM 

		//AAdd( (oHtml:ValByName( "cliente"   )), _aPedImp[1][8])
		//AAdd( (oHtml:ValByName( "pedido"    )), _aPedImp[1][7])	

		oHtml:ValByName( "pedido", _aPedImp[1][7])
		oHtml:ValByName( "cliente", _aPedImp[1][8])


		For i := 1 To Len(_aPedImp)		
		
 			AAdd( (oHtml:ValByName( "p.titulo"   )), _aPedImp[i][1])	
			//AAdd( (oHtml:ValByName( "p.parcela"  )), _aPedImp[i][2])	
			AAdd( (oHtml:ValByName( "p.emissao"  )), _aPedImp[i][3])	
			AAdd( (oHtml:ValByName( "p.vencto"   )), _aPedImp[i][4])	
			AAdd( (oHtml:ValByName( "p.valor"    )), _aPedImp[i][5])	
			AAdd( (oHtml:ValByName( "p.dias"     )), _aPedImp[i][6])	

  			AAdd( (oHtml:ValByName( "p.cliente2"   )), _aPedImp[i][8])

//			AAdd( (oHtml:ValByName( "p.pedido"      )), _aPedImp[i][7])	
	
		Next
		
		oProcess:cFromName:= _cNomeFrom
		oProcess:cFromAddr:= _cFrom
		oProcess:cTo      := _cDest
		oProcess:Start()

		oProcess:Free() 

	EndIf
Return
