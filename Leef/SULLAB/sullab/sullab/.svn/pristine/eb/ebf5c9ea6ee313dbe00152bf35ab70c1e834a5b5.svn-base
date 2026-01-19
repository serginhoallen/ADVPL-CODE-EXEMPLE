#INCLUDE "TOTVS.CH" 

class ManutencaoCtrl

    data cNomeCli  as String
    data cLocalCli as String
    data cLoja     as string
    data aRetItens as Array
    data nQtdKm    as Integer
    data nValKm    as Integer
    data cEstCli   as String

    Method new() Constructor
    Method GetInfoKm()
    Method GetInfoItens()
    Method getItens()   
    Method getNomeCli() 
    Method getLocalCli()
    Method getQtdKm()   
    Method getValKm() 
    Method getEstCli()
    Method getLojacli()  
    
endClass

Method new() class ManutencaoCtrl

    ::cNomeCli  := ""  
    ::cLocalCli := "" 
    ::cLoja     := "" 
    ::cEstCli   := ""
    ::aRetItens := {}   
    ::nQtdKm    := 0   
    ::nValKm    := 0   

Return

Method GetInfoKm(cCliente,cLoja) class ManutencaoCtrl
    
    Local lRet  := .F.
    Local cQry  := ""
    Local cASA1 := GeTNextAlias()
    
    cQry := "SELECT SA1.A1_NOME,SA1.A1_LOJA,SA1.A1_EST,SA1.A1_COD_MUN,SA1.A1_MUN  "
    cQry += "FROM "+ RETSQLNAME('SA1') +" SA1 "
    cQry += "WHERE SA1.A1_FILIAL = '"+xFilial('SA1')+"' " 
    cQry += "AND SA1.A1_COD = '"+cCliente+"' " 
    cQry += "AND SA1.A1_LOJA = '"+cLoja+"' " 
    cQry += "AND SA1.D_E_L_E_T_ <> '*' "
    
    dbUseArea( .T., "TOPCONN", TcGenQry(,,cQry),cASA1, .T., .T. )
		
	do While (cASA1)->(!Eof())
	     ::cNomeCli    := (cASA1)->A1_NOME
         ::cLoja       := (cASA1)->A1_LOJA
         ::nQtdKm      := u_ValidKM((cASA1)->A1_EST,(cASA1)->A1_COD_MUN)[1]
         ::nValKm      := SUPERGETMV('ES_VALORKM',.T.,0,FWCodFil())
         ::cEstCli     := (cASA1)->A1_EST
         ::cLocalCli   := (cASA1)->A1_MUN
         lRet := .t.
	(cASA1)->(dbSkip())
	EndDo
		
    (cASA1)->(dbCloseArea())
       
Return lRet

Method GetInfoItens(cCodEqp) class ManutencaoCtrl
    Local lRet  := .F.
    Local cQry  := ""
    Local cAZE6 := GetNextAlias()

    ::aRetItens := {}

    if !Empty(::cNomeCli)   .and.;  
        !Empty(::cLocalCli) .and.;   
        !Empty(::nQtdKm)    .and.;   
        !Empty(::nValKm)    .and.;
        !Empty(cCodEqp)

        cQry := "SELECT ZE6.ZE6_CONSUM,ZE6.ZE6_DESCON,ZE6.ZE6_QUANT,ZE6.ZE6_VALOR "
        cQry += "FROM "+ RETSQLNAME('ZE6') +" ZE6 "
        cQry += "WHERE ZE6.ZE6_FILIAL = '"+xFilial('ZE6')+"' " 
        cQry += "AND ZE6.ZE6_CODMAQ = '"+cCodEqp+"' " 
        cQry += "AND ZE6.D_E_L_E_T_ <> '*' "

        dbUseArea( .T., "TOPCONN", TcGenQry(,,cQry),cAZE6, .T., .T. )
		
		do While (cAZE6)->(!Eof())
		    aadd(::aRetItens,{(cAZE6)->ZE6_CONSUM,;
                              (cAZE6)->ZE6_DESCON,;
                              (cAZE6)->ZE6_QUANT,;
                              (cAZE6)->ZE6_VALOR})
		(cAZE6)->(dbSkip())
		EndDo
		
        (cAZE6)->(dbCloseArea())

        if !Empty(::aRetItens)
            lRet := .T.
        endIf

    endIf
Return lRet

Method getItens() class ManutencaoCtrl
Return ::aRetItens

Method getNomeCli() class ManutencaoCtrl
Return ::cNomeCli  

Method getLocalCli() class ManutencaoCtrl
Return ::cLocalCli 

Method getQtdKm() class ManutencaoCtrl
Return ::nQtdKm

Method getValKm() class ManutencaoCtrl
Return ::nValKm 

Method getLojacli() class ManutencaoCtrl
Return ::cLoja   

Method getEstCli() class ManutencaoCtrl
Return ::cEstCli   