#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'rwmake.CH'

/*                
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIntegExc  บAutor  ณ Cecilia            บ Data ณ  02/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta Arquivo atraves do SA1                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User function IntegExc()

Local lRet	   := .T.	
Local cDesc1   := "Esta rotina gera um arquivo em excel contendo" 
Local cDesc2   := " Ranking de Clientes: c๓digo,"
Local cDesc3   := " Cliente(Razao Social/Cod.Reduzido),"  
Local cDesc3   := " Estado,Regiao,Pais,Valor "  
Local aSay     := {}
Local aButton  := {}
Local nOpc     := 0  
Local _cRegiao := "  "
Local cTitulo := "Gera็ใo de Arquivo"
Private cPerg    := "EXCEL1" 
Private cPathLoc := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  
// *** Chamada de funcao para criacao de perguntas no SX1 ***
_FcriaSX1()  
Pergunte(cPerg,.F.) 


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ   * * * * * * * * * *  MONTAGEM DA TELA  * * * * * * * * * * * *    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

@ 200,1 TO 380,380 DIALOG oDlg TITLE OemToAnsi("Gerao de Arquivo Excel")
@ 02,10 TO 080,190
@ 10,018 Say " Este programa ir  gerar um arquivo excel 
@ 20,018 Say " no diretorio C:\relato_microsiga\, conforme os"
@ 30,018 Say " parametros definidos pelo usuario, no formato xls. "

@ 70,90 BMPBUTTON TYPE 1 ACTION SelReg()
@ 70,150 BMPBUTTON TYPE 5 ACTION Pergunte(cPerg,.T.)

Activate Dialog oDlg Centered

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSelReg    บAutor  ณCecilia             บ Data ณ  02/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Seleciona Registros                                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SelReg() 

Local lRet	  := .T.	
Local cDesc1  := "Esta rotina gera um arquivo em excel contendo as informa็๕es:c๓digo,"
Local cDesc2  := "     Razao Social, Nome Reduzido,Estado, Regiao, Pais, Valor."
Local cDesc3  := ""  
Local aSay    := {}
Local aButton := {}
Local nOpc    := 0  
Local nCont   := 0
Local cTitulo := "Gera็ใo de Arquivo"
     

aStru := {}
Aadd(aStru, { "TRB_COD"        ,"C",07,0})
Aadd(aStru, { "TRB_CLIDES"     ,"C",45,0}) 
Aadd(aStru, { "TRB_CLIRED"     ,"C",20,0}) 
Aadd(aStru, { "TRB_CGC"        ,"C",14,0})
Aadd(aStru, { "TRB_EST"        ,"C",02,0})
Aadd(aStru, { "TRB_REGIAO"     ,"C",12,0})
Aadd(aStru, { "TRB_PAIS"       ,"C",25,0})
Aadd(aStru, { "TRB_VALOR"      ,"N",18,2}) 
Aadd(aStru, { "TRB_SALDO"      ,"N",18,2})

_cArqTmp := CriaTrab(aStru,.T.)
DbUseArea(.T.,__LocalDriver,_cArqTmp,"TRB",.T.)
_cArqInd := CriaTrab(Nil,.F.)  
_cChave  := "TRB_COD"
//_cChave  := "DESCEND(STR(TRB_VALOR,18,2))+ TRB_COD" 
IndRegua("TRB",_cArqInd,_cChave,,,"Criando Indice ...    ")

se1->(ORDSETFOCUS(2))
SYA->(ORDSETFOCUS(1)) 

dbSelectArea("SA1") 
DBGOTOP() 

dbSetOrder(1)

While !sa1->(Eof())
   
//  DbSelectArea("SE1")   
//  Set Order TO 2

   IF !trb->(DBSEEK("_"+SA1->A1_COD))
      RecLock("TRB",.T.)
      TRB->TRB_COD    := "_"+SA1->A1_COD                      
      TRB->TRB_CLIDES := SA1->A1_NOME
      TRB->TRB_CLIRED := SA1->A1_NREDUZ
      TRB->TRB_EST    := SA1->A1_EST      
      TRB->TRB_CGC    := SA1->A1_CGC
      RegBr(SA1->A1_EST) 
      SYA->(dbSeek(xFilial("SYA")+SA1->A1_PAIS))
      TRB->TRB_PAIS   := SYA->YA_DESCR
      trb->(MsUnLock())
   ENDIF   
  
  IF se1->(dbSeek(xFilial("SE1")+SA1->A1_COD+SA1->A1_LOJA,.t.))

     While !se1->(Eof()) .And. SA1->A1_COD+SA1->A1_LOJA  == SE1->E1_CLIENTE+SE1->E1_LOJA

      If Dtos(SE1->E1_EMISSAO) >= Dtos(mv_par01) .AND. Dtos(SE1->E1_EMISSAO) <= Dtos(mv_par02)
         IF RecLock("TRB",.F.)
            TRB->TRB_VALOR  += SE1->E1_VALOR
            TRB->TRB_SALDO  += SE1->E1_SALDO
         ENDIF   
         trb->(MsUnLock())
      Endif

      se1->(dbSkip())

    Enddo  

  ENDIF  

 sa1->(dbSkip())

EndDo

aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )

aAdd( aButton, { 5, .T., { || cPathLoc := SelArq()   } } )
aAdd( aButton, { 1, .T., { || nOpc := 1, FechaBatch() } } )
aAdd( aButton, { 2, .T., { || FechaBatch()            } } )

FormBatch( cTitulo, aSay, aButton )
	
If nOpc <> 1
	lRet := .F.
Else
    if Empty(cPathLoc)
    	cPathLoc := "C:\relato_microsiga\"
    Endif
	Processa({|| ProcInt()}, "Gerando integracao...")	
EndIf

Return lRet		
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcInt   บAutor  ณCecilia             บ Data ณ  02/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para gerar um arquivo com extensใo .xls com os      บฑฑ
ฑฑบ          ณ dados filtrados.                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcInt()

Local _aArea    := GetArea() 
Local cPath     := cPathLoc  
Local nHandle   := 0
Local cArqPesq 	:= cPath + "Ranking.xls"
Local cCabHtml  := ""
Local cLinFile  := "" 
Local cFileCont := ""
Local nPedTotal
Local nQTDETot
Local nQTDSTot
Local nSaldTot   
Private nCt      := 0 
//Private cPathLoc := ""                          
 
ProcRegua( nCt ) 

		    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCria um arquivo do tipo *.xls	                                                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nHandle := FCREATE(cArqPesq, 0)

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se o arquivo pode ser criado, caso contrario um alerta sera exibido      ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If FERROR() != 0
				Alert("Nใo foi possํvel abrir ou criar o arquivo: " + cArqPesq )
            EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤิ
		//ณmonta cabe็alho de pagina HTML para posterior utiliza็ใoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤิ
		cCabHtml := "<!-- Created with AEdiX by Kirys Tech 2000,http://www.kt2k.com --> " + CRLF
		cCabHtml += "<!DOCTYPE html PUBLIC '-//W3C//DTD HTML 4.01 Transitional//EN'>" + CRLF
		cCabHtml += "<html>" + CRLF
		cCabHtml += "<head>" + CRLF
		cCabHtml += "  <title>KARDEX III</title>" + CRLF
		cCabHtml += "  <meta name='GENERATOR' content='AEdiX by Kirys Tech 2000,http://www.kt2k.com'>" + CRLF
		cCabHtml += "</head>" + CRLF
		cCabHtml += "<body bgcolor='#FFFFFF'>" + CRLF
		cCabHtml += "" + CRLF
		
 		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHง
		//ณMonta Rodape Html para posterior utiliza็aoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHง
		
		cRodHtml := "</body>" + CRLF
		cRodHtml += "</html>" + CRLF	
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAqui come็a a montagem da pagina html propriamente ditaณ
		//ณ	 acrescenta o cabe็alho                               ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		cFileCont := cCabHtml    
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ//Aqui come็a o corpo da pagina mesmo                                                                                         ณ
		//ณ// Inicia uma tabela html e alimenta a variavel do relatorio ja que o relatorio inteiro estara contido em apenas uma variavelณ
		//ณ	// estrutura basica de tabela em html                                                                                        ณ
		//ณ	// <table> inicia uma tabela                                                                                                 ณ
		//ณ	// <TR> inicio de linha                                                                                                      ณ
		//ณ	// <TD> </TD> Coluna de uma tabela repetir tantas vezes quantas colunas existirem                                            ณ
		//ณ	// importante!!!! o numero de colunas nao podera ser alterado dentro da table ou seja todas as linhas tem que ter o mesmo    ณ
		//ณ	// numero de colunas (para aglutinar colunas ้ necessแrio utilizar um comando especifico do html, que nใo sera exemplificado ณ
		//ณ	// aqui                                                                                                                      ณ
		//ณ	// </TR> finaliza uma linha da tabela                                                                                        ณ
		//ณ	// </Table> finaliza a tabela                                                                                                ณ
		//ณ	// Utilizado o parametro Style das colunas para formatar cor da celula e tipo da fonte                                       ณ
		//ณ	                                                                                                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		
		cLinFile := "<Table style='background: #FFFFFF; width: 100%;' border='1' cellpadding='2' cellspacing='2'>"+ CRLF

		//Primeira linha da tabela 	  
		cLinFile += "<TR>"
		cLinFile += "<TD style='Background: #FFFFC0; font-style: Bold;'><b>CODIGO </b></TD>"+ CRLF
		cLinFile += "<TD style='Background: #FFFFC0; font-style: Bold;'><b>RAZAO SOCIAL</b></TD>"+ CRLF
		cLinFile += "<TD style='Background: #FFFFC0; font-style: Bold;'><b>NOME REDUZIDO</b></TD>"+ CRLF 
		cLinFile += "<TD style='Background: #FFFFC0; font-style: Bold;'><b>CGC</b></TD>"+ CRLF
		cLinFile += "<TD style='Background: #FFFFC0; font-style: Bold;'><b>ESTADO</b></TD>"+ CRLF
		cLinFile += "<TD style='Background: #FFFFC0; font-style: Bold;'><b>REGIAO</b></TD>"+ CRLF
		cLinFile += "<TD style='Background: #FFFFC0; font-style: Bold;'><b>PAIS</b></TD>"+ CRLF
		cLinFile += "<TD style='Background: #FFFFC0; font-style: Bold;'><b>VALOR</b></TD>"+ CRLF    
		cLinFile += "<TD style='Background: #FFFFC0; font-style: Bold;'><b>SALDO</b></TD></TR>"+ CRLF  
	  	cLinFile += "</TR>"+ CRLF 
		  			
		// anexa a linha montada ao corpo da tabela
		cFileCont += cLinFile
		cLinFile := ""
		(FWRITE(nHandle, cFileCont) )
     	cLinFile := ""		                           
			
		//La็o de processamento principal, aqui ้ onde devera ser feito o la็o de processo do programa 
		//gerando as linhas e anexando-as ao corpo da planilha 
		
DbSelectArea("TRB")
Index on STR(TRB_VALOR,18,2) TO _cArqTmp DESCEND
dbGoTop()		
While !Eof()
	IncProc()
	  
   	  cLinFile := "<TR><TD>"+TRB->TRB_COD+"</TD>"+ CRLF
	  cLinFile += "<TD> "+TRB->TRB_CLIDES+"</TD>"+ CRLF
	  cLinFile += "<TD> "+TRB->TRB_CLIRED+"</TD>"+ CRLF  
	  cLinFile += "<TD> "+TRansform(TRB->TRB_CGC,"@R 99.999.999/9999-99")+"</TD>"+ CRLF
      cLinFile += "<TD> "+TRB->TRB_EST+"</TD>"+ CRLF
	  cLinFile += "<TD> "+TRB->TRB_REGIAO+"</TD>"+ CRLF
	  cLinFile += "<TD> "+TRB->TRB_PAIS+"</TD>"+ CRLF
      cLinFile += "<TD> "+TRansform(TRB->TRB_VALOR,"@E 999,999,999.99")+"</TD>"+ CRLF 
      cLinFile += "<TD> "+TRansform(TRB->TRB_SALDO,"@E 999,999,999.99")+"</TD>"+ CRLF                                                              
      cLinFile += "</TR>" + CRLF
      	
      (FWRITE(nHandle, cLinFile))
	  CLinFile := "" 
			
   // dbSelectArea("TRB")     
   dbSkip()    
EndDo             

cLinFile := "</Table>"

//Acrescenta o rodap้ html
(FWRITE(nHandle, cRodHtml))
	
// fecha a tabela aberta no inicio do arquivo

TRB->( dbCloseArea() )

fCLose(nHandle)
ApmsgAlert("Abra o arquivo " + cArqPesq + " atrav้s do Excel para ver o resultado!")

RestArea( _aArea )

Return Nil  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ RegBr    ณ Autor ณ Cecilia                 ณ Data ณ 02/07/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Traz a Regiao atraves do EStado                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   

Static Function RegBr(_cUF)

Local _cRegiao := "  "
	
  DO CASE
        
		CASE _cUF $ "MT-MS-MG-GO-DF"
	   		_cRegiao := "CENTRO-OESTE"
	   		
		CASE _cUF $ "AC-AP-AM-PA-RO-RR-TO"
	   		_cRegiao := "NORTE"
	   		
		CASE _cUF $ "AL-BA-CE-MA-PB-PE-PI-RN-SE"
	   		_cRegiao := "NORDESTE"
	   		
		CASE _cUF $ "ES-RJ-MG-SP"
	   		_cRegiao := "SUDESTE"
	   		
		CASE _cUF $ "PR-SC-RS"
	   		_cRegiao := "SUL"
	   		
		OTHERWISE
			_cRegiao := _cUF
	ENDCASE 
	
	TRB->TRB_REGIAO := _cRegiao 
Return
           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSelArq    บAutor  ณ Ernani Forastieri  บ Data ณ  20/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina auxiliar de Selecao do arquivo texto a ser importadoบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SelArq()
Private _cExtens   := "Arquivo Texto ( *.TXT ) |*.TXT|"
_cRet := cGetFile( _cExtens, "Selecione o Arquivo",,, .F., GETF_NETWORKDRIVE + GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_RETDIRECTORY )
_cRet := ALLTRIM( _cRet )
Return( _cRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ_FcriaSX1 บAutor  ณCecilia             บ Data ณ17/06/08     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCriacao de perguntas no SX1                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _FcriaSX1()

DbSelectArea("SX1")
DbSetOrder(1)

If ! DbSeek(cPerg+"01",.T.)
   Reclock("SX1",.t.)
   SX1->X1_GRUPO   := cPerg 
   SX1->X1_ORDEM   := "01"
   SX1->X1_PERGUNT := "Data De: "
   SX1->X1_VARIAVL := "mv_ch01"
   SX1->X1_TIPO    := "D"
   SX1->X1_TAMANHO := 8
   SX1->X1_DECIMAL := 0
   SX1->X1_PRESEL  := 0
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := ""
   SX1->X1_VAR01   := "mv_par01"
   SX1->X1_DEF01   := ""
   MsUnLock() 
Endif                      
  
If ! DbSeek(cPerg+"02",.T.)
   Reclock("SX1",.t.)
   SX1->X1_GRUPO   := cPerg 
   SX1->X1_ORDEM   := "02"
   SX1->X1_PERGUNT := "Data Ate: "
   SX1->X1_VARIAVL := "mv_ch02"
   SX1->X1_TIPO    := "D"
   SX1->X1_TAMANHO := 8
   SX1->X1_DECIMAL := 0
   SX1->X1_PRESEL  := 0
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := ""
   SX1->X1_VAR01   := "mv_par02"
   SX1->X1_DEF01   := ""
   MsUnLock()
EndIf
     
RETURN NIL
