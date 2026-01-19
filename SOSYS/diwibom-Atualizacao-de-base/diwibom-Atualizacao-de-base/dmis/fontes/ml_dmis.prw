#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ML_DMIS  ³ Autor ³ Remy Ceconi / Evandro ³ Data ³ 08/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Geracao de dados em formato TEXTO ref. informacoes do      ³±±
±±³          ³ projeto DMIS.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Divibom                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ML_DMIS()

If FwCodEmp() == "01"
	cPerg := Padr("MLDMIS",Len(SX1->X1_GRUPO))
	_ValidPerg()

	If Pergunte(cPerg,.T.)                // Se Confirmar Parametros

	// Montagem da tela de processamento
	@ 200,001 TO 380,430 DIALOG oDlg1 TITLE OemToAnsi("Exportacao de Dados p/ DMIS")
	@ 010,018 Say " Este programa tem como objetivo gerar um grupo de arquivos a serem " Size 175,008 COLOR CLR_BLACK PIXEL OF oDlg1
	@ 018,018 Say " enviados para a Kibon conforme layout do projeto DMIS sendo gerado " Size 175,008 COLOR CLR_BLACK PIXEL OF oDlg1
	@ 026,018 Say " as informações conforme parâmetros definidos pelo usuário." Size 175,008 COLOR CLR_BLACK PIXEL OF oDlg1
	@ 070,125 BMPBUTTON TYPE 01 ACTION Processa({||GeraDMIS()},"Selecionando Registros...")
	@ 070,158 BMPBUTTON TYPE 02 ACTION Close(oDlg1)
	Activate Dialog oDlg1 Centered
	
	Endif
else
	MsgAlert("Programa somente poderá ser executado para empresa DIWIBOM.", "Exclusivo Diwibom")
endIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ GERADMIS º Autor ³                    º Data ³  08/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao chamada pelo botao OK                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraDMIS()

//Processa Exportacao do Cadastro de Clientes
_cNomeArq := "brhv70p.1pop.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".ok"
cArq:="\DMIS\"+_cNomeArq
nHdl1 := fCreate(cArq)
If nHdl1 == -1
   MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
Endif
cLin := "brhv70p.1pop.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".zip"
If fWrite(nHdl1,cLin,Len(cLin)) != Len(cLin)
   If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
      Return
   Endif
Endif
fClose(nHdl1)

_cNomeArq := "brhv70p.1pop.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".rec"

Do While .T.
   cArq:="\DMIS\"+_cNomeArq
   If !File(cArq)
      Exit
   Endif
Enddo

nHdl1 := fCreate(cArq)
xFim  := CHR(13)+CHR(10) // Caracter(es) para final de linha
If nHdl1 == -1
   MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
   Return
Endif

DbSelectArea("SA1")
ProcRegua(LastRec())

_aAreaSA1 := GetArea()
DbSelectArea("SA1")
DbSetOrder(1)
DbGoTop()
Do While !Eof() .And. SA1->A1_FILIAL == xFilial("SA1")
   
   //FILTRA OS CLIENTES
   If (ALLTRIM(SA1->A1_COORDE) $ ("/102/101/"))
      DbSelectArea("SA1")
      DbSkip()
      Loop
   EndIf
   
   IncProc("Processando Cliente: "+SA1->A1_COD+" - "+SA1->A1_LOJA)
           
   _cTipoReg := "01"                                    //  S Tipo do Registro
   _cCodPais := "BR"+Space(13)                          //  S Código do país
   _cCompOpe := "ICBR"+Space(11)                        //  S Companhia operativa
   _cCodDist := "0010008550     "                       //  S Codigo do distribuidor
   _cLojDist := "000000000000000"                       //  N Loja do distribuidor
   _cCodClie := SA1->A1_COD+Space(09)                   //  S Codigo do cliente
   _cNomClie := Left(SA1->A1_NOME+Space(50),50)         //  S Nome do cliente
   
   _aAreaX5 := GetArea()
   DbSelectArea("SX5")
   DbSetOrder(1)
   If DbSeek(xFilial("SX5")+"Z5"+SA1->A1_WTIPNEG+Space(03))
      _cCodSegm := Left(Substr(SA1->A1_WTIPNEG,01,02)+Space(15),15)    //  S Código do Segmento
      _cDesSegm := Left(Substr(SX5->X5_DESCRI,01,50)+Space(50),50)   //  S Descricao do segmento

      //ajuste no codigo pois com o projeto DMS o codigo B3 passou a ser SB3
      If Alltrim(SA1->A1_WTIPNEG) == "SB3"
      	_cCodSegm := Left(Substr(SA1->A1_WTIPNEG,02,02)+Space(15),15)    //  S Código do Segmento
      EndIf
   Else
      _cCodSegm := Space(15)                                         //  S Código do Segmento
      _cDesSegm := Space(50)                                         //  S Descricao do segmento
   Endif
   RestArea(_aAreaX5)

   _cNumIden := Left(SA1->A1_CGC+Space(20),20)          //  S Numero de identificacao nacional
   _cEnderec := Left(trim(SA1->A1_END)+Space(50),50)    //  S Endereco do cliente
   _cBairro  := Left(SA1->A1_BAIRRO+Space(50),50)       //  S Bairro do cliente
   _cMunicip := Left(SA1->A1_MUN+Space(50),50)          //  S Nome municipio cfe tabela IBGE
   _cEstado  := Left(SA1->A1_EST+Space(50),50)          //  S UF do cliente
   _cNomPais := Left("BRASIL"+Space(50),50)             //  S Nome do país
   _cCodCep  := Left(SA1->A1_CEP+Space(10),10)          //  S CEP do cliente
   _cTelefon := Left(SA1->A1_TEL+Space(20),20)          //  S Telefone do cliente
   _cNomRepr := Left(SA1->A1_CONTATO+Space(30),30)      //  S Nome do representante
   _cCodZona := Left(SA1->A1_VEND+Space(15),15)         //  S Codigo da zona de venda
   _cStatus  := IIF(SA1->A1_POSFREG=="S","A","I")       //  S Status atual do cliente
   _cVend    := left(sa1->a1_vend,3)
      
   _cDataIni := DTOS(SA1->A1_DTCAD)                     //  S Data inicial das operacoes
   _cDataFin := IIf(empty(sa1->a1_dtcanc),"00000000",dtos(sa1->a1_dtcanc) )  //  S Data final das operacoes
   _cHieNum1 := Space(10)                               //  N Hierarchy Number 1
   _cHieNum2 := Space(10)                               //  N Hierarchy Number 2
   _cHieNum3 := Space(10)                               //  N Hierarchy Number 3
   _cHieNum4 := Space(10)                               //  N Hierarchy Number 4
   _cHieNum5 := Space(10)                               //  N Hierarchy Number 5
   _cHieTex1 := Space(30)                               //  N Hierarchy Text 1
   _cHieTex2 := Space(30)                               //  N Hierarchy Text 2
   _cHieTex3 := Space(30)                               //  N Hierarchy Text 3
   _cHieTex4 := Space(30)                               //  N Hierarchy Text 4
   _cHieTex5 := Space(30)                               //  N Hierarchy Text 5
   _nCodTpNeg:= PADL(Alltrim(SA1->A1_CANAL),20,"0")				  //  Alterado por Lucas Rodrigues - 10/08/11, motivo: Novo Layout, Codigo Tipo Negocio - Numérico - 20
	_nCodClVis:= PADL(Alltrim(SA1->A1_WCLASVI),20,"0")				  //  Alterado por Lucas Rodrigues - 10/08/11, motivo: Novo Layout, Codigo da Classe de Visibilidade - Numérico - 20 
	_cDescTpNg:= Left(fbuscacpo('SX5',1,xfilial('SX5')+'ZI'+SA1->A1_CANAL,'X5_DESCRI'),50) //  Alterado por Lucas Rodrigues - 10/08/11, motivo: Novo Layout, Descricao do Codigo Tipo Negocio - Caracter - 50
	_cDesClVis:= Left(fbuscacpo('SX5',1,xfilial('SX5')+'ZJ'+SA1->A1_WCLASVI,'X5_DESCRI'),50)//  Alterado por Lucas Rodrigues - 10/08/11, motivo: Novo Layout, Descricao do Codigo da Classe de Visibilidade - Caracter - 50
   //_cGenNum1 := Replicate("0",20)                       //  N Generic Number 1
   //_cGenNum2 := Replicate("0",20)                       //  N Generic Number 2
   //_cGenTex1 := Space(50)                               //  N Generic Text 1   
   //_cGenTex2 := Space(50)                               //  N Generic Text 2

   _aAreaSZL := GetArea()
   DbSelectArea("SZL")
   DbSetOrder(1)
   If DbSeek(xFilial("SZL")+SA1->A1_CGC) 
      _cCodBand := Left(SZL->ZL_CODBAND+Space(10),10)   //  S Código bandeira cliente
      _cCodHold := Left(SZL->ZL_CODHOLD+Space(10),10)   //  S Código holding bandeiras
      _cDesBand := Left(SZL->ZL_DESBAND+Space(50),50)   //  S Descrição bandeira cliente
      _cDesHold := Left(SZL->ZL_DESHOLD+Space(50),50)   //  S Descrição holding cliente
   Else
      _cCodBand := Left("8102"+Space(10),10)            //  S Código bandeira cliente
      _cCodHold := Left("8101"+Space(10),10)            //  S Código holding bandeiras
      _cDesBand := Left("OUTROS"+Space(50),50)          //  S Descrição bandeira cliente	
      _cDesHold := Left("OUTROS"+Space(50),50)          //  S Descrição holding cliente
   Endif
   RestArea(_aAreaSZL)

   If EMPTY(SA1->A1_CODECO)
      _cCodEcon := left("N/A"+Space(03),3)              //  N Código grupo econômico
      _cNomEcon := left(Space(30),30)                   //  N Nome grupo econômico 
   Else
      _cCodEcon := left(SA1->A1_CODECO+Space(03),3)     //  N Código grupo econômico
      _cNomEcon := left(SA1->A1_DESECO+Space(30),30)    //  N Nome grupo econômico 
   EndIf
   
   _cInscEst := SA1->A1_INSCR                           //  N Inscrição estadual (Space(18))
   _cCodEnce := left(SA1->A1_CODCANC,2)                 //  S Código encerramento
   _cDesEnce := Left(SA1->A1_MOTCANC+Space(30),30)      //  S Descrição encerramento
   
   
   If !Empty(SA1->A1_KPOTEN1)
	   
	   _cPotenci := SA1->A1_KPOTEN1
	   
	   Do Case
	      Case ALLTRIM(SA1->A1_KPOTEN1) == "A"
	         _cDescPot := "POT A - ATE 10.000 PONTOS/ANO "
	      Case ALLTRIM(SA1->A1_KPOTEN1) == "B"
	         _cDescPot := "POT B - ATE 3.000 PONTOS/ANO  "
	      Case ALLTRIM(SA1->A1_KPOTEN1) == "C"
	         _cDescPot := "POT C - ATE 1.500 PONTOS/ANO  "
	      Case ALLTRIM(SA1->A1_KPOTEN1) == "D"
	         _cDescPot := "POT D - ATE 500 PONTOS POR ANO"
	      Case ALLTRIM(SA1->A1_KPOTEN1) == "CN"
	         _cDescPot := "POT CN - CLIENTES NOVOS       "
	      Case ALLTRIM(SA1->A1_KPOTEN1) == "VIP"
	         _cDescPot := "POT VIP - ACIMA DE 10.000 PTOS"
	   Otherwise
	         _cDescPot := "                              "       
	   EndCase
	   
   ElseIf Empty(SA1->A1_KPOTEN1) .And. !Empty(SA1->A1_KPOTEN2)
      
      _cPotenci := SA1->A1_KPOTEN2
      
      Do Case
	      Case ALLTRIM(SA1->A1_KPOTEN2) == "A"
	         _cDescPot := "POT A - ATE 30.000 PONTOS/ANO "
	      Case ALLTRIM(SA1->A1_KPOTEN2) == "B"
	         _cDescPot := "POT B - ATE 10.000 PONTOS/ANO "
	      Case ALLTRIM(SA1->A1_KPOTEN2) == "C"
	         _cDescPot := "POT C - ATE 3.000 PONTOS/ANO  "
	      Case ALLTRIM(SA1->A1_KPOTEN2) == "D"
	         _cDescPot := "POT D - ATE 500 PONTOS POR ANO"
	      Case ALLTRIM(SA1->A1_KPOTEN2) == "CN"
	         _cDescPot := "POT CN - CLIENTES NOVOS       "
	      Case ALLTRIM(SA1->A1_KPOTEN2) == "VIP"
	         _cDescPot := "POT VIP - ACIMA DE 30.000 PTOS"
	   Otherwise
	         _cDescPot := "                              "       
	   EndCase
   
   EndIf
   
   _cCodVolu := _cPotenci                               //  S Código faixa do volume
   _cDesVolu := _cDescPot                               //  S Descrição faixa volume

   If SA1->A1_EXCLUSI = "K" 
      _cIndExcl := "Y"                                  //  S Indicador de exclusividade
   Else
      _cIndExcl := "N"                                  //  S Indicador de exclusividade
   Endif 
   _cCodInde := "02"                                           //  S Código tipo indenização
   _cDesInde := Left("ABATIMENTO EM NOTA FISCAL"+Space(30),30) //  S Descricao indenizacao
   _cEmail   := Space(50)                                      //  N E_mail do cliente
   
   _aAreaSZE := GetArea()
   DbSelectArea("SZE")
   DbSetOrder(1)
   If DbSeek(xFilial("SZE")+SA1->A1_MUN)
      _cIbgeMun := SZE->ZE_CODIBGE                      //  S Código Ibge município cliente      
   Else
      _cIbgeMun := Space(10)                            //  S Código Ibge município cliente
   Endif
   RestArea(_aAreaSZE)

   _cCodDivi := left(SA1->A1_CODCAN+space(02),2)        //  S Codigo do canal distribuicao
   DbSelectArea("SX5")									//  S Descricao do canal de distribuicao
   DbSetOrder(1)
   DbSeek(xFilial("SX5")+"ZE"+_cCodDivi)
   If Found()
      _cDesDivi:= Left(SX5->X5_DESCRI+Space(30),30)
   Else
      _cDesDivi:= Space(30)
   Endif
   //_cDesDivi := Left(SA1->A1_DESCDIV+Space(30),30)      //  S Descricao do canal distribuicao
   _cCodPaga := Space(02)                               //  N Código condição pagamento
   _cDesPaga := Space(30)                               //  N Descrição cond. pagamento
   
   _aAreaSE4 := GetArea()
   DbSelectArea("SE4")
   DbSetOrder(1)
   If DbSeek(xFilial("SE4")+SA1->A1_COND )
      _cCodPaga := Left(SE4->E4_CODKB+Space(02),02)
      _cDesPaga := Left(SE4->E4_DESKB+Space(30),30)
   Endif
   RestArea(_aAreaSE4)
   
   _cChkOuts := Space(03)                               //  N Qtde pontos de pagto no cliente

   DO CASE
      CASE Alltrim(SA1->A1_FREQUEN)=="1"
         _cCodVisi := "03"                               //  N Código frequência de visitas cli deve recebr
         _cDesVisi := Left("1 X SEMANA"+Space(30),30)    //  N Descrição freq. padrão visitas cli deve receber
      CASE Alltrim(SA1->A1_FREQUEN)=="2"
         _cCodVisi := "04"                               //  N Código frequência de visitas cli deve recebr
         _cDesVisi := Left("2 X SEMANA"+Space(30),30)    //  N Descrição freq. padrão visitas cli deve receber
      CASE Alltrim(SA1->A1_FREQUEN)=="3" .Or. Alltrim(SA1->A1_FREQUEN)=="4"
         _cCodVisi := "08"                               //  N Código frequência de visitas cli deve recebr
         _cDesVisi := Left("QUINZENAL 2/4"+Space(30),30) //  N Descrição freq. padrão visitas cli deve receber
      OTHERWISE
         _cCodVisi := Space(02)                          //  N Código frequência de visitas cli deve recebr
         _cDesVisi := Space(30)                          //  N Descrição freq. padrão visitas cli deve receber
   ENDCASE
   
   If _cVend $ "100/101/999"
      _cCodVisi := Space(02)                          //  N Código frequência de visitas cli deve recebr
      _cDesVisi := Space(30)                          //  N Descrição freq. padrão visitas cli deve receber
   EndIf
   
   _aAreaX5 := GetArea()
   DbSelectArea("SX5")
   DbSetOrder(1)
   If DbSeek(xFilial("SX5")+"ZE"+SA1->A1_CODCAN+Space(03))
      _cCodCana := Left(SA1->A1_CODCAN+Space(03),03)                  //  S Código do canal distribuicao
      _cDesCana := Left(SA1->A1_DESCAN+Space(50),50)                  //  S Descricao do canal distribuicao
   Else
      _cCodCana := Space(03)                                          //  S Código do canal distribuicao
      _cDesCana := Space(50)                                          //  S Descricao do canal disitribuicao
   Endif
   RestArea(_aAreaX5)
   
   _aAreaX5 := GetArea()
   DbSelectArea("SX5")
   DbSetOrder(1)
   If DbSeek(xFilial("SX5")+"Z9"+SA1->A1_PRAZO)
      _cCodVend := Left(SA1->A1_PRAZO+Space(05),05)        //  N Código tipo venda do cliente
      _cDesVend := Left(SX5->X5_DESCRI+Space(30),30)       //  N Descrição tipo venda cliente  
   Else
      _cCodVend := Space(05)                               //  N Código tipo venda do cliente
      _cDesVend := Space(30)                               //  N Descrição tipo venda cliente
   Endif
   RestArea(_aAreaX5)
   
   cLin := _cTipoReg + _cCodPais + _cCompOpe + _cCodDist + _cLojDist + _cCodClie
   cLin += _cNomClie + _cCodSegm + _cDesSegm + _cNumIden + _cEnderec + _cBairro 
   cLin += _cMunicip + _cEstado  + _cNomPais + _cCodCep  + _cTelefon + _cNomRepr
   cLin += _cCodZona + _cStatus  + _cDataIni + _cDataFin + _cHieNum1 + _cHieNum2
   cLin += _cHieNum3 + _cHieNum4 + _cHieNum5 + _cHieTex1 + _cHieTex2 + _cHieTex3
   cLin += _cHieTex4 + _cHieTex5 + _nCodTpNeg+ _nCodClVis+ _cDescTpNg+_cDesClVis 
   cLin += _cCodBand + _cCodHold + _cDesBand + _cDesHold + _cCodEcon + _cNomEcon
   cLin += _cInscEst + _cCodEnce + _cDesEnce + _cCodVolu + _cDesVolu + _cIndExcl
   cLin += _cCodInde + _cDesInde + _cEmail   + _cIbgeMun + _cCodDivi + _cDesDivi
   cLin += _cCodPaga + _cDesPaga + _cChkOuts + _cCodVisi + _cDesVisi + _cCodCana
   cLin += _cDesCana + _cCodVend + _cDesVend + xFim

   If fWrite(nHdl1,cLin,Len(cLin)) != Len(cLin)
      If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
         Exit
      Endif
   Endif

   DbSelectArea("SA1")
   DbSkip()
Enddo
RestArea(_aAreaSA1)

fClose(nHdl1)
//msgalert("cheguei aqui")
//Processa Exportacao das Zonas de Vendas (SA3)
_cNomeArq := "brhv70p.1zon.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".ok"
cArq:="\DMIS\"+_cNomeArq
nHdl2 := fCreate(cArq)
If nHdl2 == -1
   MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
Endif
cLin := "brhv70p.1zon.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".zip"
If fWrite(nHdl2,cLin,Len(cLin)) != Len(cLin)
   If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
      Return
   Endif
Endif
fClose(nHdl2)

_cNomeArq := "brhv70p.1zon.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".rec"

Do While .T.
   cArq:="\DMIS\"+_cNomeArq
   If !File(cArq)
      Exit
   Endif
Enddo

nHdl2 := fCreate(cArq) 
xFim  := CHR(13)+CHR(10)                                // Caracter(es) para final de linha
If nHdl2 == -1
   MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
   Return
Endif

DbSelectArea("SA3")
ProcRegua(LastRec())

_aAreaSA3 := GetArea()
DbSelectArea("SA3")
DbSetOrder(1)
DbGoTop()
Do While !Eof() .And. SA3->A3_FILIAL == xFilial("SA3")

   IncProc("Processando Zona de Venda - "+SA3->A3_COD)
   
   If SA3->A3_COD == "000"
      DbSelectArea("SA3")    
      DbSkip()
      Loop
   Endif
                                                        //(S/N) OBRIGATÓRIO
   _cTipoReg := "03"                                    //  S Tipo do Registro
   _cCodPais := "BR"+Space(13)                          //  S Código do país
   _cCompOpe := "ICBR"+Space(11)                        //  S Companhia operativa
   _cCodDist := "0010008550     "                       //  S Codigo do distribuidor
   _cLojDist := "000000000000000"                       //  N Loja do distribuidor
   _cCodZona := Left(SA3->A3_COD+Space(15),15)          //  S Codigo Zona
   _cNomZona := Left(SA3->A3_NOME+Space(50),50)         //  S Nome da Zona   
   _cLocGeog := Space(50)                               //  S Localiz. Geográfica Territ. Vendas

   cLin := _cTipoReg + _cCodPais + _cCompOpe + _cCodDist + _cLojDist + _cCodZona + _cNomZona + _cLocGeog + xFim

   If fWrite(nHdl2,cLin,Len(cLin)) != Len(cLin)
      If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
         Exit
      Endif
   Endif

   DbSelectArea("SA3")    
   DbSkip()
Enddo
RestArea(_aAreaSA3)

fClose(nHdl2)

//Processa Exportacao do Arquivo de Vendas (SD2)
_cNomeArq := "brhv70p.1sal.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+left(time(),2)+".ok"
cArq:="\DMIS\"+_cNomeArq
nHdl3 := fCreate(cArq)
If nHdl3 == -1
   MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
Endif
cLin := "brhv70p.1sal.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+left(time(),2)+".zip"
If fWrite(nHdl3,cLin,Len(cLin)) != Len(cLin)
   If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
      Return
   Endif
Endif
fClose(nHdl3)

_cNomeArq := "brhv70p.1sal.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+left(time(),2)+".rec"

Do While .T.
   cArq:="\DMIS\"+_cNomeArq
   If !File(cArq)
      Exit
   Endif
EndDo

nHdl3 := fCreate(cArq)
xFim  := CHR(13)+CHR(10)                                // Caracter(es) para final de linha
If nHdl3 == -1
   MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
   Return
Endif

_TotLit  := 0
_TotDev  := 0
nQtdUnid := 0
nQtdCaix := 0
nQtdInde := 0
nVolInde := 0

DbSelectArea("SD2")
ProcRegua(LastRec())

_aAreaSD2 := GetArea()
DbSelectArea("SD2")
DbSetOrder(5)
DbSeek(xFilial("SD2")+Dtos(ddatabase))
Do While !Eof() .And. SD2->D2_FILIAL == xFilial("SD2") .And. Dtos(SD2->D2_EMISSAO) <= Dtos(ddatabase)     
   
   IncProc("Vendas do Produto - " + SD2->D2_COD)

   If SD2->D2_TIPO <> "N" // somente tipo de nota normal
      DbSelectArea("SD2")
      DbSkip()
      Loop
   Endif               

   If Alltrim(SD2->D2_LOCAL) <> "01"  // somente almoxarifado 01
      DbSelectArea("SD2")
      DbSkip()
      Loop
   Endif      

   _aAreaSB1 := GetArea()
   DbSelectArea("SB1")
   DbSetOrder(1)
   If DbSeek(xFilial("SB1") + SD2->D2_COD)
	   If SB1->B1_ENVDMIS == "N"
	      DbSelectArea("SD2")
	      DbSkip()
	      Loop
	   Endif
	   
	   //SOMENTE OS GRUPOS DE SORVETE 0001/0002/0003/0004/0005/0006/0007
	   If SB1->B1_GRUPO < '0001' .OR. SB1->B1_GRUPO > '0007'
	      DbSelectArea("SD2")
	      DbSkip()
	      Loop
	   EndIf
	   
	   _nQE :=  0//SB1->B1_QE
	   
   EndIf
   RestArea(_aAreaSB1)
   
   _aAreaSF4 := GetArea()
   DbSelectArea("SF4")
   DbSetOrder(1)
   If DbSeek(xFilial("SF4")+SD2->D2_TES)
      //Somente se o tes calcula litragem
      If SF4->F4_CALCLIT != "S"
         DbSelectarea("SD2")
         DbSkip()
         LOOP
      EndIf
   EndIf
   RestArea(_aAreaSF4)
   
   _cTipoReg := "04"                                    //  S Tipo do Registro
   _cCodPais := "BR"+Space(13)                          //  S Código do país
   _cCompOpe := "ICBR"+Space(11)                        //  S Companhia operativa
   _cCodDist := "0010008550     "                       //  S Codigo do distribuidor
   _cLojDist := "000000000000000"                       //  N Loja do distribuidor
   _cCodClie := Left(SD2->D2_CLIENTE+Space(15),15)      //  S Codigo clie. no sist. distribr.   
   _cPromoc  := "N"                                     //  N Promoção Yes-No   
   _cCodZona := Space(15)                               //  S Codigo da zona de venda
   nQtdUnid  := 0
	nQtdCaix  := 0
	nQtdInde  := 0
	nVolInde  := 0
   
   _aAreaSA1 := GetArea()
   DbSelectArea("SA1")
   Dbsetorder(1)
   If DbSeek(xFilial("SA1")+SD2->D2_CLIENTE+SD2->D2_LOJA)
      _cCodZona := Left(SA1->A1_VEND+Space(15),15)      //  S Codigo da zona de venda
   Endif
   RestArea(_aAreaSA1)
   
   //SE O PRODUTO VENDIDO FOR BONIFICADO
   If (ALLTRIM(SD2->D2_TES) $ "/504/508/529/565/")
   
	   _cProdSku := strzero(VAL(SD2->D2_COD),15)                  	//  S Codigo Produto SKU   
	   _cProdEan := Left(SB1->B1_CODBAR+Space(15),15)                    //  S Codigo Produto EAN   
	   nQtdUnid  := (SD2->D2_QUANT*_nQE)*100
	   _cQtdUnid := StrZero(nQtdUnid,20,0)                               //  S Quantidade Produto Vendido UN
	   nQtdCaix  := (SD2->D2_QUANT / SB1->B1_DCONV)*100 
	   _cQtdCaix := StrZero(nQtdCaix,20,0)                               //  S Quantidade Produto Vendido CXS
	   _cQtdTone := StrZero(0,20,0)                               			//  N Quantidade Produto Vendido TON
	   _cValMerc := StrZero(0,24,0)                               			//  S Valor Produtos já com o desconto
	   _cDataIni := Dtos(ddatabase)                               			//  S Data Inicial Informações
	   _cDataFin := Dtos(ddatabase)                               			//  S Data Final Informações
	   _cValIpi  := StrZero(SD2->D2_VALIPI*100,20,0)              			//  S Valor Ipi sobre venda produto
	   _cValCof  := StrZero(SD2->D2_VALIMP5*100,20,0)             			//  S Valor Cofins sobre venda produto
	   _cValPis  := StrZero(SD2->D2_VALIMP6*100,20,0)             			//  S Valor Pis sobre venda produto
	   _cValIcm  := StrZero(SD2->D2_VALICM*100,20,0)              			//  S Valor Icms sobre venda produto
	   _cValSubs := StrZero(SD2->D2_ICMSRET*100,20,0)             			//  S Valor Icms substituição (nao tem)
	   _cValDesc := StrZero(SD2->D2_DESCON*100,20,0)              			//  S Valor desconto sobre vendas
	   _cVolLitr := StrZero(0,20,0)                               			//  S Volume vendido em Litros
	   _cValInde := StrZero(SD2->D2_DESIND*100,20,0)              			//  N Valor indenização paga cliente
	   _cValBoni := StrZero(SD2->D2_TOTAL*100,20,0)      			  			//  N Valor mercadoria produto bonificado
	   _cVolBoni := StrZero(SD2->D2_QTSEGUM*1000,20,0)   			  			//  N Volume bonificado em litros CORRIGIDO
	   _cQtdCaixB := StrZero((SD2->D2_QUANT / SB1->B1_DCONV)*100,20,0)      			  			//  N Qtde bonificado em litros	   
	   _cQtdInde := StrZero(0,20,0)                         		  			//  N Qtde produto indenizada em caixas
	   _cVolInde := StrZero(0,20,0)                         		  			//  N Volume produto indenizado em Litros
	   
	   // Se for Indenizacao
	   If SD2->D2_DESIND > 0
	      nQtdInde  := SD2->D2_QUANT * 100
	      _cQtdInde := StrZero(nQtdInde,20,0)                            //  N Qtde produto indenizada em caixas
	      nVolInde  := SD2->D2_QTSEGUM*1000
	      _cVolInde := StrZero(nVolInde,20,0)                            //  N Volume produto indenizado em Litros
	   EndIf
	   
	   _cMotInde := Space(03)                               		         //  N Código origem indenização
	   _cDesInde := Space(30)                               		         //  N Descricao origem indenização
	   
	   // Se houver indenizacao
	   If SD2->D2_DESIND > 0
	      // indenizacoes pagas 
	      _wCodSZD := ""
	      
	      _aAreaSZD := GetArea()
	      DbSelectArea("SZD")
	      DbSetOrder(3)
	      If DbSeek(xFilial("SZD")+SD2->D2_SERIE+SD2->D2_DOC)
	         _wCodSZD := SZD->ZD_CODIGO
	         _wCodMOT := ""
	         
	         //cabecalho da indenizacao
	         _aAreaSZB := GetArea()
	         DbSelectArea("SZB")
	         DbSetOrder(1)
	         If DbSeek(xFilial("SZB")+_wCodSZD)
	            _wCodMOT := SZB->ZB_MOTIND
	         EndIf
	         RestArea(_aAreaSZB)
	         
	         _aAreaSZ4 := GetArea()
	         DbSelectArea("SZ4")
	         DbSetOrder(1)
	         If DbSeek(xFilial("SZ4")+_wCodMOT)
	            _cMotInde := LEFT(_wCodMOT+SPACE(03),3)
	            _cDesInde := LEFT(SZ4->Z4_DESCRI+Space(30),30)  
	         EndIf
	         RestArea(_aAreaSZ4)   
	      EndIf
	      RestArea(_aAreaSZD)
	   EndIf
	   
	   If _cMotInde >= "005" .And. _cMotInde <= "999"       // Conforme Solicitado pelo Giovani
	      _cMotInde := "004"
	      _cDesInde := LEFT("OUTROS" + Space(30) , 30)
	   Endif
	
	   _cIndiRet := "N"                                     //  S Linha que se refere às devolucao periodo
	   _cMotiRet := "N/A"                                   //  S Codigo motivo devolucao ao distribuidor
	   _cDescRet := Left("N/A"+Space(30),30)                //  S Descricao motivo devolucao ao distribuidor
   
   Else //VENDA NORMAL
      
      _cProdSku := StrZero(VAL(SD2->D2_COD),15)                //  S Codigo Produto SKU   
	   _cProdEan := LEFT(SB1->B1_CODBAR+Space(15),15)           //  S Codigo Produto EAN   
	   nQtdUnid := (SD2->D2_QUANT*_nQE)*100
	   _cQtdUnid := StrZero(nQtdUnid,20,0)                     //  S Quantidade Produto Vendido UN
	   nQtdCaix := (SD2->D2_QUANT / SB1->B1_DCONV) * 100
	   _cQtdCaix := StrZero(nQtdCaix,20,0)                      //  S Quantidade Produto Vendido CXS
	   _cQtdTone := StrZero(0,20,0)                             //  N Quantidade Produto Vendido TON
	   _cValMerc := StrZero(SD2->D2_TOTAL*1000000,24,0)         //  S Valor Produtos já com o desconto
	   _cDataIni := Dtos(ddatabase)                             //  S Data Inicial Informações
	   _cDataFin := Dtos(ddatabase)                             //  S Data Final Informações
	   _cValIpi  := StrZero(SD2->D2_VALIPI*100,20,0)            //  S Valor Ipi sobre venda produto
	   _cValCof  := StrZero(SD2->D2_VALIMP5*100,20,0)           //  S Valor Cofins sobre venda produto
	   _cValPis  := StrZero(SD2->D2_VALIMP6*100,20,0)           //  S Valor Pis sobre venda produto
	   _cValIcm  := StrZero(SD2->D2_VALICM*100,20,0)            //  S Valor Icms sobre venda produto
	   _cValSubs := StrZero(SD2->D2_ICMSRET*100,20,0)           //  S Valor Icms substituição (nao tem)
	   _cValDesc := StrZero(SD2->D2_DESCON*100,20,0)            //  S Valor desconto sobre vendas
	   _cVolLitr := StrZero(SD2->D2_QTSEGUM*1000,20,0)          //  S Volume vendido em Litros
	   _cValInde := StrZero(SD2->D2_DESIND*100,20,0)            //  N Valor indenização paga cliente
	   _cValBoni := StrZero(0,20,0)                             //  N Valor mercadoria produto bonificado
	   _cVolBoni := StrZero(0,20,0)                             //  N Volume bonificado em litros
	   _cQtdCaixB := StrZero(0,20,0)                             //  N Qtde bonificado em litros
	   _cQtdInde := StrZero(0,20,0)                         		//  N Qtde produto indenizada em caixas
	   _cVolInde := StrZero(0,20,0)                         		//  N Volume produto indenizado em Litros
	   
	   // Se for Indenizacao
	   if SD2->D2_DESIND > 0
	      nQtdInde  := SD2->D2_QUANT * 100
	      _cQtdInde := StrZero(nQtdInde,20,0)                   //  N Qtde produto indenizada em caixas
	      nVolInde  := SD2->D2_QTSEGUM*1000
	      _cVolInde := StrZero(nVolInde,20,0)                   //  N Volume produto indenizado em Litros
	   endif 
	   
	   _cMotInde := Space(03)                               		//  N Código origem indenização
	   _cDesInde := Space(30)                               		//  N Descricao origem indenização
	   
	   // Se houver indenizacao
	   If SD2->D2_DESIND > 0
	      // indenizacoes pagas 
	      _wCodSZD := ""
	      
	      _aAreaSZD := GetArea()
	      DbSelectArea("SZD")
	      DbSetOrder(3)
	      If DbSeek(xFilial("SZD")+SD2->D2_SERIE+SD2->D2_DOC)
	         _wCodSZD := SZD->ZD_CODIGO
	         _wCodMOT := ""
	         
	         //cabecalho da indenizacao
	         _aAreaSZB := GetArea()
	         DbSelectArea("SZB")
	         DbSetOrder(1)
	         If DbSeek(xFilial("SZB")+_wCodSZD)
	            _wCodMOT := SZB->ZB_MOTIND
	         EndIf
	         RestArea(_aAreaSZB)
	         
	         _aAreaSZ4 := GetArea()
	         DbSelectArea("SZ4")
	         DbSetOrder(1)
	         If DbSeek(xFilial("SZ4")+_wCodMOT)
	            _cMotInde := LEFT(_wCodMOT+SPACE(03),3)
	            _cDesInde := LEFT(SZ4->Z4_DESCRI+Space(30),30)  
	         EndIf
	         RestArea(_aAreaSZ4)   
	      EndIf
	      RestArea(_aAreaSZD)
	   EndIf
	   
	   If _cMotInde >= "005" .And. _cMotInde <= "999"       		// Conforme Solicitado pelo Giovani
	      _cMotInde := "004"
	      _cDesInde := LEFT("OUTROS" + Space(30) , 30)
	   Endif
	
	   _cIndiRet := "N"                                     		//  S Linha que se refere às devolucao periodo
	   _cMotiRet := "N/A"                                   		//  S Codigo motivo devolucao ao distribuidor
	   _cDescRet := Left("N/A"+Space(30),30)                		//  S Descricao motivo devolucao ao distribuidor
      
   EndIf
   
   _TotLit := _TotLit + SD2->D2_QTSEGUM
   
   cLin := _cTipoReg + _cCodPais + _cCompOpe  + _cCodDist + _cLojDist + _cCodClie
   cLin += _cPromoc  + _cCodZona + _cProdSku  + _cProdEan + _cQtdUnid + _cQtdCaix
   cLin += _cQtdTone + _cValMerc + _cDataIni  + _cDataFin + _cValIpi  + _cValCof 
   cLin += _cValPis  + _cValIcm  + _cValSubs  + _cValDesc + _cVolLitr + _cValInde
   cLin += _cValBoni + _cVolBoni + _cQtdCaixB + _cQtdInde + _cVolInde + _cMotInde
   cLin += _cDesInde + _cIndiRet + _cMotiRet  + _cDescRet + xFim
   
   /*cLin := _cTipoReg +";"+ _cCodPais + ";"+ _cCompOpe + ";"+ _cCodDist + ";"+ _cLojDist + ";"+ _cCodClie+";"
   cLin += _cPromoc  +";"+ _cCodZona + ";"+ _cProdSku + ";"+ _cProdEan + ";"+ _cQtdUnid + ";"+ _cQtdCaix+";"
   cLin += _cQtdTone +";"+ _cValMerc + ";"+ _cDataIni + ";"+ _cDataFin + ";"+ _cValIpi  + ";"+ _cValCof +";"
   cLin += _cValPis  +";"+ _cValIcm  + ";"+ _cValSubs + ";"+ _cValDesc + ";"+ _cVolLitr + ";"+ _cValInde+";"
   cLin += _cValBoni +";"+ _cVolBoni + ";"+ _cQtdCaixB + ";"+ _cQtdInde + ";"+ _cVolInde + ";"+ _cMotInde+";"
   cLin += _cDesInde +";"+ _cIndiRet + ";"+ _cMotiRet + ";"+ _cDescRet + ";"+ xFim */
   
   //cLin := SD2->D2_DOC + ";" + _cVolLitr + ";" + _cVolBoni + xFim //- para testes

   If fWrite(nHdl3,cLin,Len(cLin)) != Len(cLin)
      If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
         Exit
      Endif
   Endif

   DbSelectArea("SD2")
   DbSkip()

Enddo
RestArea(_aAreaSD2)

//INICIO DAS DEVOLUCOES
DbSelectArea("SD1")
ProcRegua(LastRec())

_aAreaSD1 := GetArea()
DbSelectArea("SD1")
DbSetOrder(6)
DbSeek(xFilial("SD1")+DTOS(dDataBase),.T.)
Do While !Eof() .And. SD1->D1_FILIAL == xFilial("SD1") .And. Dtos(SD1->D1_DTDIGIT) <= Dtos(ddatabase)     
   
   IncProc("Devolucoes do produto - " + SD1->D1_COD)
   
   If SD1->D1_TIPO <> "D"
      DbSelectArea("SD1")
      DbSkip()
      Loop
   Endif   

   If SD1->D1_LOCAL <> "01"
      DbSelectArea("SD1")
      DbSkip()
      Loop
   Endif   
   
   _aAreaSB1 := GetArea()
   DbSelectArea("SB1")
   DbSetOrder(1)
   If DbSeek(xFilial("SB1")+SD1->D1_COD)
	   If SB1->B1_ENVDMIS == "N"
	      DbSelectArea("SD1")
	      DbSkip()
	      Loop
	   Endif
   EndIf
   RestArea(_aAreaSb1)
   
   If !(ALLTRIM(SD1->D1_CF) $ ("1411/1949"))
      DbSelectArea("SD1")
      DbSkip()
      Loop
   Endif

   _cTipoReg := "04"                                    //  S Tipo do Registro
   _cCodPais := "BR"+Space(13)                          //  S Código do país
   _cCompOpe := "ICBR"+Space(11)                        //  S Companhia operativa
   _cCodDist := "0010008550     "                       //  S Codigo do distribuidor
   _cLojDist := "000000000000000"                       //  N Loja do distribuidor
   _cCodClie := Left(SD1->D1_FORNECE+Space(15),15)      //  S Codigo clie. no sist. distribr.   
   _cPromoc  := "N"                                     //  N Promoção Yes-No

   _aAreaSA1 := GetArea()
   DbSelectArea("SA1")
   DbSetOrder(1)
   If DbSeek(xFilial("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA)
      _cCodZona := Left(SA1->A1_VEND+Space(15),15)      //  S Codigo da zona de venda
   Else
      _cCodZona := Space(15)                            //  S Codigo da zona de venda
   Endif
   RestArea(_aAreaSA1)
   
   If SD1->D1_TES == "021"
	   _cProdSku := strzero(val(SD1->D1_COD),15)            //  S Codigo Produto SKU
	   _cProdEan := left(SB1->B1_CODBAR+Space(15),15)       //  S Codigo Produto EAN
	  // _cQtdUnid := "-"+StrZero(SD1->D1_QUANT*SB1->B1_QE*100,19,0)  //  S Quantidade Produto Vendido UN
	   _cQtdUnid := "-"+StrZero(SD1->D1_QUANT*100,19,0)  //  S Quantidade Produto Vendido UN
	   //_cQtdCaix := "-"+StrZero(SD1->D1_QUANT*100,19,0)     //  S Quantidade Produto Vendido CXS
	   _cQtdCaix := "-"+StrZero((SD1->D1_QUANT / SB1->B1_DCONV)*100,19,0)     //  S Quantidade Produto Vendido CXS
	   _cQtdTone := "-"+StrZero(0,19,0)                     //  N Quantidade Produto Vendido TON
	   _cValMerc := "-"+StrZero(0,23,0)                     //  N Valor Produtos já com o desconto
	   _cDataIni := Dtos(ddatabase)                         //  S Data Inicial Informações
	   _cDataFin := Dtos(ddatabase)                         //  S Data Final Informações
	   _cValIpi  := "-"+StrZero(SD1->D1_VALIPI*100,19,0)    //  S Valor Ipi sobre venda produto
	   _cValCof  := "-"+StrZero(SD1->D1_VALIMP5*100,19,0)   //  S Valor Cofins sobre venda produto
	   _cValPis  := "-"+StrZero(SD1->D1_VALIMP6*100,19,0)   //  S Valor Pis sobre venda produto
	   _cValIcm  := "-"+StrZero(SD1->D1_VALICM*100,19,0)    //  S Valor Icms sobre venda produto
	   _cValSubs := "-"+StrZero(SD1->D1_ICMSRET*100,19,0)   //  S Valor Icms substituição (nao tem)
	   _cValDesc := "-"+StrZero(SD1->D1_VALDESC*100,19,0)   //  S Valor desconto sobre vendas
	   _cVolLitr := "-"+StrZero(0*SD1->D1_QTSEGUM*1000,19,0)  //  S Volume vendido em Litros
	   _cValInde := "-"+StrZero(0,19,0)                     //  N Valor indenização paga cliente
		_cValBoni := "-"+StrZero(SD1->D1_TOTAL*100,19,0)     //  N Valor mercadoria bonificado
		_cVolBoni := "-"+StrZero(SD1->D1_QTSEGUM*1000,19,0)  //  N Volume em litros bonificado
	   _cQtdCaix := "-"+StrZero(0,19,0)                     //  N Qtde em caixas bonificado
	   _cQtdInde := "-"+StrZero(0,19,0)                     //  N Qtde indenizada em caixas
	   _cVolInde := "-"+StrZero(0,19,0)                     //  N Volume indenizado em Litros
	   _cMotInde := "N/A"                                   //  N Código origem indenização
	   _cDesInde := Left("N/A"+Space(30),30)                //  N Descricao origem indenização
	   _cIndiRet := "Y"                                     //  S Linha que se refere às devolucao periodo
	   _cMotiRet := SD1->D1_MOTIND                          //  N Motivo retorno   
	   _cDescRet := Left(SD1->D1_DESCIND,30)                //  N Descricao retorno
	   
   Else
      
      _cProdSku := strzero(val(SD1->D1_COD),15)            //  S Codigo Produto SKU
	   _cProdEan := left(SB1->B1_CODBAR+Space(15),15)       //  S Codigo Produto EAN
	   _cQtdUnid := "-"+StrZero(SD1->D1_QUANT*100,19,0)  //  S Quantidade Produto Vendido UN
//	   	   _cQtdUnid := "-"+StrZero(SD1->D1_QUANT*SB1->B1_QE*100,19,0)  //  S Quantidade Produto Vendido UN
	   _cQtdCaix := "-"+StrZero((SD1->D1_QUANT/ SB1->B1_DCONV)*100,19,0)     //  S Quantidade Produto Vendido CXS
	   _cQtdTone := "-"+StrZero(0,19,0)                     //  N Quantidade Produto Vendido TON
	   _cValMerc := "-"+StrZero(0,23,0)                     //  N Valor Produtos já com o desconto
	   _cDataIni := Dtos(ddatabase)                         //  S Data Inicial Informações
	   _cDataFin := Dtos(ddatabase)                         //  S Data Final Informações
	   _cValIpi  := "-"+StrZero(SD1->D1_VALIPI*100,19,0)    //  S Valor Ipi sobre venda produto
	   _cValCof  := "-"+StrZero(SD1->D1_VALIMP5*100,19,0)   //  S Valor Cofins sobre venda produto
	   _cValPis  := "-"+StrZero(SD1->D1_VALIMP6*100,19,0)   //  S Valor Pis sobre venda produto
	   _cValIcm  := "-"+StrZero(SD1->D1_VALICM*100,19,0)    //  S Valor Icms sobre venda produto
	   _cValSubs := "-"+StrZero(SD1->D1_ICMSRET*100,19,0)   //  S Valor Icms substituição (nao tem)
	   _cValDesc := "-"+StrZero(SD1->D1_VALDESC*100,19,0)   //  S Valor desconto sobre vendas
	   _cVolLitr := "-"+StrZero(SD1->D1_QTSEGUM*1000,19,0)  //  S Volume vendido em Litros
	   _cValInde := "-"+StrZero(0,19,0)                     //  N Valor indenização paga cliente
		_cValBoni := "-"+StrZero(0,19,0)                     //  N Valor mercadoria bonificado
		_cVolBoni := "-"+StrZero(0,19,0)                     //  N Volume em litros bonificado
	   _cQtdCaix := "-"+StrZero(0,19,0)                     //  N Qtde em caixas bonificado
	   _cQtdInde := "-"+StrZero(0,19,0)                     //  N Qtde indenizada em caixas
	   _cVolInde := "-"+StrZero(0,19,0)                     //  N Volume indenizado em Litros
	   _cMotInde := "N/A"                                   //  N Código origem indenização
	   _cDesInde := Left("N/A"+Space(30),30)                //  N Descricao origem indenização
	   _cIndiRet := "Y"                                     //  S Linha que se refere às devolucao periodo
	   _cMotiRet := SD1->D1_MOTIND                          //  N Motivo retorno   
	   _cDescRet := Left(SD1->D1_DESCIND,30)                //  N Descricao retorno
      
   EndIf
   
   cLin := _cTipoReg + _cCodPais + _cCompOpe + _cCodDist + _cLojDist + _cCodClie
   cLin += _cPromoc  + _cCodZona + _cProdSku + _cProdEan + _cQtdUnid + _cQtdCaix
   cLin += _cQtdTone + _cValMerc + _cDataIni + _cDataFin + _cValIpi  + _cValCof 
   cLin += _cValPis  + _cValIcm  + _cValSubs + _cValDesc + _cVolLitr + _cValInde
   cLin += _cValBoni + _cVolBoni + _cQtdCaix + _cQtdInde + _cVolInde + _cMotInde
   cLin += _cDesInde + _cIndiRet + _cMotiRet + _cDescRet + xFim
   
   //cLin := SD1->D1_DOC + ";" + SD1->D1_CF + ";" + _cVolLitr + xFim //- para testes
   
   _TotDev := _TotDev + SD1->D1_QTSEGUM

   If fWrite(nHdl3,cLin,Len(cLin)) != Len(cLin)
      If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
         Exit
      Endif
   Endif

   DbSelectArea("SD1")
   DbSkip()
Enddo
RestArea(_aAreaSD1)

fClose(nHdl3)

//APRESENTA TELA COM OS TOTAIS
_aprData(_TotLit,_TotDev)

//Processa Exportacao das Estimativas de Vendas (SZM)
If mv_par02 == 1

	_cNomeArq := "brhv70p.1saf.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".ok"
	cArq:="\DMIS\"+_cNomeArq
	nHdl4 := fCreate(cArq)
	If nHdl4 == -1
		MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
	Endif
	cLin := "brhv70p.1saf.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".zip"
	If fWrite(nHdl4,cLin,Len(cLin)) != Len(cLin)
		If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
			Return
		Endif
	Endif
	fClose(nHdl4)
	
	_cNomeArq := "brhv70p.1saf.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".rec"
	
	Do While .T.
		cArq:="\DMIS\"+_cNomeArq
		If !File(cArq)
			Exit
		Endif
	Enddo
	
	nHdl4 := fCreate(cArq)
	xFim  := CHR(13)+CHR(10)                                // Caracter(es) para final de linha
	If nHdl4 == -1
		MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
		Return
	Endif
	
	DbSelectArea("SZM")
	ProcRegua(LastRec())
	
	_aAreaSZM := GetArea()
	DbSelectArea("SZM")
	DbSetOrder(2)
	DbSeek(xFilial("SZM")+MV_PAR01)
	Do While !Eof() .And. SZM->ZM_FILIAL+SZM->ZM_ANOMES == xFilial("SZM")+MV_PAR01
		
		IncProc("Processando Estimativas de Venda - "+SZM->ZM_VEND)

      _aAreaSB1 := GetArea()
      DbSelectArea("SB1")
      DbSetOrder(1)
      If DbSeek(xFilial("SB1")+SZM->ZM_COD)
	      If SB1->B1_ENVDMIS == "N"
	         DbSelectArea("SZM")
	         DbSkip()
	         Loop
	      Endif
      EndIf
      RestArea(_aAreaSB1)
		                                                     //(S/N) OBRIGATÓRIO
		_cTipoReg := "06"                                    //  S Tipo do Registro
		_cCodPais := "BR"+Space(13)                          //  S Código do país
		_cCompOpe := "ICBR"+Space(11)                        //  S Companhia operativa
		_cCodDist := "0010008550     "                       //  S Codigo do distribuidor
		_cLojDist := "000000000000000"                       //  N Loja do distribuidor
		_cCodProd := strzero(val(SZM->ZM_COD),15)            //  S Codigo SKU do produto
		_cEstiDin := StrZero(SZM->ZM_ESTDIN*1000000,24,0)    //  S Estimativa Venda em R$
		_cEstiCxs := StrZero(SZM->ZM_ESTCXS*100,20,0)        //  S Estimativa Venda em CXS
		_cEstiTon := StrZero(SZM->ZM_ESTTON*10,20,0)         //  S Estimativa Venda em TON
		_dDataIni := FirstDay(Ctod("01."+Right(SZM->ZM_ANOMES,2)+"."+Left(SZM->ZM_ANOMES,4)))
		_dDataFin := LastDay(Ctod("01."+Right(SZM->ZM_ANOMES,2)+"."+Left(SZM->ZM_ANOMES,4)))
		_cDataIni := Dtos(_dDataIni)                         //  S Data Inicial Informações
		_cDataFin := Dtos(_dDataFin)                         //  S Data Final Informações
		_cCodZona := Left(SZM->ZM_VEND+Space(15),15)         //  S Codigo da Zona de Venda
		_cEstiLit := StrZero(SZM->ZM_ESTLTS*1000,20,0)       //  S Estimativa Venda em LTS
		
		cLin := _cTipoReg + _cCodPais + _cCompOpe + _cCodDist + _cLojDist + _cCodProd + _cEstiDin
		cLin += _cEstiCxs + _cEstiTon + _cDataIni + _cDataFin + _cCodZona + _cEstiLit + xFim
		
		If fWrite(nHdl4,cLin,Len(cLin)) != Len(cLin)
			If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
				Exit
			Endif
		Endif
		
		DbSelectArea("SZM")
		DbSkip()
	Enddo
	_aAreaSZM := GetArea()
	
	fClose(nHdl4)
	
	//Processa Exportacao das Conservadoras (ST9)
	_cNomeArq := "brhv70p.1cab.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".ok"
	cArq:="\DMIS\"+_cNomeArq
	nHdl5 := fCreate(cArq)
	If nHdl5 == -1
		MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
	Endif
	cLin := "brhv70p.1cab.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".zip"
	If fWrite(nHdl5,cLin,Len(cLin)) != Len(cLin)
		If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
			Return
		Endif
	Endif
	fClose(nHdl5)
	
	_cNomeArq := "brhv70p.1cab.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".rec"
	
	Do While .T.
		cArq:="\DMIS\"+_cNomeArq
		If !File(cArq)
			Exit
		Endif
	Enddo
	
	nHdl5 := fCreate(cArq)
	xFim  := CHR(13)+CHR(10)                                // Caracter(es) para final de linha
	If nHdl5 == -1
		MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
		Return
	Endif
	
	DbSelectArea("ST9")
	ProcRegua(LastRec())

   _aAreaST9 := GetArea()
   DbGoTop()
	DbSelectArea("ST9")
	DbSetOrder(1)
	Do While !Eof() .And. ST9->T9_FILIAL == xFilial("ST9")
		
		IncProc("Processando Conservadora - "+ST9->T9_CODBEM)
		
		If ST9->T9_CODFAMI <> "000100"   // conservadoras		
			DbSelectArea("ST9")
			DbSkip()
			Loop
      EndIf

		//(S/N) OBRIGATÓRIO
		_cTipoReg := "08"                                    //  S Tipo do Registro
		_cCodPais := "BR"+Space(13)                          //  S Código do país
		_cCompOpe := "ICBR"+Space(11)                        //  S Companhia operativa
		_cCodDist := "0010008550     "                       //  S Codigo do distribuidor
		_cLojDist := "000000000000000"                       //  N Loja do distribuidor
		_cNumAtiv := Left(ST9->T9_CODBEM+Space(20),20)       //  S Numero da conservadora da companhia
		_cNumSeri := Left(ST9->T9_SERIE+Space(20),20)        //  S Numero serie do equipamento
		_cCodMode := Left(ST9->T9_CODMOD+Space(15),15)       //  S Codigo do modelo da conservadora - TABELA ZC
		_cNomMode := Left(FBuscaCpo("SX5",1,xFilial("SX5")+"ZC"+ST9->T9_CODMOD,"X5_DESCRI")+Space(30),30)      //  S Descri do modelo da conservadora
		_cCodClie := Left(ST9->T9_CLIENTE+Space(15),15)      //  S Codigo cliente onde esta equipamento
		_cCodStat := ST9->T9_STSKIBN                         //  S Codigo status atual do equipamento
		_cDesStat := Left(FBuscaCpo("SX5",1,xFilial("SX5")+"Z3"+ST9->T9_STSKIBN,"X5_DESCRI")+Space(30),30)      //  S Desricao atual do equipamento
		_cCusVisi := StrZero(ST9->T9_CVISITA*100,20,0)       //  S Custo mensal da visita ao cliente
		_cCusEntr := StrZero(ST9->T9_CENTREG*100,20,0)       //  S Custo mensal de entrega ao cliente
		_cCusManu := StrZero(ST9->T9_CMANUT*100,20,0)        //  S Custo mensal de manutencao
		_cCusMrch := StrZero(ST9->T9_CMERCH*100,20,0)        //  S Custo mensal de merchandising
		_cPrcOrig := StrZero(0,20,0)                         //  N Preco original da conservadora
		_cCodGrup := Left(ST9->T9_GRUPO+Space(04),4)         //  N Codigo grupo da conservadora
		_cDesGrup := Left(FBuscaCpo("SX5",1,xFilial("SX5")+"Z4"+ST9->T9_GRUPO,"X5_DESCRI")+Space(30),30)      //  N Descricao grupo da conservadora
		If ST9->T9_PROPRI = "K"
			_cCodProp := "1"                                  //  S Codigo propriedade da conservadora
			_cDesProp := Left("Kibon"+Space(20),20)           //  S Descrricao propriedade da conservadora
		Else
			_cCodProp := "2"                                  //  S Codigo propriedade da conservadora
			_cDesProp := Left("Concessionario"+Space(20),20)  //  S Descricao propriedade da conservadora
		Endif
		_cCapacid := StrZero(0,20,0)                         //  N Capacidade maxima em litros
		_cDatComp := StrZero(0,08,0)                         //  N Data compra do equipamento
		Do Case
			Case ST9->T9_TIPO == "H"
				_cCodTipo := "H"                               //  S Codigo tipo da conservadora
				_cDesTipo := Left("Horizontal"+Space(15),15)   //  S Descricao tipo da conservadora
			Case ST9->T9_TIPO == "V"
				_cCodTipo := "V"                               //  S Codigo tipo da conservadora
				_cDesTipo := Left("Vertical"+Space(15),15)     //  S Descricao tipo da conservadora
			Case ST9->T9_TIPO == "O"
				_cCodTipo := "O"                               //  S Codigo tipo da conservadora
				_cDesTipo := Left("Outros"+Space(15),15)       //  S Descricao tipo da conservadora
		EndCase
		_cDataIni := Dtos(FirstDay(ddatabase))               //  S Data Inicial Informacoes
		_cDataFin := Dtos(LastDay(ddatabase))                //  S Data Final Informacoes
		
		cLin := _cTipoReg + _cCodPais + _cCompOpe + _cCodDist + _cLojDist + _cNumAtiv + _cNumSeri
		cLin += _cCodMode + _cNomMode + _cCodClie + _cCodStat + _cDesStat + _cCusVisi + _cCusEntr
		cLin += _cCusManu + _cCusMrch + _cPrcOrig + _cCodGrup + _cDesGrup + _cCodProp + _cDesProp
		cLin += _cCapacid + _cDatComp + _cCodTipo + _cDesTipo + _cDataIni + _cDataFin + xFim
		
		If fWrite(nHdl5,cLin,Len(cLin)) != Len(cLin)
			If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
				Exit
			Endif
		Endif
		
		DbSelectArea("ST9")
		DbSkip()
	Enddo
	RestArea(_aAreaST9)
	
	fClose(nHdl5)
Endif

//Processa Exportacao dos Estoques (SB1)
_cNomeArq := "brhv70p.1sto.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".ok"
cArq:="\DMIS\"+_cNomeArq
nHdl6 := fCreate(cArq)
If nHdl6 == -1
   MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
Endif
cLin := "brhv70p.1sto.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".zip"
If fWrite(nHdl6,cLin,Len(cLin)) != Len(cLin)
   If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
      Return
   Endif
Endif
fClose(nHdl6)

_cNomeArq := "brhv70p.1sto.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".rec"

Do While .T.
   cArq:="\DMIS\"+_cNomeArq
   If !File(cArq)
      Exit
   Endif
Enddo

nHdl6 := fCreate(cArq) 
xFim  := CHR(13)+CHR(10)                                // Caracter(es) para final de linha
If nHdl6 == -1
   MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
   Return
Endif

DbSelectArea("SB1")
ProcRegua(LastRec())

_aAreaSB1 := GetArea()
DbSelectArea("SB1")
DbGoTop()

DbSelectArea("SB1")
DbSetOrder(1)
Do While !Eof() .And. SB1->B1_FILIAL == xFilial("SB1")

   IncProc("Processando Produto - "+SB1->B1_COD)
   
   //If SB1->B1_TIPO <> "PA" .Or. Left(SB1->B1_COD,4) >= "9999"
   If !(ALLTRIM(SB1->B1_GRUPO) $ ("0001/0002/0003/0005/0006/0007"))
      DbSelectArea("SB1")
      DbSkip()
      Loop
   Endif

   If SB1->B1_ENVDMIS == "N"
      DbSelectArea("SB1")
      DbSkip()
      Loop
   Endif

   If SB1->B1_LOCPAD <> "01"
      DbSelectArea("SB1")
      DbSkip()
      Loop
   Endif
                                                                                  //(S/N) OBRIGATÓRIO
   _cTipoReg := "05"                                    //  S Tipo do Registro
   _cCodPais := "BR"+Space(13)                          //  S Código do país
   _cCompOpe := "ICBR"+Space(11)                        //  S Companhia operativa
   _cCodDist := "0010008550     "                       //  S Codigo do distribuidor
   _cLojDist := "000000000000000"                       //  N Loja do distribuidor
   _cProdSku := strzero(val(SB1->B1_COD),15)            //  S Codigo Produto SKU   
   _cProdEan := Left(SB1->B1_CODBAR+Space(15),15)       //  S Codigo Produto EAN   
   
   _aAreaSB2 := GetArea()
   DbSelectArea("SB2")
   DbSetOrder(1)
   If DbSeek(xFilial("SB2")+SB1->B1_COD)
      _nQtdEsto := SB2 -> B2_QATU     //SaldoSb2()
   EndIf
   RestArea(_aAreaSB2)
   
   _cQtdUnid := StrZero((_nQtdEsto)*100,20,0)       //  S Quantidade Produto Vendido UN
//      _cQtdUnid := StrZero((_nQtdEsto*SB1->B1_QE)*100,20,0)       //  S Quantidade Produto Vendido UN
// _cQtdCaix := StrZero(_nQtdEsto*100,20,0)                    //  S Quantidade Produto Vendido CXS  
   If SB1->B1_DCONV <> 0
   	_cQtdCaix := StrZero((_nQtdEsto/SB1->B1_dconv)*100,20,0)    //  S Quantidade Produto Vendido CXS  
   else                                                                                              
   	_cQtdCaix := _cQtdUnid						                     //  S Quantidade Produto Vendido CXS  
   endif
   _cDataIni := Dtos(ddatabase)                                //  S Data Inicial Informacoes
   _cDataFin := Dtos(ddatabase)                                //  S Data Final Informacoes
   _cVolLitr := StrZero((_nQtdEsto*SB1->B1_DCONV)*1000,20,0)    //  S Volume em Litros

   cLin := _cTipoReg + _cCodPais + _cCompOpe + _cCodDist + _cLojDist + _cProdSku + _cProdEan
   cLin += _cQtdUnid + _cQtdCaix + _cDataIni + _cDataFin + _cVolLitr + xFim

   If fWrite(nHdl6,cLin,Len(cLin)) != Len(cLin)
      If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
         Exit
      Endif
   Endif

   DbSelectArea("SB1")
   DbSkip()
Enddo
RestArea(_aAreaSB1)

fClose(nHdl6)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa Exportacao de Mix de Produtos                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ



//Processa Exportacao de Order Flow
If mv_par02 == 1
	// Gera Arquivo .OK
	_cNomeArq := "brhv70p.1ord.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".ok"
	cArq:="\DMIS\"+_cNomeArq
	nHdl7 := fCreate(cArq)
	If nHdl7 == -1
		MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
	Endif
	cLin := "brhv70p.1ord.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".zip"
	If fWrite(nHdl7,cLin,Len(cLin)) != Len(cLin)
		If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
			Return
		Endif
	Endif
	fClose(nHdl7)
	
	_cNomeArq := "brhv70p.1ord.0010008550."+Left(Dtoc(ddatabase),2)+Substr(Dtoc(ddatabase),4,2)+Right(Dtoc(ddatabase),2)+Left(Time(),2)+".rec"
	
	Do While .T.
		cArq:="\DMIS\"+_cNomeArq
		If !File(cArq)
			Exit
		Endif
	Enddo
	
	nHdl7 := fCreate(cArq)
	xFim  := CHR(13)+CHR(10)                                // Caracter(es) para final de linha
	If nHdl7 == -1
		MsgAlert("O arquivo de nome "+cArq+" nao pode ser executado! Verifique os parametros.","Atencao!")
		Return
	Endif
	
	DbSelectArea("SC5")
	ProcRegua(LastRec())
	
	_aAreaSC5 := GetArea()
	DbSelectArea("SC5")
	DbSetOrder(2)
	DbSeek(xFilial("SC5")+Dtos(ddatabase))
	Do While !Eof() .And. SC5->C5_FILIAL+DTOS(SC5->C5_EMISSAO) == xFilial("SC5")+Dtos(ddatabase)
		
		IncProc("Processando Pedido - "+SC5->C5_NUM)
		
		_cNumero := SC5->C5_NUM
      
      _aAreaSA1 := GetArea()
      DbSelectArea("SA1")
      DbSetOrder(1)
      If DbSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)
	      If SA1->A1_ENVDMIS == "N"
	         DbSelectArea("SC5")
	         DbSkip()
	         Loop
	      Endif
	   EndIf
      RestArea(_aAreaSA1)
		
		_aAreaSC6 := GetArea()
		DbSelectArea("SC6")
		DbSetOrder(1)
		DbSeek(xFilial("SC6")+_cNumero)
		Do While !Eof() .And. SC6->C6_FILIAL+SC6->C6_NUM == xFilial("SC6")+_cNumero
			
			If Empty(SC6->C6_NOTA)
				DbSelectArea("SC6")
				DbSkip()
				Loop
			Endif
			
			If AllTrim(SC6->C6_PRODUTO) >= "9999"
				DbSelectArea("SC6")
				DbSkip()
				Loop
			Endif

			If SC6->C6_LOCAL <> "01"
				DbSelectArea("SC6")
				DbSkip()
				Loop
			Endif

         _aAreaSB1 := GetArea()
         DbSelectArea("SB1")
         DbSetOrder(1)
         DbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
         If SB1->B1_ENVDMIS == "N"
            DbSelectArea("SC6")
            DbSkip()
            Loop
         Endif
			RestArea(_aAreaSB1)
			
			_aAreaSD2 := GetArea()
			DbSelectArea("SD2")
			DbSetOrder(3)
			If DbSeek(xFilial("SD2")+SC6->C6_NOTA+SC6->C6_SERIE+SC6->C6_CLI+SC6->C6_LOJA+SC6->C6_PRODUTO+SC6->C6_ITEM)
				_cTipoReg := "10"                                    //  S Tipo do Registro
				_cCodPais := "BR"+Space(13)                          //  S Código do país
				_cCompOpe := "ICBR"+Space(11)                        //  S Companhia operativa
				_cCodDist := "0010008550     "                       //  S Codigo do distribuidor
				_cLojDist := "000000000000000"                       //  N Loja do distribuidor
				_cCodClie := Left(SD2->D2_CLIENTE+Space(15),15)      //  S Codigo clie. no sist. distribr.
				_cCodprod := StrZero(Val(SD2->D2_COD),15)            //  S Codigo SKU do produto
				_cCodMvto := "1"                                     //  S Codigo do Movto 1-Entregue,2-Anulado,3-Entrado,4-Retornado
				_cDesMvto := Left("ENTREGUE"+Space(10),10)           //  S Descricao do Movto
				_cCdMtAnu := "NA"                                    //  S Motivo que foi cancelado o pedido
				_cDsMtAnu := Left("N/A"+Space(30),30)                //  S Descricao do motivo
				_cValMerc := StrZero(SD2->D2_TOTAL*100 ,20,0)        //  S Valor da mercadoria
				_cValDesc := StrZero(SD2->D2_DESCON*100,20,0)        //  S Valor desconto sobre vendas
				_cValIpi  := StrZero(SD2->D2_VALIPI*100,20,0)        //  S Valor Ipi sobre venda produto
				_cValCof  := StrZero(SD2->D2_VALIMP5*100,20,0)       //  S Valor Cofins sobre venda produto
				_cValPis  := StrZero(SD2->D2_VALIMP6*100,20,0)       //  S Valor Pis sobre venda produto
				_cValIcm  := StrZero(SD2->D2_VALICM*100,20,0)        //  S Valor Icms sobre venda produto
				_cValSubs := StrZero(SD2->D2_ICMSRET*100,20,0)       //  S Valor Icms substituição (nao tem)
				_cQtdCaix := StrZero((SD2->D2_QUANT / SB1->B1_DCONV)*100,20,0)         //  S Quantidade Produto Vendido CXS
				_cVolLitr := StrZero(SD2->D2_QTSEGUM*100,20,0)       //  S Volume vendido em Litros
				_cQtdpedi := StrZero(1 , 20)                         //  S Quantidade de pedidos
   	 	   _cDataIni := Dtos(FirstDay(ddatabase))               //  S Data Inicial Informacoes
		      _cDataFin := Dtos(LastDay(ddatabase))                //  S Data Final Informacoes
				
				cLin := _cTipoReg + _cCodPais + _cCompOpe + _cCodDist + _cLojDist + _cCodClie + _cCodprod
				cLin += _cCodMvto + _cDesMvto + _cCdMtAnu + _cDsMtAnu + _cValMerc + _cValDesc + _cValIpi
				cLin += _cValCof  + _cValPis  + _cValIcm  + _cValSubs + _cQtdCaix + _cVolLitr + _cQtdpedi
				cLin += _cDataIni + _cDataFin + xFim
				
				If fWrite(nHdl7,cLin,Len(cLin)) != Len(cLin)
					If !MsgAlert("Ocorreu um erro na gravacao do arquivo "+cArq+".   Continua?","Atencao!")
						Exit
					Endif
				Endif
			Endif
			RestArea(_aAreaSD2)
			
			DbSelectArea("SC6")
			DbSkip()
		Enddo
		RestArea(_aAreaSC6)
		
		DbSelectArea("SC5")
		DbSkip()
	Enddo
	RestArea(_aAreaSC5)
	
	fClose(nHdl7)
Endif

MsgInfo("Geração de Arquivo Finalizada com Sucesso")

Return

//FUNCAO PARA APRESENTAR TELA COM OS DADOS DE VENDAS E DEVOLUCOES
Static Function _aprData(nVal01,nVal02)
   
   // Variaveis Locais da Funcao
	Local nEdit1	 := nVal01
	Local nEdit2	 := nVal02
	Local oEdit1
	Local oEdit2
	
	// Variaveis Private da Funcao
	Private _oDlg
	
	// Variaveis que definem a Acao do Formulario
	Private VISUAL := .F.                        
	Private INCLUI := .F.                        
	Private ALTERA := .F.                        
	Private DELETA := .F.
   
   DEFINE MSDIALOG _oDlg TITLE "Total DMIS" FROM 242,296 TO 366,615 PIXEL
	@ 014,013 Say "Litragem Vendida na Data -->"    Size 071,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 026,013 Say "Litragem Devolvida na Data --> " Size 077,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 012,092 MsGet oEdit1 Var nEdit1 Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 026,092 MsGet oEdit2 Var nEdit2 Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 048,115 Button "Fechar"         Size 037,012 PIXEL OF _oDlg Action( _oDlg:End())
	ACTIVATE MSDIALOG _oDlg CENTERED
	
	Close(oDlg1)
   
Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg()
   local _aArea  := GetArea()
   local _aRegs  := {}
   local _aHelps := {}
   local _i      := 0
   local _j      := 0

   _aRegs = {}
	//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3     GRPSXG
	AADD(_aRegs,{cPerg, "01", "Ano/Mes Estimativas          ?", "",    "",    "mv_ch1", "C", 06, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
   AADD(_aRegs,{cPerg, "02", "Gera Arqs. Mensais           ?", "",    "",    "mv_ch2", "N", 01, 0,  0,     "C", "",   "mv_par02", "Sim",        "",           "",           "",   "",   "Nao",        "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})

	DbSelectArea ("SX1")
   DbSetOrder (1)
   For _i := 1 to Len (_aRegs)
      If ! DbSeek (cPerg + _aRegs [_i, 2])
         RecLock ("SX1", .T.)
      else
         RecLock ("SX1", .F.)
      endif
      For _j := 1 to FCount ()

         // Campos CNT nao sao gravados para preservar conteudo anterior.
         If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
            FieldPut (_j, _aRegs [_i, _j])
         Endif
      Next
      MsUnlock ()

   Next

   // Deleta do SX1 as perguntas que nao constam em _aRegs
   DbSeek (cPerg, .T.)
   do while ! eof () .and. x1_grupo == cPerg
      if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
         reclock ("SX1", .F.)
         dbdelete ()
         msunlock ()
      endif
      dbskip ()
   enddo
   
   RestArea(_aArea)
Return
