#include "rwmake.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"
#Define  CRLF Chr(13)+Chr(10)

/*-----------------------------------------------------------------------------+
* Programa  * IPS018   º  Business Inteligence         * Data ³  29/06/2007 *
*-----------------------------------------------------------------------------*
* Objetivo  * Programa que envia e-mail da cotacao de precos de Compra        *
*                                                                             *
*-----------------------------------------------------------------------------*
* Uso       * WorkFlow/AP8 - IPS                                              *
*-----------------------------------------------------------------------------+
| Starting  |                                                                 |
+-----------------------------------------------------------------------------*/

User Function IPS018(oProcess)

Local aCond:={}, aFrete:= {}, aSubst:={}, nTotal := 0
Local _cC8_NUM, _cC8_FORNECE, _cC8_LOJA

dbSelectArea("SC8")
_cC8_NUM     := SC8->C8_NUM
_cC8_FORNECE := SC8->C8_FORNECE
_cC8_LOJA    := SC8->C8_LOJA

dbSelectArea('SA2')  // Tabela de Fornecedores
dbSetOrder(1)
dbSeek( xFilial('SA2') + _cC8_FORNECE + _cC8_LOJA )

oProcess := TWFProcess():New( "000002", "Cotação de Preços" )
oProcess :NewTask( "Fluxo de Compras", "\WORKFLOW\Email_Cotacao.htm" )
oHtml    := oProcess:oHTML

/*** Preenche os dados do cabecalho ***/
oHtml:ValByName( "c8_num"    , _cC8_NUM     )
oHtml:ValByName( "c8_valida" , DToC(SC8->C8_VALIDA)  )
oHtml:ValByName( "A2_FORNECEDOR", SC8->C8_FORNECE )                   
oHtml:ValByName( "M0_CNPJ", transform(SM0->M0_CGC, '@R 99.999.999/9999-99')   )
oHtml:ValByName( "M0_INSCR",Transform(SM0->M0_INSC,"@R 999/9999999"       )   )	


dbSelectArea('SA2')  // Tabela de Fornecedores
dbSetOrder(1)
dbSeek( xFilial('SA2') + _cC8_FORNECE + _cC8_LOJA )
_cEmlFor:=Alltrim(Sa2->a2_email)

oHtml:ValByName( "C7_EMISSAO" , DToC(SC8->C8_EMISSAO)   )
oHtml:ValByName( "A2_NOME"   , SA2->A2_NOME   ) //
oHtml:ValByName( "A2_END"    , SA2->A2_END    ) //
oHtml:ValByName( "A2_CEP"    , SA2->A2_CEP    ) //
oHtml:ValByName( "A2_MUN"    , SA2->A2_MUN    ) //
oHtml:ValByName( "A2_EST"    , SA2->A2_EST    ) //
oHtml:ValByName( "A2_CNPJ"   , SA2->A2_CGC    ) //
oHtml:ValByName( "A2_INSCR"  , SA2->A2_INSCR  ) //
oHtml:ValByName( "A2_BAIRRO" , SA2->A2_BAIRRO ) //
oHtml:ValByName( "A2_TEL"    , SA2->A2_DDD + "-" + SA2->A2_TEL  ) 
oHtml:ValByName( "A2_FAX"    , SA2->A2_DDD + "-" + SA2->A2_FAX  ) 
oHtml:ValByName( "C7_CONTATO"    , SC8->C8_CONTATO    ) //
oHtml:ValByName( "C7_EMAIL"   , SA2->A2_EMAIL  )//       //incluido dia 07/11 ulisses

dbSelectArea("SE4")
dbSetOrder(1)
if dbSeek(xFilial("SE4") + SA2->A2_COND )
	aAdd( aCond, SE4->E4_Codigo + " - " + SE4->E4_Descri )
endif
dbGoTop()
while !eof() .and. SE4->E4_Filial == xFilial("SE4")
  	aAdd( aCond, SE4->E4_Codigo + " - " + SE4->E4_Descri )
	dbSkip()
enddo
                          
dbSelectArea("SC8")  // Cotacoes
dbSetOrder(1)
dbSeek( xFilial("SC8") + _cC8_NUM + _cC8_FORNECE + _cC8_LOJA)

while !eof() .and. SC8->C8_FILIAL = xFilial("SC8") ;
			.and. SC8->C8_NUM     = _cC8_NUM ;
			.and. SC8->C8_FORNECE = _cC8_FORNECE ;
			.and. SC8->C8_LOJA    = _cC8_LOJA  
				
	aAdd((oHtml:ValByName( "it.item" )) , SC8->C8_ITEM    )
	aAdd((oHtml:ValByName( "it.produto")) , SC8->C8_PRODUTO )
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1") + SC8->C8_PRODUTO )
    dbSelectArea("SB5")
	dbSetOrder(1)
	dbSeek(xFilial("SB5") + SC8->C8_PRODUTO)
	
	//aAdd((oHtml:ValByName( "it.descri" )) , SC8->C8_DESCIPS )      //SC8->C8_DESCRI  )  //alterado dia 07/11 ulisses
    VITDESCRI:=POSICIONE("SC1",1,XFILIAL("SC1")+SC8->C8_NUMSC+SC8->C8_ITEMSC,"C1_DESCRI")   // MACHADO 06/12/19
    //  Incluso por Assis em 10/01/2020 (45583) 
    if len(alltrim(SB5->B5_DESCTEC))>0 
       VITDESCRI+='<BR>Desc. Tecnica:<BR> '+alltrim(SB5->B5_DESCTEC)
    endif
    // Ate aki ()45583)
	aAdd((oHtml:ValByName( "it.descri" )) , VITDESCRI )      //SC8->C8_DESCRI  )  //alterado dia 07/11 ulisses	
        
    If !Empty(SC8->C8_QTSEGUM)
   	   nsegum:= SC8->C8_QTSEGUM
  	Else
   	   nsegum:= sc8->c8_quant
   	   
   	Endif
   
	If !Empty(SB1->B1_SEGUM)
   	   cunid:= SB1->B1_SEGUM
   	Else
   	   cunid:= sb1->B1_UM
   	   
   	Endif                
	   	
	aAdd((oHtml:ValByName( "it.quant"))   , Transform(nSegum,'@E 99,999.99')  )
	aAdd((oHtml:ValByName( "it.um"   ))   , cunid )   //SC8->C8_UM      )
	aAdd((oHtml:ValByName( "it.preco"))   , Transform(0,'@E 99,999.99999')  )
	aAdd((oHtml:ValByName( "it.valor"))   , Transform(0,'@E 99,999.99') )
	aAdd((oHtml:ValByName( "it.ipi"  ))   , Transform(0,'@E 99,999.99') ) 
	aAdd((oHtml:ValByName( "it.prazo"  )) , DToC(SC8->C8_DATPRF) )
	
	dbSelectArea("SC8")
	RecLock('SC8')
	C8_WFID := oProcess:fProcessID
	MsUnlock()
	
	dbSkip()
	
enddo                                       

oHtml:ValByName( "Cond"    , aCond )//
oHtml:ValByName( "vldesc"  , TRANSFORM( 0 ,'@E 999,999.99' ) ) //
oHtml:ValByName( "Frete"   , TRANSFORM( 0 ,'@E 999,999.99' ) ) //
oHtml:ValByName( "ICMS"    , TRANSFORM( 0 ,'@E 999,999.99' ) ) //
oHtml:ValByName( "totped"  , TRANSFORM( 0 ,'@E 999,999.99' ) )
oHtml:ValByName( "valid"   , "" ) //
oHtml:ValByName( "subtot"  , TRANSFORM( 0 ,'@E 999,999.99' ) )
oHtml:ValByName( "obs"     , SC8->C8_OBS ) //

oProcess:cSubject := "Processo de geração de Cotação de Preços IPS " + _cC8_NUM
oProcess:cTo      := _cEmlFor 
oProcess:cBCC     := "compras@ips.ind.br"

oProcess:Start()                 

//WFSendMail()

Return
