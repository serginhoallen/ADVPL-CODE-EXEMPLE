//#Include "FIVEWIN.Ch"
#Include "LOJR190.CH"
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤фo	 Ё LOJR190	Ё Autor Ё Adriano Sacomani 	  Ё Data Ё 08.10.98 Ё  ╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤фo Ё Relacao de cheques devolvidos 							  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe	 Ё LOJR190(void)															  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso		 Ё Generico 																  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
user Function LOJR190()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Variaveis 														  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL CbTxt
LOCAL CbCont,cabec1,cabec2,cabec3,wnrel
LOCAL nOrdem
//LOCAL limite := 132
LOCAL titulo := "Cheques Devolvidos por vendedor"
LOCAL cDesc1 := STR0001 //"Este programa tem a fun┤└o de emitir a relacao dos cheques devolvidos."
LOCAL cDesc2 := ""
LOCAL cDesc3 := ""
LOCAL cString:= "SEF"
LOCAL nReg		:=0

PRIVATE tamanho:= "G"
PRIVATE aReturn := {STR0004, 1,STR0005, 2, 2, 1, "",1 }  // "Zebrado" "Administracao"
PRIVATE nomeprog:="LOJR190"
PRIVATE aLinha  := { },nLastKey := 0
//PRIVATE cPerg	 :="LJR190"    // Perguntas padrao 
PRIVATE cPerg	 :="ML_190"    // Perguntas criadas


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica as perguntas selecionadas 								  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
pergunte("ML_190",.F.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para parametros								  Ё
//Ё mv_par01			  // Do Cliente									  Ё
//Ё mv_par02			  // Ate o Cliente								  Ё 
//Ё mv_par03			  // Do Banco										  Ё
//Ё mv_par04			  // Ate o Banco									  Ё 
//Ё mv_par05			  // Do Titulo 									  Ё 
//Ё mv_par06			  // Ate o Titulo 								  Ё 
//Ё mv_par07			  // Da Alinea1									  Ё 
//Ё mv_par08			  // Ate Alinea1									  Ё
//Ё mv_par09			  // Da Dt. Alinea1								  Ё
//Ё mv_par10			  // Ate a Dt. Alinea1							  Ё
//Ё mv_par11			  // Da Alinea2									  Ё
//Ё mv_par12			  // Ate Alinea2									  Ё
//Ё mv_par13			  // Da Dt. Alinea2								  Ё
//Ё mv_par14			  // Ate a Dt. Alinea2							  Ё
//Ё mv_par15			  // Da Dt. Reapresent. 						  Ё
//Ё mv_par16			  // Ate Dt. Reapresent.						  Ё 
//Ё mv_par17			  // Vendedor de        						  Ё
//Ё mv_par18			  // Vendedor ate         			  Ё 
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta o Cabecalho de acordo com o tipo de emissao 			  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Cabec1 := STR0003 //" Banco     Agencia     Conta    Nro.Cheque  Titulo\Parcela   Cliente\Loja                               Telefone      Alinea1    Data    Reapresentado   Alinea2    Data    Historico"
Cabec2 := " "
wnrel  :="LOJR190"            
	
wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,tamanho,"",.F.)

If nLastKey==27
	Set Filter to
	Return
Endif

SetDefault(aReturn,cString,.F.)

If nLastKey==27
	Set Filter to
	Return
Endif

RptStatus({|lEnd| C001Imp(@lEnd,wnRel,cString)},Titulo)

Return 

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 Ё C001		Ё Autor Ё Adriano Sacomani 	  Ё Data Ё 08.10.98 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Chamada do Relatorio - Cheques Devolvidos 				  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso		 Ё LOJR190																	  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function C001Imp(lEnd,WnRel,cString)

STATIC aTamSXG //Recebe tamanho do Codigo do Cliente do SXG

LOCAL CbTxt
LOCAL CbCont,cabec1,cabec2,cabec3
LOCAL nOrdem
//LOCAL tamanho:= "M"
LOCAL limite := 220
LOCAL titulo := STR0002 //"Cheques Devolvidos "
LOCAL cDesc1 := STR0001 // "Este programa tem a fun┤└o de emitir a relacao dos cheques devolvidos."
LOCAL cDesc2 := ""
LOCAL cDesc3 := ""
Local cCliente :=""
Local nTotal	:=0
Local nAux:=0
Local cChave

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta o Cabecalho de acordo com o tipo de emissao 			  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Cabec1 := STR0006 //" Banco   Agencia  Conta       Nro.Cheque      Titulo\Parcela   Cliente\Loja                               Telefone       Alinea1    Data      Reapresentado   Alinea2      Data            Valor        Historico"
Cabec2 := " "


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Gera arquivo de trabalho                           			  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCampos := {}
aTam:=TamSx3("EF_BANCO")
AADD(aCampos, {"EF_BANCO", "C", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_AGENCIA")
AADD(aCampos, {"EF_AGENCIA", "C", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_CONTA")
AADD(aCampos, {"EF_CONTA", "C", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_NUM")
AADD(aCampos, {"EF_NUM", "C", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_TITULO")
AADD(aCampos, {"EF_TITULO", "C", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_PARCELA")
AADD(aCampos, {"EF_PARCELA", "C", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_TEL")
AADD(aCampos, {"EF_TEL", "C", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_ALINEA1")
AADD(aCampos, {"EF_ALINEA1", "C", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_DTALIN1")
AADD(aCampos, {"EF_DTALIN1", "D", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_DTREPRE")
AADD(aCampos, {"EF_DTREPRE", "D", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_ALINEA2")
AADD(aCampos, {"EF_ALINEA2", "C", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_DTALIN2")
AADD(aCampos, {"EF_DTALIN2", "D", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_VALOR")
AADD(aCampos, {"EF_VALOR", "N", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_HISTD")
AADD(aCampos, {"EF_HISTD", "C", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_CLIENTE")
AADD(aCampos, {"EF_CLIENTE", "C", aTam[1], aTam[2]} )
aTam:=TamSx3("EF_LOJACLI")
AADD(aCampos, {"EF_LOJACLI", "C", aTam[1], aTam[2]} )
aTam:=TamSx3("E1_VEND1")
AADD(aCampos, {"EF_VEND1", "C", aTam[1], aTam[2]} )

cArqTra := CriaTrab(aCampos)
dbusearea( .T. ,, cArqtra, cArqtra, .T. , .F. )
cArqTra1:=Substr(cArqTra,1,7) + "1"

dbselectarea(cArqtra)
index on EF_VEND1 to &cArqtra1

dbSelectArea("SEF")
Set Softseek On
dbSeek(xFilial("SEF")+(mv_par03)) //Banco
Set Softseek off
	
While (!Eof()) .and. ((EF_Filial+EF_BANCO >= xFilial("EF")+mv_par03) .and. (EF_Filial+EF_BANCO <= xFilial("SEF")+mv_par04))                   
	//IncRegua()				

	// Verifica se houve devolucao. A Alinea 1 preenchida configura a devolucao
	If EMPTY(SEF->EF_ALINEA1)
		dbSkip()
		Loop
	Endif
			
	If lEnd
		@Prow()+1,001 Psay STR0007 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verificando titulo													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If EF_TITULO < MV_PAR05 .or. EF_TITULO > MV_PAR06
		dbSkip()
		Loop
	Endif 	
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verificando Alinea1 												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If EF_ALINEA1 < MV_PAR07 .or. EF_ALINEA1 > MV_PAR08
		dbSkip()
		Loop
	Endif 	

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verificando DATA Alinea1											 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If EF_DTALIN1 < MV_PAR09 .or. EF_DTALIN1 > MV_PAR10
		dbSkip()
		Loop
	Endif 	

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verificando Alinea2 												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If EF_ALINEA2 < MV_PAR11 .or. EF_ALINEA2 > MV_PAR12
		dbSkip()
		Loop
	Endif 	

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verificando DATA Alinea2											 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If EF_DTALIN2 <> Ctod("  /  /  ") .and. ( EF_DTALIN2 < MV_PAR13 .or. EF_DTALIN2 > MV_PAR14)
		dbSkip()
		Loop
	Endif 	
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verificando DATA Reapresentacao 								 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If EF_DTREPRE <> Ctod("  /  /  ") .AND. (EF_DTREPRE < MV_PAR15 .or. EF_DTREPRE > MV_PAR16)
		dbSkip()
		Loop
	Endif 	


	//Buscando a Cliente
	dbSelectArea("SF2")
	dbSetOrder(1)
	If dbSeek(xFilial("SF2")+SEF->EF_TITULO+SEF->EF_SERIE)
		IF SF2->F2_CLIENTE < MV_PAR01 .OR. SF2->F2_CLIENTE > MV_PAR02
			  dbSelectArea("SEF")
			  dbSkip()
			  Loop
		Endif
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA)
	Else
		//Busca quando cheque via Financeiro
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial("SA1")+SEF->EF_CLIENTE+SEF->EF_LOJACLI)
		If SA1->A1_COD < mv_par01 .or. SA1->A1_COD > mv_par02
		  dbSelectArea("SEF")
		  dbSkip()
		  Loop
		Endif		
	Endif

	dbSelectArea("SE1")
	dbSetOrder(1)
	dbSeek(xFilial("SE1")+"1  "+SEF->EF_TITULO+SEF->EF_PARCELA)

    IF SE1->E1_VEND1 < MV_PAR17 .OR. SE1->E1_VEND1 > MV_PAR18
       dbselectarea("SEF")
       dbSkip()
	   Loop
    ENDIF   

	dbSelectArea("SEF")
    dbselectarea(cArqtra)
    RecLock(cArqtra , .T. )
	EF_BANCO	:= SEF->EF_BANCO
	EF_AGENCIA  := SEF->EF_AGENCIA
	EF_CONTA    := SEF->EF_CONTA
	EF_NUM      := SEF->EF_NUM
	EF_TITULO   := SEF->EF_TITULO
	EF_PARCELA  := SEF->EF_PARCELA
    EF_CLIENTE  := SEF->EF_CLIENTE
    EF_LOJACLI  := SEF->EF_LOJACLI
    EF_TEL      := SEF->EF_TEL
    EF_ALINEA1  := SEF->EF_ALINEA1 
    EF_DTALIN1  := SEF->EF_DTALIN1 
    EF_DTREPRE  := SEF->EF_DTREPRE 
    EF_ALINEA2  := SEF->EF_ALINEA2 
    EF_DTALIN2  := SEF->EF_DTALIN2 
    EF_VALOR    := SEF->EF_VALOR 
    EF_HISTD    := SEF->EF_HISTD 											  
    EF_VEND1    := SE1->E1_VEND1
    MsUnlock()

	cChave := SEF->(EF_BANCO+EF_AGENCIA+EF_CONTA+EF_NUM)
	While SEF->(!Eof()) 							.And.;
					SEF->EF_FILIAL == xFilial("SEF")	.And.;
					SEF->(EF_BANCO+EF_AGENCIA+EF_CONTA+EF_NUM) == cChave
    	dbSelectArea("SEF")
		dbSkip()
	End	

End    


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para Impressao do Cabecalho e Rodape	  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cbtxt 	:= SPACE(10)
cbcont	:= 0
Li 		:= 80
m_pag 	:= 1
_qVend  := "######"

DbSelectArea(cArqTra)
dbgotop()	
do While ! Eof()  

	If lEnd
		@Prow()+1,001 Psay STR0007 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Impressao do Cabecalho.											 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

    _xVend   := EF_VEND1
    cCliente := EF_CLIENTE
    cLojacli := EF_LOJACLI
    _cNomcli := ""
    dbselectarea("SA1")
    dbsetorder(1)
    if dbseek(xFilial("SA1") + cCliente)
       _cNomCli := SA1->A1_NOME
    endif

    if _qVend <> _xVend
       cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15)
       dbselectarea("SA3")
       dbsetorder(1)
       if dbseek(xFilial("SA3") + _xVend )
          @ li, 000 PSAY "Vendedor: "+_xVend + " - "+SA3->A3_NOME
          li++ 
          li++
          _qVend := _xVend
       endif   
    endif
       
    dbselectarea(cArqtra)
	@ Li,001 PSay EF_BANCO	    Picture  "999"
	@ Li,009 PSay EF_AGENCIA    Picture  "@!"
	@ Li,018 PSay EF_CONTA	    Picture  "@!" 
	@ Li,030 PSay EF_NUM 	    Picture  "@!"
	@ Li,048 PSay EF_TITULO+"-"+EF_PARCELA     Picture "@!"
	@ Li,063 PSay cCliente+"-"+cLojaCli+" " +substr(_cNomcli,1,30)
	@ Li,106 Psay EF_TEL 												  
	@ Li,123 PSay EF_ALINEA1    Picture "!!"                     
	@ Li,130 PSay EF_DTALIN1											  
	@ Li,143 PSay EF_DTREPRE											  
	@ Li,160 PSay EF_ALINEA2    Picture "!!"                      
	@ Li,168 PSay EF_DTALIN2												
	@ Li,182 PSay EF_VALOR	    Picture tm ( SEF->EF_VALOR, 14 )	
	@ Li,200 PSay Substr(EF_HISTD,1,20) 	Picture "@!"         
	nTotal+=EF_VALOR
	li++
	
	dbselectarea(cArqTra)
    dbSkip()

End

roda(cbcont,cbtxt,tamanho)
dbSelectArea("SEF")
Set Filter To

Set Device To Screen
If aReturn[5] = 1
  Set Printer TO 
  dbcommitAll()
  ourspool(wnrel)
EndIf

MS_FLUSH()

dbselectarea(cArqTra)
dbclosearea()
cDelArq:=cArqtra+".DBF"
FERASE(cDelArq)
cDelArq:=Substr(cArqtra,1,7)+"*"+OrdBagExt()
FERASE(cDelArq)


Return .T.