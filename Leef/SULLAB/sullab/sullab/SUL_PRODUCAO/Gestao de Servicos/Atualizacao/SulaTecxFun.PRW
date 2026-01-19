#include "totvs.ch" 

#DEFINE TIPO '2|3|5'
#DEFINE TIPO_ORCAMENTO '1'

//-------------------------------------------------------------------
/*/{Protheus.doc} MailTecnico
Função para envio de email para o tecnico no momento do agendamento dele 
com alguma ordem de serviço. Chamano no PE no final da gravao da rotina
TECA500 - Agedamento de Atendente.
@author  Samuel Schneider
@since   30/05/19
@version 1.0
/*/
//-------------------------------------------------------------------

User Function MailTecnico()
    Local aCabec    := {}
    Local aItens    := {}
    Local cMemo     := ""
    Local cMailTec  := AA1->AA1_EMAIL
    //Local cMaps     := "https://www.google.com/maps/search/?api=1&query="
    Local cQuery    :=  StrTran( SA1->A1_END, " ", "-" ) +  StrTran( SA1->A1_MUN, " ", "-" )+;
                        '-'+SA1->A1_EST

    aadd(aCabec,SA1->A1_COD+'-'+SA1->A1_LOJA)
    aadd(aCabec,Alltrim(SA1->A1_NOME))
    aadd(aCabec,AllTrim( AA1->AA1_NOMTEC ))
    aadd(aCabec,AllTrim( SA1->A1_END ))
    aadd(aCabec,AllTrim( SA1->A1_MUN ))
    aadd(aCabec,AllTrim( SA1->A1_EST ))
    aadd(aCabec,AllTrim( SA1->A1_TEL ))

    dbSelectArea('AB7')
    dbSetOrder(1)
    iF dbSeek(xFilial('AB7')+ABB->ABB_NUMOS)
        AADD(aItens,{AB7->AB7_CODPRO,;
                     POSICIONE('SB1',1,xFilial('SB1')+AB7->AB7_CODPRO,'B1_DESC'),;
                     AB7->AB7_NUMSER,;
                     AB7->AB7_CLASSI,;
                     POSICIONE('SX5',1,xFilial('SX5')+'A3'+AB7_CLASSI,'X5_DESCRI'),;
                     IIF(ALTERA,M->ABB_DTINI,ABB->ABB_DTINI),;
                     IIF(ALTERA,M->ABB_HRINI,ABB->ABB_HRINI),; 
                     IIF(ALTERA,M->ABB_DTFIM,ABB->ABB_DTFIM),;
                     IIF(ALTERA,M->ABB_HRFIM,ABB->ABB_HRFIM)})

        //dbSelectArea('AB2')
        //dbSetOrder(1)
        //if dbSeek(xFilial('AB2')+SUBSTR(AB7->AB7_NRCHAM,1,TamSx3('AB1_NRCHAM')[1]))
          cMemo += "<ul>"
          //do While AB2->(!Eof()) .AND. AB2->AB2_FILIAL+AB2->AB2_NRCHAM == AB7->AB7_FILIAL+SUBSTR(AB7->AB7_NRCHAM,1,TamSx3('AB1_NRCHAM')[1])  
            //For nX := 1 To MlCount(AB2->AB2_MEMO)
                  //cMemo += "<li>"+MemoLine(AB2->AB2_MEMO,,nX)+"</li>"
                  ///cMemo +="<li>"+Alltrim(MSMM(AB2->AB2_MEMO))+"</li>"
                  cMemo +="<li>"+Alltrim(MSMM(AB7->AB7_MEMO1))+"</li>"
            //Next nX
          //AB2->(dbSkip())
          //endDo
          cMemo += "</ul>"                     
        //endIf

    endIf
    
    if !Empty(aCabec)   .and.   !Empty(aItens)    .and.   !Empty(cMailTec)
        U_EnvMailTec(aCabec,aItens,cMemo,cMailTec,.T.,"")
    endIf
Return()


//-------------------------------------------------------------------
/*/{Protheus.doc} ValidGrv
	Função valida ultimo status cadastrado para o chamado tecnico
	caso seja pendente atualiza registro na AB1 campo AB1_STATUS com P
	Troca a legenda para a cor laranja.
    Controla o envio de email para o técnico responsavel.
@author  Samuel Schneider
@since   30/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ValidGrv()

    Local aArea    as Array 
    Local aAB1     as Array 
    Local aAB2     as Array 
    Local nPosTipo as Numeric
    Local nCntFor  as Numeric
    Local nUsado   as Numeric
    Local aCabec   as Array
    Local aItens   as Array
    Local cMemo    as Array
    Local cMailTec as Character
    Local nPosItem as Numeric
    
    aArea    :=  GetArea() 
    aAB1     := AB1->(GetArea()) 
    aAB2     := AB2->(GetArea()) 
    aCabec   := {}
    aItens   := {}
    cMemo    := ""
    nUsado   := Len(aHeader)
    nCntFor  := 0
    cMailTec := Posicione("AA1",1,xFilial("AA1")+M->AB1_TECNIC,'AA1_EMAIL')

    nPosPrd    := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_CODPRO"})
    nPosDesc   := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_DESPRO"})
    nPosNumSer := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_NUMSER"})
    nPosItem   := aScan(aHeader,{|x| AllTrim(x[2])=="AB2_ITEM"})
    nPosClass  := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_CLASSI"})
    nPosCodPr  := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_CODPRB"})
    nPosMemo   := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_MEMO2"})
    
    
    nPosTipo := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_TIPO"})
    nLastPos := Len(aCols)   
    
    if ALTERA .or. INCLUI
	    
	    if  !aCols[nLastPos,Len(aHeader)+1]   
            if aCols[nLastPos,nPosTipo] $ TIPO .and. Len(aCols) > 1 
                dbSelectArea('AB1')
                dbSetOrder(1)
                If dbSeek(xFilial('AB1')+M->AB1_NRCHAM)
                    
                    AB1->(RecLock("AB1",.F.))
                        AB1->AB1_STATUS := 'E'
                    AB1->(msUnlock())

                    dbSelectArea("AB2")
                    For nCntFor := 1 To Len(aCols)-1
                        if ( !aCols[nCntFor][nUsado+1] .AND. !Empty(aCols[nCntFor][nPosPrd]) )
                            dbSelectArea("AB2")
                            dbSetOrder(1)
                            if ( dbSeek(xFilial("AB2")+M->AB1_NRCHAM+aCols[nCntFor][nPosItem]) )
                                    AB2->(RecLock("AB2",.F.))
                                        AB2->AB2_TIPO := '5'
                                    AB2->(msUnlock())
                            endIf

                        endIf
                    next nCntFor

                endIf
            endIf 
	    endIf
	     	/*If MsgYesNo('Enviar email para o Técnico?')
	        //DADOS PARA O ENVIO DO EMAIL
	        aadd(aCabec,M->AB1_NRCHAM)
	        aadd(aCabec,M->AB1_CODCLI+'/'+M->AB1_LOJA)
	        aadd(aCabec,Posicione("SA1",1,xFilial("SA1")+M->AB1_CODCLI+M->AB1_LOJA,'A1_NOME'))
	        aadd(aCabec,M->AB1_EMISSA)
			cMemo += "<ul>"
	        For a := 1 To Len(aCols)
	            aadd(aItens,{aCols[a,nPosPrd],;
	                         aCols[a,nPosDesc],;
	                         aCols[a,nPosNumSer],;
	                         aCols[a,nPosClass],;
	                         Posicione('SX5',1,xFilial("SX5")+PADR('A3',TamSx3('X5_TABELA')[1],'')+PADR(aCols[a,nPosClass],TamSx3('X5_CHAVE')[1],''),'X5_DESCRI'),;
	                         aCols[a,nPosCodPr],;
	                         Posicione('AAG',1,xFilial("AAG")+PADR(aCols[a,nPosCodPr],TamSx3('AAG_CODPRB')[1],''),'AAG_DESCRI')})
				
	            For nX := 1 To MlCount(aCols[a,nPosMemo])
	                cMemo += "<li>"+MemoLine(aCols[a,nPosMemo],,nX)+"</li>"
	            Next nX
	            
	        Next a
			cMemo += "</ul>"
	        If !Empty(aCabec) .and. !Empty(aItens)
	
	            //U_EnvMailTec(aCabec,aItens,cMemo,cMailTec)
	
	        EndIf
		EndIf*/


	    
	EndIf

    RestArea(aArea)    
    RestArea(aAB1)
    RestArea(aAB2)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidLine
	Função valida se houve alteração em algum resgistro do acols
    que ja esteja cadastrado no banco.
    Tbm utilizada para validar o DELETE da linha.
@author  Samuel Schneider
@since   30/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ValidLine(_aHeader,_aCols,_nPos,_lDel)

    Local lRet           as Logical
    Local aAIB           as Array
    Local aNewLinha      as Array
    Local nPosItem       as Numeric
    Local lExec          as Logical
    Local cNrCh          as character
    Local cItem          as character
    Local cString        as character
    Local cMemoAcols     as character
    Local nTam           as Numeric
    
    default _lDel := .F.
    
    nTam 	   := Len(Space(TamSx3("YP_TEXTO")[1]))
    aNewLinha  := {}
    cMemoAcols := ""
    cString    := ""
    lExec      := IIF(!_lDel,PARAMIXB[1],.T.) 
    aAIB       := AIB->(GetArea())
    lRet       := .F.
    nPosItem   := aScan(_aHeader,{|x|AllTrim(x[2])=="AB2_ITEM"})
    nPosMemo   := aScan(_aHeader,{|x|AllTrim(x[2])=="AB2_MEMO2"})

    cNrCh   := M->AB1_NRCHAM
    cItem   := _aCols[_nPos,nPosItem]

    dbSelectArea('AB2')
    dbSetOrder(1)
    If AB2->(DbSeek(xFilial("AB2")+PADR(cNrCh,TAMSX3('AB2_NRCHAM')[1],'')+PADR(cItem,TAMSX3('AB2_ITEM')[1],'')))
        If _lDel
            lRet := .T.
        ElseIf lExec 
            For  xx := 1 To AB2->(FCount())
                cCampoAtu:= "AB2->"+AB2->(fieldName(xx))
                cCampoAt1:= &cCampoAtu
                If Ascan(_aHeader,{|x| Alltrim("AB2->"+x[2]) == Alltrim(cCampoAtu) }) > 0
                    nPos := Ascan(_aHeader,{|x| Alltrim("AB2->"+x[2]) == Alltrim(cCampoAtu) }) 
                    IF  Alltrim(cCampoAtu) == 'AB2->AB2_TIPO'
                        IF aCols[n,nPos] <> '5'
                            If &cCampoAtu <> aCols[n,nPos]  
                             lRet := .T.
                            EndIf
                        ENDIF
                    ENDIF
                EndIf
            Next xx
        Else
            lRet := .T.
        EndIf
    EndIf

    RestArea(aAIB)

    Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} fValidMemo
	Função chamada no X3_WHEN do campo AB2_MEMO2
    Sera permitido apenas visualização das infos do campos MEMO
    dos itens que ja foram cadastrados para o atendimento.
    Itens novos poderam ter suas observações informadas.

@author  Samuel Schneider
@since   30/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
User Function fValidMemo()    
    Local lRet      as Logical
    Local nPosItem  as numeric
    Local cNrCh     as character
    Local cItem     as character

    lRet     := .T.
    nPosItem := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_ITEM"})
    cNrCh    := M->AB1_NRCHAM
    cItem    := aCols[n,nPosItem]

    dbSelectArea('AB2')
    dbSetOrder(1)
    If AB2->(DbSeek(xFilial("AB2")+PADR(cNrCh,TAMSX3('AB2_NRCHAM')[1],'')+PADR(cItem,TAMSX3('AB2_ITEM')[1],'')))
        lRet := .F.
    EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} EnvMailTec
	Funcao Monta a estrutura do corpo do email para envio
@author  Samuel Schneider
@since   30/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
User Function EnvMailTec(aCabec,aItens,cMemo,cMailTec,lAGENDA,cMaps)

    Local cMsg   as character
    Local cMemo  as Character
    Local aCabec as Array
    Local aItens as Array
    Local nI     as Numeric
    Local lRet   as Logical
    Local cMailTec as character
    Local aAttach   as array

    PRIVATE lEnd      	:= .F.

    default lAGENDA     := .F. //SE FOI CHAMADO NA ROTINA DE AGENDAMENTO 

    cMsg     := ""
    aCabec   := aCabec
    aItens   := aItens
    cMemo    := cMemo
    nI       := 0
    lRet     := .T.
    cMailTec := cMailTec
    aAttach  := {}
 
    //Envia Email para o Tecnico 
    cMsg := '<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">'
    cMsg += '	<html>'
    cMsg += '		<head>'
    cMsg += '			<meta content="text/html; charset=UTF-8" http-equiv="content-type">'
    If !lAGENDA
        cMsg += '			<title>Chamado Técnico</title>	'
    ELSE
        cMsg += '			<title> Agenda - Ordem de Serviço</title>	'
    ENDIF
    cMsg += '		</head>'
    cMsg += '		<body>'
    cMsg += '			<table style="text-align: center; width: 100%;" border="0" cellpadding="0" cellspacing="0">'
    cMsg += '				<tbody>'
    cMsg += '				<tr>'
    If !lAGENDA
        cMsg += '					<td style="background-color: rgb(255, 204, 153);"><big><span style="font-weight: bold; font-family: Tahoma">Chamado Técnico</span></big></td>	'
    ELSE
        cMsg += '					<td style="background-color: rgb(255, 204, 153);"><big><span style="font-weight: bold; font-family: Tahoma"> Agenda - Ordem de Serviço </span></big></td>	'
    ENDIF
    cMsg += '				</tr>'
    cMsg += '				</tbody>'
    cMsg += '			</table>'
    If !lAGENDA
        cMsg += '			<table style="text-align: left; width: 100%;" border="0" cellpadding="0" cellspacing="0">'
        cMsg += '				<tbody>'
        cMsg += '				<tr>'
        cMsg += '					<td><big style="font-weight: bold; font-family: Arial;">Data do Chamado: '+DTOC(aCabec[4])+'</big></td>	'
        cMsg += '				</tr>'
        cMsg += '				</tbody>'
        cMsg += '			</table>'
        cMsg += '			<br>'
    ELSE
        cMsg += '			<table style="text-align: left; width: 100%;" border="0" cellpadding="0" cellspacing="0">'
        cMsg += '				<tbody>'
        cMsg += '				<tr>'
        cMsg += '					<td><big style="font-weight: bold; font-family: Arial;">Ordem de Serviço: '+ABB->ABB_NUMOS+'</big></td>	'
        cMsg += '				</tr>'
        cMsg += '				<tr>'
        cMsg += '					<td><big style="font-weight: bold; font-family: Arial;">Atendente: '+aCabec[3]+'</big></td>	'
        cMsg += '				</tr>'
        cMsg += '				</tbody>'
        cMsg += '			</table>'
        cMsg += '			<br>'
    ENDIF
    //cMsg += '				<table border="0" cellpadding="0" cellspacing="0" width="100%">'
    //cMsg += '					<tbody>'
    //cMsg += '					<tr>'
    //cMsg += '						<td bgcolor="#074b85"><img src="pic_invis.gif" height="1" width="1"></td>'
    //cMsg += '					</tr>'
    //cMsg += '					</tbody>'
    //cMsg += '				</table>'
   /* cMsg += '				<table style="text-align: left; width: 100%;" border="0" cellpadding="0" cellspacing="2">'
    cMsg += '					<tbody>'
    cMsg += '					<tr>'
    cMsg += '						<td style="background-color: rgb(255, 204, 153);"><big style="font-weight: bold; font-family: Arial;">Dados Gerais</big></td> '
    cMsg += '					</tr>'
    cMsg += '					</tbody>'
    cMsg += '				</table>'
    cMsg += '				<table border="0" cellpadding="0" cellspacing="0" width="100%">'
    cMsg += '					<tbody>'
    cMsg += '					<tr>'
    cMsg += '						<td bgcolor="#074b85"><img src="pic_invis.gif" height="1" width="1"></td>'
    cMsg += '					</tr>'
    cMsg += '					</tbody>'
    cMsg += '				</table>'
    cMsg += '				<table style="text-align: left; width: 100%;" border="0" cellpadding="0" cellspacing="2">'
    cMsg += '				</table>'
    cMsg += '				<table border="0" cellpadding="0" cellspacing="0" width="100%">'
    cMsg += '					<tbody>'
    cMsg += '					<tr>'
    cMsg += '						<td bgcolor="#074b85"><img src="pic_invis.gif" height="1" width="1"></td>'
    cMsg += '					</tr>'
    cMsg += '					</tbody>'
    cMsg += '				</table>'*/
    cMsg += '				<table style="text-align: left; width: 100%; height: 24px;" border="0" cellpadding="0" cellspacing="2">'
    cMsg += '					<tbody>'
    IF !lAGENDA
        cMsg += '					<tr>'
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 5%; background-color: rgb(255, 204, 153);"><small>Nr.Chamado</small></td> '
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 5%; background-color: rgb(255, 204, 153);"><small>Cliente/Loja</small></td>	'
        cMsg += '						<td style="text-align: left; font-weight: bold; background-color: rgb(255, 204, 153); width: 10%;"><small>Nome Cliente</small></td>		'
        cMsg += '					</tr>'
        cMsg += '		      		<tr>'
        cMsg += '						<td style="width: 5%; font-family: Verdana; font-size: 11;">'+aCabec[1]+'</td>'
        cMsg += '						<td style="width: 5%; font-family: Verdana; font-size: 11;">'+aCabec[2]+'</td>'
        cMsg += '						<td style="width: 10%; font-family: Verdana; font-size: 11;">'+aCabec[3]+'</td>'
        cMsg += '		      		</tr>'
    ELSE
        cMsg += '					<tr>'
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 5%; background-color: rgb(255, 204, 153);"><small>'+AllTrim(RetTitle( "A1_COD" ))+'/'+AllTrim(RetTitle( "A1_LOJA" ))+'</small></td>	'
        cMsg += '						<td style="text-align: left; font-weight: bold; background-color: rgb(255, 204, 153); width: 10%;"><small>'+AllTrim(RetTitle( "A1_NOME" ))+'</small></td>		'
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 5%; background-color: rgb(255, 204, 153);"><small>'+AllTrim(RetTitle( "A1_END" ))+'</small></td>	'
        cMsg += '						<td style="text-align: left; font-weight: bold; background-color: rgb(255, 204, 153); width: 10%;"><small>'+AllTrim(RetTitle( "A1_MUN" ))+'</small></td>		'
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 5%; background-color: rgb(255, 204, 153);"><small>'+AllTrim(RetTitle( "A1_EST" ))+'</small></td>	'
        cMsg += '						<td style="text-align: left; font-weight: bold; background-color: rgb(255, 204, 153); width: 10%;"><small>'+AllTrim(RetTitle( "A1_TEL" ))+'</small></td>		'
        
        cMsg += '					</tr>'
        cMsg += '		      		<tr>'
        cMsg += '						<td style="width: 5%; font-family: Verdana; font-size: 11;">'+aCabec[1]+'</td>'
        cMsg += '						<td style="width: 10%; font-family: Verdana; font-size: 11;">'+aCabec[2]+'</td>'
        cMsg += '						<td style="width: 5%; font-family: Verdana; font-size: 11;">'+aCabec[4]+'</td>'
        cMsg += '						<td style="width: 10%; font-family: Verdana; font-size: 11;">'+aCabec[5]+'</td>'
        cMsg += '						<td style="width: 5%; font-family: Verdana; font-size: 11;">'+aCabec[6]+'</td>'
        cMsg += '						<td style="width: 10%; font-family: Verdana; font-size: 11;">'+aCabec[7]+'</td>'
        cMsg += '		      		</tr>'
    ENDIF
    cMsg += '					</tbody>'
    cMsg += '				</table>'
    //cMsg += '				<br>'
    cMsg += '				<br>'
    /*cMsg += '				<table border="0" cellpadding="0" cellspacing="0" width="100%">'
    cMsg += '					<tbody>'
    cMsg += '					<tr>'
    cMsg += '						<td bgcolor="#074b85"><img src="pic_invis.gif" height="1" width="1"></td>'
    cMsg += '					</tr>'
    cMsg += '					</tbody>'
    cMsg += '				</table>'*/
    cMsg += '				<table style="text-align: left; width: 100%; height: 24px;" border="0" cellpadding="0" cellspacing="2">'
    cMsg += '					<tbody>'
    cMsg += '					<tr>'
    IF !lAGENDA
        cMsg += '						<td style="font-weight: bold; width: 10%; text-align: left; background-color: rgb(255, 204, 153);"><big style="font-weight: bold; font-family: Arial;">Itens do Chamado</big></td>	'
    ELSE
        cMsg += '						<td style="font-weight: bold; width: 10%; text-align: left; background-color: rgb(255, 204, 153);"><big style="font-weight: bold; font-family: Arial;">Detalhes</big></td>	'
    ENDIF
    cMsg += '					</tr>'
    cMsg += '					</tbody>'
    cMsg += '				</table>'
    /*cMsg += '				<table border="0" cellpadding="0" cellspacing="0" width="100%">'
    cMsg += '					<tbody>'
    cMsg += '					<tr>'
    cMsg += '						<td bgcolor="#074b85"><img src="pic_invis.gif" height="1" width="1"></td>'
    cMsg += '					</tr>'
    cMsg += '					</tbody>'
    cMsg += '				</table>'
    cMsg += '				<table border="0" cellpadding="0" cellspacing="0" width="100%">'
    cMsg += '					<tbody>'
    cMsg += '					<tr>'
    cMsg += '						<td bgcolor="#074b85"><img src="pic_invis.gif" height="1" width="1"></td>'
    cMsg += '					</tr>'
    cMsg += '					</tbody>'
    cMsg += '				</table>'*/
    cMsg += '				<table style="text-align: left; width: 100%; height: 24px;" border="0" cellpadding="0" cellspacing="2">'
    cMsg += '					<tbody>'
    cMsg += '					<tr>'
    IF !lAGENDA
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 10%; background-color: rgb(255, 204, 153);"><small>Equipamento</small></td>  '
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 20%; background-color: rgb(255, 204, 153);"><small>Descrição</small></td> '
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 10%; background-color: rgb(255, 204, 153);"><small>Nº Serie</small></td>  '
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 10%; background-color: rgb(255, 204, 153);"><small>Classificação</small></td> '
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 20%; background-color: rgb(255, 204, 153);"><small>Descrição</small></td> '
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 10%; background-color: rgb(255, 204, 153);"><small>Ocorrência</small></td> '
        cMsg += '						<td style="text-align: center; font-weight: bold; width: 20%; background-color: rgb(255, 204, 153);"><small>Descrição</small></td>'
    ELSE
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 10%; background-color: rgb(255, 204, 153);"><small>Equipamento</small></td>  
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 20%; background-color: rgb(255, 204, 153);"><small>Descrição</small></td> 
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 10%; background-color: rgb(255, 204, 153);"><small>Nº Serie</small></td>  
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 10%; background-color: rgb(255, 204, 153);"><small>Classificação</small></td> 
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 15%; background-color: rgb(255, 204, 153);"><small>Descrição</small></td> 
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 10%; background-color: rgb(255, 204, 153);"><small>Data Inicial</small></td> 
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 10%; background-color: rgb(255, 204, 153);"><small>Hora Inicial</small></td>
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 10%; background-color: rgb(255, 204, 153);"><small>Data Final</small></td> 
        cMsg += '						<td style="text-align: left; font-weight: bold; width: 10%; background-color: rgb(255, 204, 153);"><small>Hora Final</small></td>

    ENDIF
    cMsg += '					</tr>'
    IF !lAGENDA

            For nI:=1 to Len(aItens)
        cMsg += '		      				<tr>'
        cMsg += '								<td style="width: 10%;  font-family: Verdana; font-size: 11;">'+aItens[nI,01]+'</td>'
        cMsg += '								<td style="width: 20%; font-family: Verdana; font-size: 11;">'+aItens[nI,02]+'</td>'
        cMsg += '								<td style="width: 10%;  font-family: Verdana; font-size: 11;">'+aItens[nI,03]+'</td>'
        cMsg += '								<td style="width: 10%; font-family: Verdana; font-size: 11;">'+aItens[nI,04]+'</td>'
        cMsg += '								<td style="width: 20%; font-family: Verdana; font-size: 11;">'+aItens[nI,05]+'</td>'
        cMsg += '								<td style="width: 10%; font-family: Verdana; font-size: 11;">'+aItens[nI,06]+'</td>'
        cMsg += '								<td style="width: 20%; font-family: Verdana; font-size: 11; text-align: center;">'+aItens[nI,07]+'</td>'
        cMsg += '		      				</tr>'
            Next nI
    ELSE
            For nI:=1 to Len(aItens)
        cMsg += '		      				<tr>'
        cMsg += '								<td style="width: 10%;  font-family: Verdana; font-size: 11;">'+aItens[nI,01]+'</td>'
        cMsg += '								<td style="width: 20%; font-family: Verdana; font-size: 11;">'+aItens[nI,02]+'</td>'
        cMsg += '								<td style="width: 10%;  font-family: Verdana; font-size: 11;">'+aItens[nI,03]+'</td>'
        cMsg += '								<td style="width: 10%; font-family: Verdana; font-size: 11;">'+aItens[nI,04]+'</td>'
        cMsg += '								<td style="width: 15%; font-family: Verdana; font-size: 11;">'+aItens[nI,05]+'</td>'
        cMsg += '								<td style="width: 10%; font-family: Verdana; font-size: 11;">'+dtoc(aItens[nI,06])+'</td>'
        cMsg += '								<td style="width: 10%; font-family: Verdana; font-size: 11;">'+aItens[nI,07]+'</td>'
        cMsg += '								<td style="width: 10%; font-family: Verdana; font-size: 11;">'+dtoc(aItens[nI,08])+'</td>'
        cMsg += '								<td style="width: 10%; font-family: Verdana; font-size: 11;">'+aItens[nI,09]+'</td>'
        cMsg += '		      				</tr>'
            Next nI
    ENDIF

    cMsg += '		      				<tr><td colspan="30"><hr width="100%"></td></tr>'
    cMsg += '							<tr><td style="font-weight: bold; width: 10%; text-align: left; background-color: rgb(255, 204, 153);"><big style="font-weight: bold; font-family: Arial;">Observação</big></td>'
    cMsg += '							<td colspan="2" style="width: 10%; font-family: Verdana; font-size: 11; text-align: center;">
    cMsg +=                              cMemo
    cMsg +=                             '</td>'
    cMsg += '							</tr>'
    cMsg += '					</tbody>'
    cMsg += '				</table>'
    cMsg += '				<br>'
    cMsg += '				<br>'
    cMsg += '				<table border="0" cellpadding="0" cellspacing="0" width="100%">'
    cMsg += '					<tbody>'
    cMsg += '					<tr>'
    cMsg += '						<td bgcolor="rgb(255, 204, 153);"><img src="pic_invis.gif" height="1" width="1"></td>'
    cMsg += '					</tr>'
    cMsg += '					</tbody>'
    cMsg += '				</table>'
    cMsg += '				<table style="width: 100%;" border="0" cellpadding="0" cellspacing="0">'
    cMsg += '					<tbody>'
    cMsg += '					<tr>'
    cMsg += '						<td class="Mini" style="vertical-align: baseline; font-family: Arial;"><small><small><strong>SULLAB - Gestão de Serviços</strong></small></small></td>'
    cMsg += '					</tr>'
    cMsg += '					</tbody>'
    cMsg += '				</table>'
    cMsg += '		</body>'
    cMsg += '	</html>'

    Processa({|lEnd| u_SendTecMail(cMsg,cMailTec,@lEnd,aAttach,aCabec[1],lAGENDA)},'Gestão de Serviços','Enviando Email',.F.)  

Return 
//-------------------------------------------------------------------
/*/{Protheus.doc} SendTecMail
	Função para envio de email
@author  Samuel Schneider
@since   30/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
User Function SendTecMail(cMsg,cEmail,lEnd,aAttach,cNrCha,lAgenda)

Local oMailServer 	:= Nil
Local cEmailTo   	:= ""
Local cEmailBcc		:= ""
Local cError    	:= ""  
Local cEMailAst 	:= IIF(lAgenda,'Ordem de Serviço','CHAMADO '+cNrCha)
Local cEmailBod 	:= cMsg
Local oMessage
Local lResult
Local aAnexo		:= {}

Local cAccount		:= GetMV( "MV_RELACNT",,"" ) //cuenta dominio
Local cPassword		:= GetMV( "MV_RELPSW",,""  ) //Pass de la cuenta dominio
Local cServer		:= GetMV( "MV_RELSERV",,"" )  //smtp del dominio
Local cAttach     	:= ""
Local cFrom   		:= cAccount              
Local lUseSSL     	:= GetMv("MV_RELSSL")        //Define se o envio e recebimento de E-Mail na rotina SPED utilizara conexao segura (SSL);
Local lAuth      	:= GetMv("MV_RELAUTH")       //Servidor de E-Mail necessita de Autenticacao? Determina se o Servidor necessita de Autenticacao;
Local lTls			:= GetMV( "MV_RELTLS",,"" ) //Informe si el servidor de SMTP tiene conexion del tipo segura ( SSL/TLS ).    
Local nX        	:= 0
Local nPort			:= GetMV( "MV_RELPORT",,25 ) //Define el Puerto que será utilizado para el envió del Email
Local aAttach		:= {} 
Local  lError		:= .T.
Local cTrErr		:= ""

cEmailTo 			:= cEmail
aAnexo 				:= Aclone(aAttach)

IncProc(OemToAnsi('Conectando ao Servidor de Email......'))              

     //Instancia o objeto do MailServer
     oMailServer:= TMailManager():New()
     If lAuth
        oMailServer:SetUseSSL(lUseSSL)    //Obs: Apenas se servidor de e-mail utiliza autenticacao SSL para envio
        oMailServer:SetUseTLS(lTls)       //Obs: Apenas se servidor de e-mail utiliza autenticacao TLS para recebimento
     EndIf

     oMailServer:Init("",cServer,cAccount,cPassword,0,nPort)  
                               
     If oMailServer:SetSmtpTimeOut(120) != 0
     	Help(" ",1,'Aviso',,OemToAnsi('Tempo do Servidor') ,4,5) 
     	Return .F.
     EndIf

     //Conexão com servidor
     nErr := oMailServer:smtpConnect()
     If nErr <> 0
     	cTrErr:= oMailServer:getErrorString(nErr)
     	Help(" ",1,'Aviso',,ctrErr,4,5) 
     	oMailServer:smtpDisconnect()
     	lError := .F. 
     	Return .F.
     EndIf
     IncProc(OemToAnsi("Enviando Email..." ))   
                               
     nErr := oMailServer:smtpAuth(cAccount, cPassword)
     If nErr <> 0
     	cTrErr := oMailServer:getErrorString(nErr)
     	Help(" ",1,'Aviso',,OemToAnsi('Autenticação com servidor SMTP') + cTrErr ,4,5)
     	oMailServer:smtpDisconnect()
     	return .F.
     EndIf
                               
     oMessage := tMailMessage():new()
     oMessage:clear()
     oMessage:cFrom := cFrom 
     oMessage:cTo := cEmailTo 
     oMessage:cCc := cEmailBcc
     oMessage:cSubject :=  cEMailAst
                
     oMessage:cBody := cEmailBod
                               
     For nX := 1 to Len(aAnexo)
     	oMessage:AddAttHTag("Content-ID: <" + aAnexo[nX] + ">") //Essa tag, é a referecia para o arquivo ser mostrado no corpo, o nome declarado nela deve ser o usado no HTML
     	oMessage:AttachFile(aAnexo[nX])                       //Adiciona um anexo, nesse caso a imagem esta no root
     Next nX
                               
     //Dispara o email          
     nErr := oMessage:send(oMailServer)
     If nErr <> 0
     	cTrErr := oMailServer:getErrorString(nErr)
     	Help(" ",1,'Aviso',,OemToAnsi('Erro no envio do Email') + cTrErr ,4,5)
     	oMailServer:smtpDisconnect()
     	Return .F.
     Else
      lResult := .T.
     EndIf

      //Desconecta do servidor
    oMailServer:smtpDisconnect()


Return(lResult)
//-------------------------------------------------------------------
/*/{Protheus.doc} CopiaLinha
    Função chamada a partir de F5
    na alteracao do chamado tecnico copia ultima linha valida
    do acols 
@author  Samuel Schneider
@since   30/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
User Function CopiaLinha()
   
   Local nPosOcr    := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_CODPRB"})
   Local nPosClas   := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_CLASSI"})
   Local nPosPrd    := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_CODPRO"})
   Local nPosNumSer := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_NUMSER"})
   Local nPosTipo   := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_TIPO"})

    if ALTERA
        aNewLinha := {}
        
        if n = len(aCols) 
            If !Empty(aCols[n,nPosPrd]) .and. !Empty(aCols[n,nPosNumSer]) .and.;
               !Empty(aCols[n,nPosOcr]) .and. !Empty(aCols[n,nPosClas])

                aNewLinha                := aClone(aCols[n])
                aNewLinha[1]             := StrZero(Len(aCols)+1,2)
                aNewLinha[nPosOcr]       := StrZero(val(aCols[n,nPosOcr])+1,tamsx3('AB2_CODPRB')[1])

                //aCols[n,nPosTipo]        := '5'
                
                aNewLinha[len(aCols[n])] := IIF(!aCols[n,len(aCols[n])],.F.,.F.)	
                aadd(aCols,aNewLinha)
                //runTrigger(2,len(aCols),,"AB2_CODPRB")
            else
                msgInfo('Preencher os campos CLASSIFICACAO/PRODUTO/NUMERO DE SERIE/OCORRENCIA')
            endIf
        else
            msgInfo('Posicione em cima da ultima linha incluida para copiar','Atenção')
        endif
    
        endif
        
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} ValidaOcor
    Função chamada no campo AB2_TIPO
    executa gatilho padrao do campo AB2_CODPRB
que deve ser carrega a partir do campo AB2_TIPO
@author  Samuel Schneider
@since   30/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
User Function ValidaOcor()

    Local nPosOcr    := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_CODPRB"})
    Local nPosTipo   := aScan(aHeader,{|x|AllTrim(x[2])=="AB2_TIPO"})
    Local cNewOcor := StrZero(val(aCols[n,nPosTipo])+1,tamsx3('AB2_CODPRB')[1])

    aCols[n,nPosOcr] := cNewOcor
    //RunTrigger(2,N,Nil,,"AB2_CODPRB")

Return .T.
//-------------------------------------------------------------------
/*/{Protheus.doc} SelectClass
    Função chamada no campo AB1_CODCLI - 
    executa consulta padrao do campo AB2_CLASSI ao informar o
    codigo do cliente
@author  Samuel Schneider
@since   30/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
User Function SelectClass()
    Local aArea     := GetArea()
    Local nPosOcor  := aScan(aHeader,{|x| x[2] == 'AB2_CLASSI'})
    Local nPosClass := aScan(aHeader,{|x| x[2] == 'AB2_DCLASS'})
    
    if INCLUI
        FWMsgRun(,{|| ConPad1(,,,"A3")},,"Carregando Classificações..."  )
        If !Empty(aCpoRet)
            if len(aCols) == 1
                cRet := aCpoRet[1]
                aCols[n,nPosOcor]  := cRet 
                aCols[n,nPosClass] := Posicione("SX5",1,xFilial("SX5")+ "A3" + aCols[n,nPosOcor],"X5_DESCRI") 
            endIf
        endIf
    endIf
    
    RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuStatusOrc
    Função chamada no PE AT400GRV 
    caso ultimo item da AB4 seja do tipo orcamento seta campo AB3_STATUS com P
@author  Samuel Schneider
@since   30/05/19
@version 1.0
/*/
//-------------------------------------------------------------------
User Function AtuStatusOrc()

    Local nLastPos := len(aCols)
    Local nPosTipo := aScan(aHeader,{|x| alltrim(x[2])== 'AB4_TIPO'})

    If  !aCols[nLastPos,Len(aHeader)+1]   
        If aCols[nLastPos,nPosTipo] == TIPO_ORCAMENTO 
            dbSelectArea('AB3')
            dbSetOrder(1)  
            If AB3->(DbSeek(xFilial("AB3")+M->AB3_NUMORC))  
                AB3->(RecLock('AB3',.F.))
                    AB3->AB3_STATUS := 'P'
                AB3->(MsUnlock())
            EndIf  
        EndIf
    EndIf

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} VldOSAgend.
    Função chamada no campo AB9_NUMOS 
    caso a OS selecionado nao tenha sido vinculado a um agendamento, nao permite
@author  Samuel Schneider
@since   30/05/19
@version 1.0
/*/
//-------------------------------------------------------------------

User Function VldOSAgend()
    Local aArea as Array
    Local aAB9  as Array 
    Local aABB  as Array 
    Local lRet  as Logical

    aArea := GetArea()
    aAB9  := AB9->(GetArea())
    aABB  := ABB->(GetArea())
    lRet  := .T.


    dbSelectArea('ABB')
    dbSetOrder(3)
    If !ABB->(dbSeek(xFilial('ABB')+SUBSTR(M->AB9_NUMOS,1,TAMSX3('ABB_NUMOS')[1])))
        lRet := .F.
        MsgInfo('Ordem de Serviço: '+SUBSTR(M->AB9_NUMOS,1,TAMSX3('ABB_NUMOS')[1]) +' não foi agendada','Atenção')
    endIf

    RestArea(aArea)
    RestArea(aAB9)
    RestArea(aABB)

Return lRet 


//-------------------------------------------------------------------
/*/{Protheus.doc} FiltroPlano.
    Função no ponto de entrada AT640FIL, filtra qual tipo de plano de
    manutenção deve ser gerada as OS
@author  Samuel Schneider
@since   30/05/19
@version 1.0
/*/
//-------------------------------------------------------------------

User Function FiltroPlano()
    Local oDlg      := Nil
    Local oSize     := Nil
    Local oQual     := Nil
    Local aTamCab   := {}
    Local nOpca     := 0
    Local aSizePed  := {30,20,270,531}
    Local aCab      := {}
    Local aCampos   := {}
    Local aAa8      := AA8->(GetArea())
    Local aArrayAA8 := {}
    Local nX        := 0
    Local oOk       := LoadBitMap(GetResources(), "LBOK")
    Local oNo       := LoadBitMap(GetResources(), "LBNO")
    Local cFilAA3   := Nil
    Local cFiltro   := ''

    AAdd(aCab," ")
    Aadd(aCampos,{"MARK","L","R",""})
    aadd(aTamCab,6)

    dbSelectArea("SX3")
	dbSetOrder(2)

    MsSeek("AA8_PLANO")
	AAdd(aCab,x3Titulo())
    Aadd(aCampos,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_CONTEXT,SX3->X3_PICTURE})
    aadd(aTamCab,CalcFieldSize(SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE,X3Titulo()))
    
    MsSeek("AA8_DESC")
	AAdd(aCab,x3Titulo())
    Aadd(aCampos,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_CONTEXT,SX3->X3_PICTURE})
    aadd(aTamCab,CalcFieldSize(SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE,X3Titulo()))

    dbSelectArea('AA8')
    dbSetOrder(1)
    Do While ('AA8')->(!Eof())
        Aadd(aArrayAA8,Array(Len(aCampos)))
        For nX := 1 to Len(aCampos)
            If aCampos[nX][3] != "V"
                If aCampos[nX][1] == "MARK"
                    aArrayAA8[Len(aArrayAA8)][nX] := oNo
                ElseIf aCampos[nX][1] != 'AA8_FILIAL'
                    aArrayAA8[Len(aArrayAA8)][nX] := ('AA8')->(FieldGet(FieldPos(aCampos[nX][1])))
                Endif
            EndIf 
        Next nX 
    ('AA8')->(dbSkip())
    EndDo          
		
    DEFINE MSDIALOG oDlg FROM aSizePed[1],aSizePed[2] TO aSizePed[3],aSizePed[4] TITLE OemToAnsi("Plano de Manutenção") Of oMainWnd PIXEL 

    oSize := FwDefSize():New(.T.,,,oDlg)
	oSize:AddObject( "CAB"		,  100,20, .T., .T. ) // Totalmente dimensionavel
	oSize:AddObject( "LISTBOX" 	,  100,80, .T., .T. ) // Totalmente dimensionavel

	oSize:lProp 	:= .T. // Proporcional
	oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3
	oSize:Process() 	   // Dispara os calculos

    oQual := TWBrowse():New(oSize:GetDimension("LISTBOX","LININI"),oSize:GetDimension("LISTBOX","COLINI"),;
						 	oSize:GetDimension("LISTBOX","XSIZE")-12,oSize:GetDimension("LISTBOX","YSIZE"),;
						 	,aCab,aTamCab,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oQual:SetArray(aArrayAA8)

	If (!Empty(aArrayAA8))
		oQual:bLDblClick := { || aArrayAA8[oQual:nAt,1] := iif(aArrayAA8[oQual:nAt,1] == oNo, oOk, oNo) }
	EndIf

	If !Empty(aArrayAA8)
		oQual:bLine := { || aArrayAA8[oQual:nAT] }
	Else
	    cLine := "{" +Replicate("'',",12) +"}"
	    bLine := &( "{ || " + cLine + " }" )
		oQual:bLine := bLine
	EndIf

	@ oSize:GetDimension("CAB","LININI")+2 ,oSize:GetDimension("CAB","COLINI")  SAY OemToAnsi("Selecione o Plano de Manutenção") Of oDlg PIXEL SIZE 120 ,9
    ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| nOpca:=1,oDlg:End()},{||oDlg:End()},,/*aButtons*/)
    

    For nX := 1 to Len(aArrayAA8)
        If aArrayAA8[nX][1] == oOk
            cFiltro += aArrayAA8[nX][2]+'|'
        EndIf
    Next nX
    If !Empty(cFiltro)
        cFilAA3 := "AA3_PLANO $ " + "'" + cFiltro + "'"
    EndIf
    RestArea(aAa8)

Return cFilAA3

//-------------------------------------------------------------------
/*/{Protheus.doc} NfDespesas.
    Função chamada no Menu da rotina de contas a pagar
    Apresenta base de conhecimento com as notas fiscais dos tecnicos
    que fizeram a inclusão de suas despesas na rotina de apontamento de OS
@author  Samuel Schneider
@since   30/05/19
@version 1.0
/*/
//-------------------------------------------------------------------

User Function NfDespesas()

    dbSelectArea('ABC')
    dbSetOrder(2)
    if dbSeek(xFilial('ABC')+SE2->E2_PREFIXO + SE2->E2_NUM + SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE + SE2->E2_LOJA)
            dbSelectArea('AB9')
            dbSetOrder(1)
            if dbSeek(xFilial('AB9')+ABC->ABC_NUMOS+ABC->ABC_CODTEC+ABC->ABC_SEQ)
                MsDocument('AB9',AB9->(RecNo()),2)
            else
                msgInfo('Documento anexo não encontrado','Atenção')  
            endIf 
    else
        msgInfo('Titulo não esta vinculado com despesas de OS','Atenção')
    endIf

Return Nil
