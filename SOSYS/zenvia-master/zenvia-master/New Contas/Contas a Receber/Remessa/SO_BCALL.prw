#INCLUDE 'Protheus.ch'
#INCLUDE 'totvs.ch'
#INCLUDE 'topconn.ch'

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: SO_BCALL.PRW                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Sosys Business Insight            									##
// Data......: 27/02/2020                                                           ##
// Objetivo..: Busca os borderos criados e envia para gerar o arquivo CNAB.			##
// 			   Ordem: sbornum > SO_BCALL  > so_sfina150 || NewBaixa					##
// 																					##
// ###################################################################################

User Function SO_BCALL(nBanco, cPort)
    
    Private aData
    Private cQBord 
    Private nCountBord := 0    
    Private ret :=  .F.              
    
    Conout("5 - Iniciando BCALL")
    
	IIF( Select('TMPABORD')  !=0, TMPABORD->(DbCLoseArea()  ), )    
	cQBord			:= "	SELECT E1_NUMBOR, E1_PORTADO	" 
	cQBord			+= "	FROM " + RetSqlName("SE1")
	cQBord			+= "	WHERE LTRIM(E1_IDCNAB) = ''	     "
	cQBord			+= "	AND E1_PORTADO = '" + cPort + "' " // Banco que sera gerado
	cQBord			+= "	AND LTRIM(E1_NUMBOR) <> ''		 "
	cQBord			+= "	AND D_E_L_E_T_ <> '*' 		 	 " 
	cQBord			+= "	GROUP BY E1_NUMBOR, E1_PORTADO   "
    
	Conout("SO_BCALL - Query: " + cQBord)

    dbUseArea(.T., "TOPCONN", TCGenQry(,,cQBord), "TMPABORD", .F., .T.)     
    
	DbSelectArea("TMPABORD") 
	
	WHILE TMPABORD->(!EOF())
	    nCountBord := (nCountBord + 1)
        aData := {}
        
        aadd(aData, TMPABORD->E1_NUMBOR)
        aadd(aData, TMPABORD->E1_PORTADO)
        Conout("SO_BCALL - Gerando arquivo para: " + TMPABORD->E1_NUMBOR )
        U_SFina150(aData, nBanco)            
        
    	TMPABORD->(dbSkip())
    ENDDO	

	DbCloseArea() 
	                              
	If nCountBord > 0
		Conout("SO_BCALL - Geracao finalizada. " + cValToChar(nCountBord) + " borderos afetados.") 
		ret := .t.
	End            
	
Return ret