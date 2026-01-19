#include "protheus.ch"
#include "topconn.ch"

/*/{Protheus.doc}P.E - CriaSXE

Ponto de entrada para retornar o próximo número que deve ser utilizado na inicialização da numeração. Este ponto de entrada é recomendado
para casos em que deseja-se alterar a regra padrão de descoberta do próximo número.
A execução deste ponto de entrada, ocorre em casos de perda das tabelas SXE/SXF ( versões legado ) e de reinicialização do License Server.

@author: Súlivan Simões Silva - Email: sulivansimoes@gmail.com
@since : 15/10/2019
@version : 1.0
@param   : PARAMIXB, array, Vetor contendo as informações que poderão ser utilizadas pelo P.E.
@return  : cRet, caracter, Número que será utilizado pelo controle de numeração.
Caso seja retornado Nulo ( NIL ), a regra padrão do sistema será aplicada. Esta função nunca deve retornar uma string vazia.

@Lik     : 1 - http://tdn.totvs.com/pages/releaseview.action?pageId=6815179      
2 - https://centraldeatendimento.totvs.com/hc/pt-br/articles/360019303171-MP-ADVPL-CRIASXE-PARA-SOLUCIONAR-LACUNAS-NO-CONTROLE-DE-NUMERA%C3%87%C3%83O


@obs : MANUTENÇÕES FEITAS NO CÓDIGO:
--------------------------------------------------------------------------------------------                   
Versão gerada:
Data:
Responsável:
Log: [Fale aqui o que foi feito]
--------------------------------------------------------------------------------------------       
/*/               

User function mBrwZZS   
	LOCAL cAlias := "ZZS"



	PRIVATE cCadastro := "Cadastro de numeração SXE"

	PRIVATE aRotina     := { }



	AADD(aRotina, { "Pesquisar", "AxPesqui", 0, 1 })

	AADD(aRotina, { "Visualizar", "AxVisual"  , 0, 2 })

	AADD(aRotina, { "Incluir"      , "AxInclui"   , 0, 3 })

	AADD(aRotina, { "Alterar"     , "AxAltera"  , 0, 4 })

	AADD(aRotina, { "Excluir"     , "AxDeleta" , 0, 5 })



	dbSelectArea(cAlias)

	dbSetOrder(1)

	mBrowse(6, 1, 22, 75, cAlias)



RETURN NIL




user function CRIASXE()

	local aArea     := getArea()      
	Local cAlias_   := paramixb[1]
	local cCpoSx8   := paramixb[2]
	local cAlias_Sx8:= paramixb[3]
	local nOrdSX8   := paramixb[4]
	local aTabelas  := {}         //Tabelas que irão permitir a execução do P.E
	local cTabela   := ""         //Alias corrente que irá permitir a execução do P.E.      
	local nCount    := 0                                                                    
	local cQuery    := ""         //Na query eu vejo o ultimo número que tá no banco.
	local cProxNum  := Nil        //Retorno da função.
	Local nTamNum := 0
	Local _cFilial:="    "
	Local _NoFilial:=""

	dbSelectArea('SX2')
		SX2->(dbSetOrder(1))
		If  SX2->(dbSeek( cAlias_))
			If SX2->X2_MODO="E"
				
				dbSelectArea('SX3')
				SX3->( dbSetOrder(1) )
				SX3->( dbSeek( cAlias_ +"01" ) )
			
				_NoFilial:=X3_CAMPO
					_cFilial:=FWCodFil()
				DbSelectArea("SX3")
			Else
			
			_cFilial:=FWCodFil()
			
			EndIf
			
		EndIf
		DbSelectArea("SX2")
		
	ConOut("[u_CRIASXE] 01 - Entrou no ponto de entrada CRIASXE / Se nao tiver log entre mensagem 01 e 02, nao foi feito nada aqui!")      
	dbSelectArea('ZZS')
	dbSetOrder(1)


	If  dbSeek(_cFilial + cAlias_  )
		While ZZS->(!Eof()) .AND. ZZS->ZZS_CAMPO==cAlias_ 
		  	aAdd(aTabelas,{ZZS->ZZS_FILIAL,ZZS->ZZS_CAMPO,ZZS->ZZS_TAMSX3,ZZS->ZZS_VLINI,ZZS->ZZS_VLFIM}) //
			ZZS->(DbSkip ())
		EndDo
	EndIf

	DbSelectArea("ZZS")
	//Percorro array e vejo se tabela corrente deve executar o P.E              
	for nCount := 1 to  len(aTabelas)
		if( cAlias_ $ aTabelas[nCount,2] )
			cZZS_FILIAL:= aTabelas[nCount,1]
			cTabela := aTabelas[nCount,2]
			cZZS_TAMSX3:= aTabelas[nCount,3]
			cZZS_VLINI:= AllTrim(aTabelas[nCount,4])
			cZZS_VLFIM:=  AllTrim(aTabelas[nCount,5])

			ConOut("[u_CRIASXE] ->  TRATATIVA | Sera ajustado via P.E numeracao automatica: "+ cAlias_ + " - " +;
			cCpoSx8 + " - " + cAlias_Sx8 + " - " + cValToChar(nOrdSX8) )    
			nTamNum := TamSX3(cCpoSx8)[1]
			If cZZS_TAMSX3!=nTamNum
				dbSelectArea('ZZS')
				dbSetOrder(1)
				If ZZS->( MsSeek( xFilial("ZZS")+cTabela))
					RecLock('ZZS', .F.)
					ZZS->ZZS_TAMSX3=nTamNum
					ZZS->(MsUnlock())
					ConfirmSX8()
					DbSelectArea("ZZS")
				EndIf
			EndIf		 
			exit
		endif    
	next
	//Se a tabela corrente estiver na coleção de tabelas E as variáveis dos parâmetros não estiverem com problema.
	If( !empty(cTabela) .AND.  ! ( empty(cAlias_) .AND. empty(cCpoSx8) ) )        
		ConOut("[u_CRIASXE] ->  Antes de criar consulta para pegar ultimo numero do campo "+cCpoSx8 )  
		cQuery := " SELECT MAX("+ cCpoSx8+ ") AS ULTIMO_NUM FROM "+ RetSqlName(cAlias_) +" AS TMP "
		cQuery += " WHERE TMP.D_E_L_E_T_ = '' "
		cQuery += " AND isnumeric(" + cCpoSx8 + " )= 1 "
		If cZZS_VLINI!=""
			cQuery += " AND " + cCpoSx8 + " > '" + cZZS_VLINI  + "'"
		EndIf
		If cZZS_VLFIM!=""
			cQuery += " AND " + cCpoSx8 + " < '" + cZZS_VLFIM  + "'"
		EndIf
		If _NoFilial!=""
		cQuery += " AND" + _NoFilial + "='" + cZZS_VLFIM  + "'"
		EndIf
		
		cQuery := changeQuery(cQuery)
		TcQuery cQuery New Alias 'TMP_QRY'
		ConOut("[u_CRIASXE] ->  Depois de criar consulta para pegar ultimo número do campo "+cCpoSx8 )                
		//Caso a query retorne ultimo número
		if( !TMP_QRY->(eof() ) )
			cProxNum := soma1(TMP_QRY->ULTIMO_NUM) //pego ultimo código e somo 1
			ConOut("[u_CRIASXE] ->  Proximo numero do campo  "+cCpoSx8+" sera "+cProxNum )             
		else
			ConOut("[u_CRIASXE] ->  A query veio vazia ou ocorreu algum problema, nao conseguiu incrementar o proximo numero do campo"+cCpoSx8 )                               
		endif
		TMP_QRY->( dbCloseArea() )                 
	endif
	ConOut("[u_CRIASXE] 02 - Encerrou taferas no ponto de entrada CRIASXE")  
	restArea( aArea )
return cProxNum