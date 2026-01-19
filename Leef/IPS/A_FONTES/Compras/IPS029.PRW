#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 20/03/00
#include "TbiConn.ch"
#include "TbiCode.ch"
#Define  CRLF Chr(13)+Chr(10)

USER function IPS029( nOpcao, oProcess )

    If ValType(nOpcao) = "A" 
      nOpcao := nOpcao[1]
    Endif  
                                 
	If nOpcao == NIL
		nOpcao := 0
	End

    ConOut("Opcao:")
    ConOut(nOpcao)
    
	If oProcess == NIL
		oProcess := TWFProcess():New( "000001", "Pedido de Compras" )
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
	//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
	//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
	//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	SetPrvt("CPAR,NBARRA,N_ITEM,C_MAT,C_DEST,CGRAP")
	SetPrvt("C_NUM,C_MOTIVO,N_TOTPC,CGRAPANT,N_TERMINA,N_DOHTML")
	SetPrvt("CRAIZ,NRET,NHLDHTM,NHLDSCP,CIND,C_PCANT")
	SetPrvt("N_QTDPC,N_FRTPC,A_ITENS,LCABEC,_AREGISTROS,NLIMITE")
	SetPrvt("CAB_NUM,CAB_EMIS,CAB_FORN,CAB_COND,CAB_NOME,_NI")
	SetPrvt("ARRAYCAB,ARRAYITENS,C_ITPED,NPRESUP,CAPROV,AINFO")
	SetPrvt("CMAILAP,CNOMEAP,CORIGEM,CABEC,NHDLVLR,NCOUNT")
	SetPrvt("NRESULT,CHTML,NHDLCONNECT")

	Do Case
		Case nOpcao == 0
			U_SPCIniciar( oProcess )
		Case nOpcao == 1
			U_SPCRetorno( oProcess )
		Case nOpcao == 2
			U_SPCTimeOut( oProcess )
	
	End

//OProcess:Free()	
RETURN		

/*Faz a Liberação Automática do Pedido*/
User Function SPCRetorno( oProcess )

  ConOut('Executando Retorno')      
  if oProcess:oHtml:RetByName('OPC') <> 'S' 
    ConOut('Pedido nao Aprovado')
    U_SPCNotificar(oProcess:oHtml:RetByName('OPC'),oProcess:oHtml:RetByName('C7_NUM'))
    DBSelectarea("SCR")                   // Posiciona a Liberacao
    DBSetorder(2)
    If DBSeek(xFilial("SCR")+"PC"+oProcess:oHtml:RetByName('C7_NUM'))    
      RecLock("SCR",.f.)
      SCR->CR_DataLib := dDataBase
      SCR->CR_Obs     := ""
      SCR->CR_STATUS  := "04"  //Bloqueado
      SCR->CR_OBS := oProcess:oHtml:RetByName('OBS')
      MsUnLock()
    endif  
    return .t.             
  endif  
  
  ConOut('Pedido No:'+oProcess:oHtml:RetByName('C7_NUM'))   
  //Acerto o pedido
  DBSelectar("SCR")                   // Posiciona a Liberacao
  DBSetorder(2)
  If DBSeek(xFilial("SCR")+"PC"+oProcess:oHtml:RetByName('C7_NUM'))    
    RecLock("SCR",.f.)
    SCR->CR_DataLib := dDataBase
    SCR->CR_Obs     := ""
    SCR->CR_STATUS  := "03"
    MsUnLock()
  endif  
  dbselectarea("SC7")
  DBSETORDER(1)
  DBSeek(xFilial("SC7")+oProcess:oHtml:RetByName('C7_NUM'))      // Posiciona o Pedido
  while !EOF() .and. SC7->C7_Num == oProcess:oHtml:RetByName('C7_NUM')
     RecLock("SC7",.f.)
     SC7->C7_ConaPro := "L"
     MsUnLock()
     DBSkip()
  enddo
  ConOut("Aprovando o Pedido") 

  U_SPCNotificar(oProcess:oHtml:RetByName('OPC'),oProcess:oHtml:RetByName('C7_NUM'))  
	
Return              

User Function SPCIniciar( oProcess )
Local aCond:={},nTotal := 0,cMailID,cSubject
Local nFrete  := 0
Local cCampoDesc := "" 
Local nImp    := 0
       
    //Abre o HTML criado. Repare que o mesmo se encontra abaixo do RootPath
//	oProcess:NewTask( "Aprovação", "\WORKFLOW\HTM\cotacao.HTM" ) 
    oProcess:NewTask( "Aprovação", "\WORKFLOW\HTM\WFW120P1.HTM" )
	oProcess:cSubject := "Aprovacao de Pedido de Compra"  //"Aprovacao de Cotação de Compra"
	//oProcess:bReturn := "U_WFW120P( 1 )"
	//oProcess:bTimeOut := {{"U_WFW120P(2)",30, 0, 5 }}
	oHTML := oProcess:oHTML
	                                        
	//cSubject := "APROVACAO DO PEDIDO No " + SC7->C7_NUM

	oHtml:ValByName( "C7_NUM", SC7->C7_NUM )
		
	/*** Preenche os dados do cabecalho ***/
	oHtml:ValByName( "C7_EMISSAO", DToC(SC7->C7_EMISSAO) )
   
	dbSelectArea('SA2')
	dbSetOrder(1)
	dbSeek(xFilial('SA2')+SC7->C7_FORNECE)
	oHtml:ValByName( "FORNECEDOR", SC7->C7_FORNECE +" / "+SA2->A2_NOME) 

    //Pego as condicoes de Pagamento
    dbSelectArea('SE4')
    DBSETORDER(1)
    dbSeek(xFilial('SE4'))
	oHtml:ValByName( "E4_DESCRI", SC7->C7_COND +" / "+SE4->E4_DESCRI)

	dbSelectArea('SC7')
    cNum := SC7->C7_NUM
	oProcess:fDesc := "Pedido de Compras No "+ cNum
    dbSetOrder(1)
    dbSeek(xFilial('SC7')+cNum)
    While !Eof() .and. C7_NUM = cNum
       nTotal  := nTotal + C7_TOTAL
       nFrete  := nFrete + C7_FRETE
       nImp    := nFrete +  (C7_VALIPI + C7_VALICM)
       AAdd( (oHtml:ValByName( "t1.1" )),C7_ITEM )		
       AAdd( (oHtml:ValByName( "t1.2" )),C7_PRODUTO )		       
       dbSelectArea('SB1')
       dbSetOrder(1)
       dbSeek(xFilial('SB1')+SC7->C7_PRODUTO)
       dbSelectArea('SB5')
       dbSetOrder(1)
       dbSeek(xFilial('SB5')+SC7->C7_PRODUTO)
       cCampoDesc:=alltrim(SB1->B1_DESC)
       if len(alltrim(SB5->B5_DESCTEC))>0 
          cCampoDesc+='<BR>Desc. Tecnica:<BR> '+alltrim(SB5->B5_DESCTEC)
       endif
       dbSelectArea('SC7')
       
       AAdd( (oHtml:ValByName( "t1.3" )),cCampoDesc)		              
       AAdd( (oHtml:ValByName( "t1.4" )),SB1->B1_UM)		              
       AAdd( (oHtml:ValByName( "t1.5" )),TRANSFORM( C7_QUANT,'@E 99,999.99' ) )		              
       AAdd( (oHtml:ValByName( "t1.6" )),TRANSFORM( C7_PRECO,'@E 99,999.99' ) )		                     
       AAdd( (oHtml:ValByName( "t1.8" )),TRANSFORM( C7_TOTAL,'@E 99,999.99' ) )		                     
       AAdd( (oHtml:ValByName( "t1.9" )),DTOC(SC7->C7_DATPRF) )

       WFSalvaID('SC7','C7_WFID',oProcess:fProcessID)
       dbSkip()
    Enddo

	AAdd( (oHtml:ValByName("t2.1" )),TRANSFORM( nTotal,'@E 99,999.99' ))
	AAdd( (oHtml:ValByName("t2.2" )),TRANSFORM( nFrete,'@E 99,999.99' ))		              	    
	AAdd( (oHtml:ValByName("t2.3" )),TRANSFORM( nImp,'@E 99,999.99' ))	              	    

	AAdd( (oHtml:ValByName("t3.1")) ,SC7->C7_OBS)
     
	oProcess:ClientName( Subs(cUsuario,7,15))
	oProcess:cTo := "rp.bit@hotmail.com"//"gerente@local.com"  //Coloque aqui o destinatario do Email.
	oProcess:Start("Aprovacao de Pedido de Compra" )            
	oProcess:oHtml:RetByName()
	oProcess:Finish()
	//ConOut("Rastreando:"+oProcess:fProcCode)
    //wfSendMail()
    
Return 

User Function SPCTimeOut( oProcess )
  ConOut("Funcao de TIMEOUT executada")
  oProcess:Finish()  //Finalizo o Processo
Return 

User Function SPCNotificar(cResultado, cNumPed)
Local aCond:={},nTotal := 0,cMailID,cSubject
Local nFrete  := 0 
Local nImp    := 0

	DbSelectArea("SC7")
	DbSetOrder(1)
	DbSeek(xFilial("SC7")+cNumPed)
    //Abre o HTML criado. Repare que o mesmo se encontra abaixo do RootPath
	oProcess := TWFProcess():New( "000002", "Notificacao do Pedido de Compras" )
	oProcess:NewTask( "Aprovação", "\WORKFLOW\HTM\WFW120P2.HTM" )
	oProcess:cSubject := "Aprovacao de Pedido de Compra"
	oHTML := oProcess:oHTML
 		                                        
	cSubject := "RESULTADO DE PROCESSO DE APROVACAO DO PEDIDO No " + SC7->C7_NUM
    
	If cResultado = 'S'
		oHtml:ValByName( "RESULTADO", "A P R O V A D O" )	
	Else
		oHtml:ValByName( "RESULTADO", "R E P R O V A D O" )		
	EndIf
	
	oHtml:ValByName( "C7_NUM", SC7->C7_NUM )
		
	/*** Preenche os dados do cabecalho ***/
	oHtml:ValByName( "C7_EMISSAO", DToC(SC7->C7_EMISSAO) )
   
	dbSelectArea('SA2')
	dbSetOrder(1)
	dbSeek(xFilial('SA2')+SC7->C7_FORNECE)
	oHtml:ValByName( "FORNECEDOR", SC7->C7_FORNECE +" / "+SA2->A2_NOME) 

    //Pego as condicoes de Pagamento
    dbSelectArea('SE4')
    DBSETORDER(1)
    dbSeek(xFilial('SE4'))
	oHtml:ValByName( "E4_DESCRI", SC7->C7_COND +" / "+SE4->E4_DESCRI)

	dbSelectArea('SC7')
	dbSetOrder(1)
	dbSeek(xFilial('SC7')+cNumPed)
    While !Eof() .and. C7_NUM = cNumPed
       nTotal  := nTotal + C7_TOTAL
       nFrete  := nFrete + C7_FRETE
       nImp    := nFrete +  (C7_VALIPI + C7_VALICM)
       AAdd( (oHtml:ValByName( "t1.1" )),C7_ITEM )		
       AAdd( (oHtml:ValByName( "t1.2" )),C7_PRODUTO )		       
       dbSelectArea('SB5')
       dbSetOrder(1)
       dbSeek(xFilial('SB5')+SC7->C7_PRODUTO)
       dbSelectArea('SB1')
       dbSetOrder(1)
       dbSeek(xFilial('SB1')+SC7->C7_PRODUTO)
       dbSelectArea('SC7')
       AAdd( (oHtml:ValByName( "t1.3" )),alltrim(SB1->B1_DESC) + iif(Len(alltrim(SB5->B5_DESCTEC))>0 , CRTLF + alltrim(SB5->B5_DESCTEC),'') )		              
       AAdd( (oHtml:ValByName( "t1.4" )),SB1->B1_UM )		              
       AAdd( (oHtml:ValByName( "t1.5" )),TRANSFORM( C7_QUANT,'@E 99,999.99' ) )		              
       AAdd( (oHtml:ValByName( "t1.6" )),TRANSFORM( C7_PRECO,'@E 99,999.99' ) )		                     
       AAdd( (oHtml:ValByName( "t1.8" )),TRANSFORM( C7_TOTAL,'@E 99,999.99' ) )		                     
       AAdd( (oHtml:ValByName( "t1.9" )),DTOC(SC7->C7_DATPRF) )
       dbSkip()
    Enddo

	AAdd( (oHtml:ValByName("t2.1" )),TRANSFORM( nTotal,'@E 99,999.99' ))
	AAdd( (oHtml:ValByName("t2.2" )),TRANSFORM( nFrete,'@E 99,999.99' ))		              	    
	AAdd( (oHtml:ValByName("t2.3" )),TRANSFORM( nImp,'@E 99,999.99' ))	              	    

	AAdd( (oHtml:ValByName("t3.1")) ,SC7->C7_OBS)
     
	oProcess:ClientName( Subs(cUsuario,7,15))
	oProcess:cTo := "rp.bit@hotmail.com" //"compras@ips.ind.com.br"//"administrador@local.com"  //Coloque aqui o destinatario do Email.
	oProcess:Start()            
Return 
