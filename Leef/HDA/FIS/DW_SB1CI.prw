// Autor:      Elaine Ballico
// Data:       22/07/2013
// Descricao:  Totaliza B1_CI dos componentes do SB1
//                                                                                                                                                            (
// Historico de alteracoes:
//

// --------------------------------------------------------------------------
#include "protheus.ch"                 
#include "rwmake.ch"
//#include "tbiconn.ch"

user function DW_SB1CI()


	Local cCadastro := "Totaliza CI dos Componentes do Produto Pai"
	Local aSays     := {}
	Local aButtons  := {}
	Local nOpca     := 0
	Local lPerg     := .F.

//PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01"

//	private _sArqLog := U_NomeLog ()
//	u_logId ()



 	cPerg    := "DW_SB1CI"

	_ValidPerg ()                  


    AADD(aSays,"  Este programa tem como objetivo atualizar o valor             ")
	AADD(aSays,"  do Custo de Importacao dos componetes no Produto Pai.         ")

    AADD(aButtons, { 5,.T.,{|| lPerg := Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpca := If(( lPerg .Or. Pergunte(cPerg,.T.)) .And. _TudoOk() , 1, 2 ), If( nOpca == 1, FechaBatch(), Nil ) }})
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

	FormBatch( cCadastro, aSays, aButtons )

	If nOpca == 1
	
	   Processa( { |lEnd| _Calcula() } )
	Endif
	U_HDPFIS01()	
return



// --------------------------------------------------------------------------
Static Function _TudoOk ()
	Local _aArea    := GetArea()
	Local _lRet     := .T.
	RestArea(_aArea)
Return(_lRet)

// --------------------------------------------------------------------------
Static Function _Calcula ()
	local _sQuery    := ""
	local _lContinua := .T.
	local _xRet      := 0
    local _aEstrut   := {}
    local _aEst      := {}
    local _nTotCI    := 0 
    local _nQuant    := 1
    local _dData     := ddatabase
    local _nQtde     := 0
	local _nCompon	 :=0
	local _n		 :=0
	local _n2		 :=0
	cQuery := "SELECT B1_COD PROD  "
	cQuery += " FROM  " + RetSQLName ("SB1") + " SB1 " 
	cQuery += " WHERE SB1.B1_COD BETWEEN '" + mv_par01  + "' AND '" + mv_par02 + "'"
	cQuery += " AND SB1.B1_FILIAL = '" + xfilial ("SB1") + "'"
	cQuery += " AND SB1.D_E_L_E_T_ = ' ' "

//	U_LOG (_sQuery)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TODSB1",.F., .T.)
	dbSelectArea("TODSB1")

	count to _nRecCount
	if _nRecCount == 0
		MsgInfo ("Nao foi encontrado nenhum Produto. Verifique parametros.")
	endif

	TODSB1->(dbgotop ())
	procregua (_nRecCount)
	while !TODSB1->(Eof())
		incproc ("Lendo os Produtos...")
		      
        _cCodProd := TODSB1->PROD 
        

    	// Le a estrutura detalhada do item.
    	_aEstrut := U_ML_Comp2 (_cCodProd, ;  // cod. produto cuja estrutura deve ser lida
    	_nQuant, ;  // Quantidade do produto, Se nao informada, assume 1
    	".T.", ;  // Expressao para filtro do SG1. Assumir que SB1 e SG1 estarao posicionados no COMPONENTE.
    	_dData, ;  // Data para teste de validade dos componentes. Se nao informado, assume a data base do sistema.
    	.F., ;  // Indica se deve considerar estoque atual como disponivel.
    	.F., ;  // Indica se deve considerar estoque em poder de terceiros como disponivel.
    	.F., ;  // Indica se deve considerar saldo empenhado.
    	.F., ;  // Indica se deve considerar saldo em pedidos.
    	.F., ;  // Indica se deve ler dias de producao / compra (campo B1_LE).
     	NIL, ;  // Se informado, indica qual roteiro de operacoes deve ser lido, para cada subconjunto.
    	.F., ;  // Indica se deve ser considerado setup no tempo da operacao.
    	".T.", ;  // Expressao para filtro do SG2. Assumir que o SG2 estarah posicionados na operacao.
    	.F., ;  // Indica se deve incluir o pai no inicio da lista de componentes.
    	.F.)  // Indica se deve ler operacoes (SG2).

        // Retorno: array com a estrutura nivel a nivel, sendo que cada linha tem os seguintes dados:
        // 1 - Nivel
        // 2 - Codigo do componente
        // 3 - Quantidade do componente neste nivel
        // 4 - Quantidade acumulada do componente (depende da quantidade do pai, do campo G1_FIVAR e do estoque.)
        // 5 - Saldo em estoque
        // 6 - Saldo em poder de terceiros
        // 7 - Caminho de itens percorridos para chegar ateh o componente atual (codigos concatenados em uma string)
        // 8 - Numero de dias de producao, acumulado pela estrutura.
        // 8 - Saldo empenhado
        // 9 - Saldo em pedidos
        // 10 - Array com as operacoes
     	for _nCompon = 1 to len (_aEstrut)
	    	_sNivel     := _aEstrut [_nCompon, 1]
	        _sCod       := _aEstrut [_nCompon, 2]
	        //_nQtde      := _aEstrut [_nCompon, 3]
	        _nQtde      := _aEstrut [_nCompon, 4]
	               
	        _sPos       := AT(",", _aEstrut [_nCompon, 7])
            _sPai       := _aEstrut [_nCompon, 7]
	        while _sPos > 0
	           _sPai    := substr(_sPai, _sPos+1)
               _sPos    := AT(",", _sPai)
	        enddo                        
	        
            _sPai       := alltrim(_sPai)
            _sPai       := iif(empty(_sPai),  _cCodProd, _sPai)
	    	                                     
	    	aadd(_aEst, {_sPai, _sCod, _sNivel, 0, 0, _nQtde})
        
    	next
                 
     	for _n = 1 to len (_aEst)  // atribui o valor do CI (se existir) individualmente
     	    _sProd  := _aEst[_n, 2]  
     	    _nQtde  := _aEst[_n, 6]
     	    if _nQtde = 0
     	       _nQtde = 1
     	    endif  
            _vCI = fBuscaCpo ("SB1", 1, xfilial ("SB1") + _sProd, "B1_CI")
            if empty(_vCI)
               _vCI := 0
            endif
            _aEst[_n, 4] := (_vCI * _nQtde)//CI Estrutura
        next

        _sPai := ""
        aSort(_aEst,,, {|_x, _y| _x[3] > _y[3] })   // ordenar decrescente pelo campo nivel (3)
                                 
       if len (_aEst) > 0 
          _nNivel := _aEst[1,3]     
       else         
          _nNivel := 0
       endif   
  _nTotCI := 0      
        while _nNivel > 1
        
         	for _n = 1 to len (_aEst)  // atribui o totalizador do CI
          
        	    if _nNivel == _aEst[_n, 3]
            	    _sPai   := _aEst[_n, 1]  
             	    _sProd  := _aEst[_n, 2]        
         	        _nTotCI := 0                 
         	                
                    for _n2 = 1 to len(_aEst)
                        if ((_aEst[_n2, 1] == _sPai) .and. (_aEst[_n2, 3] == _nNivel))
                            _nTotCI := _nTotCI + _aEst[_n2, 5] + _aEst[_n2, 4]
                            //_nTotCI := _nTotCI + _aEst[_n2, 5] + _aEst[_n2, 6] //20150909 adicionado o total do CI 
                        endif                        

                    next     
                  	/*
                  	if _nNivel-1 > 1
           			_sPos = ascan (_aEst, {|_aVal| alltrim(_aVal [2]) == _sPai .AND. _aVal [3] == (_nNivel - 1)})
           			else
           			//_sPos = ascan (_aEst, {|_aVal| alltrim(_aVal [1]) == _sPai .AND. _aVal [3] == (_nNivel    )})
           			_sPos = ascan (_aEst, {|_aVal| _aVal [3] == (_nNivel    )})
           			endif
           			*/
           			_sPos = ascan (_aEst, {|_aVal| alltrim(_aVal [2]) == _sPai .AND. _aVal [3] == (_nNivel - 1)})
           			
           			if _sPos == 0 
           			  // _aEst [_n, 5] := _nTotCI
           			endif
           			
        			if _sPos > 0 
        			//	if _aEst [_sPos, 5] == 0 .and.  _nNivel <> 1  //20160113 - para nao duplicar valorees
		        		_aEst [_sPos, 5] := _nTotCI
		        		//endif
        			endif                    
                    
                endif
                    
             next
            _nNivel := _nNivel - 1
        enddo    
            

        while _nNivel == 1
        
         	for _n = 1 to len (_aEst)  // atribui o totalizador do CI
          
        	    if _nNivel == _aEst[_n, 3]
            	    _sPai   := _aEst[_n, 1]  
             	    _sProd  := _aEst[_n, 2]        
         	        _nTotCI := 0                 
         	                
                    //for _n2 = 1 to len(_aEst)
                        if ((_aEst[_n, 1] == _sPai) .and. (_aEst[_n, 3] == _nNivel))
                            _nTotCI := _nTotCI + _aEst[_n, 5] + _aEst[_n, 4]
                        endif                        
                    //next     

        			if _nTotCI > 0 
		        		_aEst [_n, 5] := _nTotCI
        			endif                    
                    
                endif
                    
             next
            _nNivel := _nNivel - 1
        enddo 
                                                                         
        _nTotCI := 0                 
       	for _n = 1 to len (_aEst)  // soma valor total FCI
       	    if _aEst[_n, 3] = 1
       	       //_nTotCI :=  _nTotCI + _aEst[_n, 5] 
       	       _nTotCI :=  _nTotCI + _aEst[_n, 5] //20151209     + _aEst[_n, 4] //20150909 adicionado o total do CI 
       	    endif                                         	
       	next

        _tot := 0
	    // Grava valores calculados 
    	dbSelectArea("SB1")
    	dbsetorder(1)
    	//If DbSeek(xFilial("SB1")+ TODSB1->PROD,.F.)
    	DbSeek(xFilial("SB1") + TODSB1->PROD)   
    	If found()
	    	reclock ("SB1", .F.)        
	    	//_nTotCI := Round(_nTotCI,2)
	    	
	    	//alert("TOTCI: "+cvaltochar(_nTotCI)+" roundTOTCI: "+cvaltochar(Round(_nTotCI, 2)))
	    	//alert("PERCI: "+cvaltochar(((_nTotCI / B1_VLVENDA) * 100))+" roundPERCI: "+cvaltochar(Round(((_nTotCI / B1_VLVENDA) * 100), 2)))
	    	SB1 -> B1_TOTCI  := Round(_nTotCI, 2)
	    	//20160502
	    	_tot := Round(_nTotCI, 2)
	    	//20160502
    		//SB1 -> B1_PERCI  := Round( IIF(B1_VLVENDA >0, ((_nTotCI / B1_VLVENDA) * 100), 0), 2)
    		SB1 -> B1_PERCI  := Round( IIF(B1_VLVENDA >0, ((_tot / B1_VLVENDA) * 100), 0), 2)
    		msunlock ()
    	endif

        _nTotCI := 0                 

    	TODSB1 -> (dbskip ())
        _aEstrut := {}
        _aEst    := {}

	enddo
//RESET ENVIRONMENT
	TODSB1 -> (dbclosearea ())

return


// --------------------------------------------------------------------------
// Cria Perguntas no SX1
Static Function _ValidPerg ()
	local _aRegsPerg := {}
	local _aDefaults := {}

//                     PERGUNT                           TIPO TAM DEC VALID F3        Opcoes                               Help
	aadd (_aRegsPerg, {01, "Produto Inicial               ", "C", 30, 0,  "",   "SB1 ", {},                                 ""})
	aadd (_aRegsPerg, {02, "Produto Final                 ", "C", 30, 0,  "",   "SB1 ", {},                                 ""})
//	aadd (_aRegsPerg, {03, "Data Inicial                  ", "D", 8,  0,  "",   "",     {},                                 "Data Inicial"})
//	aadd (_aRegsPerg, {04, "Data Final                    ", "D", 8,  0,  "",   "",     {},                                 "Data Final"})

	U_ValPerg2(cPerg, _aRegsPerg, {}, _aDefaults)
return

