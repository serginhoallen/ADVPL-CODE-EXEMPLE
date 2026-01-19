#INCLUDE "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TesGaia   ³ Autor ³ Ricardo Mansano       ³ Data ³24/09/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Fabr.Tradicional ³Contato ³ mansano@microsiga.com.br       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function TesGaia2()
// Variaveis Locais da Funcao
//Local cGet1	 := Space(15)
//Local cGet2	 := 0.00 //Space(25)
//Local oGet1
//Local oGet2

// Variaveis da Funcao de Controle e GertArea/RestArea
Local _aArea   		:= {}
Local _aAlias  		:= {}
// Variaveis Private da Funcao
Private oDlg				// Dialog Principal
// Variaveis que definem a Acao do Formulario
Private VISUAL := .F.
Private INCLUI := .F.
Private ALTERA := .F.
Private DELETA := .F.
Private aHead  := {}               // Array a ser tratado internamente na MsNewGetDados como aHeader
Private aCol   := {}               // Array a ser tratado internamente na MsNewGetDados como aCols

PRIVATE cCusMed  := GetMv("MV_CUSMED") 
PRIVATE aRegSD3  := {}

Private cGet1	 := Space(15)
private cGet2	 := 0.00 //Space(25)
Private cArmazem :=""
Private oGet1
Private oGet2
Private oGet3
Private oGet4

Private dGet3	 := DDATABASE
//Private dGet4	 := DDATABASE
// Privates das NewGetDados
Private oGetDados1

DEFINE MSDIALOG oDlg TITLE "IPS/PCP - Desmontagem Automática" FROM C(178),C(181) TO C(548),C(896) PIXEL

// Defina aqui a chamada dos Aliases para o GetArea
CtrlArea(1,@_aArea,@_aAlias,{"SA1","SA2"}) // GetArea
 
	// Cria as Groups do Sistema
    @ C(019),C(126) TO C(045),C(325) LABEL "" PIXEL OF oDlg
	// BOX PARA COLETA
	@ C(022),C(059) MsGet oGet1 Var cGet1 F3 "SB1" Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(024),C(025) Say "Produto" Size C(020),C(008) COLOR CLR_BLACK PIXEL OF oDlg 

	@ C(023),C(129) Say "Descrição:" Size C(029),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(023),C(157) Say POSICIONE("SB1",1,XFILIAL("SB1")+cGet1,"B1_DESC") Size C(163),C(008) COLOR CLR_BLACK PIXEL OF oDlg 

	@ C(035),C(129) Say "Armazém:" Size C(029),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(035),C(157) Say POSICIONE("SB1",1,XFILIAL("SB1")+cGet1,"B1_LOCPAD") Size C(163),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	cArmazem := POSICIONE("SB1",1,XFILIAL("SB1")+cGet1,"B1_LOCPAD")
	
	
	@ C(035),C(059) MsGet oGet2 Var cGet2 Size C(060),C(009) COLOR CLR_BLACK Picture "@E 99,999,999.99" PIXEL OF oDlg
	@ C(036),C(024) Say "Quantidade" Size C(031),C(008) COLOR CLR_BLACK PIXEL OF oDlg

	@ C(048),C(059) MsGet oGet3 Var dGet3 Size C(060),C(009) COLOR CLR_BLACK Picture "@D"  PIXEL OF oDlg
	@ C(049),C(025) Say "Data" Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlg




 /*
	// Cria Componentes Padroes do Sistema
	@ C(009),C(052) MsGet oGet1 Var cGet1 F3 "SC2P" Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg
	@ C(010),C(009) Say "Produto:" Size C(039),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(010),C(117) Say cGet1 Size C(049),C(011) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(010),C(175) Say POSICIONE("SB1",1,XFILIAL("SB1")+cGET1,"B1_DESC") Size C(142),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(025),C(048) MsGet oGet2 Var cGet2 Size C(060),C(009) COLOR CLR_BLACK Picture "@E 9,999,999,999.99" PIXEL OF oDlg
	@ C(026),C(008) Say "Quantidade:" Size C(032),C(007) COLOR CLR_BLACK PIXEL OF oDlg
	//@ C(027),C(122) Say POSICIONE("SB1",1,XFILIAL("SB1")+cGET1,"B1_CC")+" - "+;
	//                    POSICIONE("CTT",1,XFILIAL("CTT")+;
	//                    (POSICIONE("SB1",1,XFILIAL("SB1")+cGET1,"B1_CC")),"CTT_DESC01") Size C(173),C(008) COLOR CLR_BLACK PIXEL OF oDlg
    @ C(027),C(122) Say "C.CUSTO:"+SC2->C2_CC+" - "+POSICIONE("CTT",1,XFILIAL("CTT")+SC2->C2_CC,"CTT_DESC01")Size C(173),C(008) COLOR CLR_BLACK PIXEL OF oDlg

	//@ C(045),C(006) Say "Previsão Ini:" Size C(034),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	//@ C(045),C(039) MsGet oGet3 Var dGet3 Size C(060),C(009) COLOR CLR_BLACK Picture "@D 99/99/99" PIXEL OF oDlg
	//@ C(045),C(105) Say "Entrega:" Size C(022),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	//@ C(045),C(129) MsGet oGet4 Var dGet4 Size C(060),C(009) COLOR CLR_BLACK Picture "@D 99/99/99" PIXEL OF oDlg

    @ C(045),C(006) Say "Data:" Size C(034),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(045),C(039) MsGet oGet3 Var dGet3 Size C(060),C(009) COLOR CLR_BLACK Picture "@D 99/99/99" PIXEL OF oDlg

	//@ C(045),C(105) Say "Número do Doc.:" Size C(022),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	//@ C(045),C(129) MsGet oGet4 Var dGet4 Size C(060),C(009) COLOR CLR_BLACK Picture "@!" PIXEL OF oDlg

 */
	@ C(157),C(084) Button " Gravar " Size C(037),C(012) PIXEL OF oDlg ACTION(FGRAVAOP())
	@ C(157),C(191) Button "  Sair  " Size C(037),C(012) PIXEL OF oDlg Action ( oDlg:End() )

	// Cria ExecBlocks dos Componentes Padroes do Sistema

	oGet1:bValid     := {|| FVALIDASC2() }
    oGet2:bValid     := {|| U_FVALIDAQTD() }

	// Chamadas das GetDados do Sistema
	//fGetDados1()

CtrlArea(2,_aArea,_aAlias) // RestArea

ACTIVATE MSDIALOG oDlg CENTERED

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³fGetDados1()³ Autor ³ Ricardo Mansano           ³ Data ³24/09/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Montagem da GetDados                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ O Objeto oGetDados1 foi criado como Private no inicio do Fonte   ³±±
±±³           ³ desta forma voce podera trata-lo em qualquer parte do            ³±±
±±³           ³ seu programa:                                                    ³±±
±±³           ³                                                                  ³±±
±±³           ³ Para acessar o aCols desta MsNewGetDados: oGetDados1:aCols[nX,nY]³±±
±±³           ³ Para acessar o aHeader: oGetDados1:aHeader[nX,nY]                ³±±
±±³           ³ Para acessar o "n"    : oGetDados1:nAT                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fGetDados1()
// Variaveis deste Form
Local nX			:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis da MsNewGetDados()      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Vetor responsavel pela montagem da aHeader
//Local aCpoGDa       	:= {"NOUSER","Codigo","Descricao do Produt","Percentual","Qtd","Armazem"}
Local aCpoGDa      	:= {"ZFB_CODSEC","B1_DESC","ZFB_PERC","ZFB_QTD","ZFB_TANQUE","ZFB_CC"}
// Vetor com os campos que poderao ser alterados
Local aAlter       	:= {"ZFB_PERC","ZFB_QTD","ZFB_TANQUE","ZFB_CC"}
Local nSuperior    	:= C(066)           // Distancia entre a MsNewGetDados e o extremidade superior do objeto que a contem
Local nEsquerda    	:= C(005)           // Distancia entre a MsNewGetDados e o extremidade esquerda do objeto que a contem
Local nInferior    	:= C(126)           // Distancia entre a MsNewGetDados e o extremidade inferior do objeto que a contem
Local nDireita     	:= C(352)           // Distancia entre a MsNewGetDados e o extremidade direita  do objeto que a contem
// Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia
Local nOpc         	:= GD_INSERT+GD_DELETE+GD_UPDATE

//Local cTudoOk      	:= "AllwaysTrue"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)
Local cIniCpos     	:= ""               // Nome dos campos do tipo caracter que utilizarao incremento automatico.
                                         // Este parametro deve ser no formato "+<nome do primeiro campo>+<nome do
                                         // segundo campo>+..."
Local nFreeze      	:= 000              // Campos estaticos na GetDados.
Local nMax         	:= 999              // Numero maximo de linhas permitidas. Valor padrao 99
//Local cFieldOk     	:= FVALIDAQTD()      //"AllwaysTrue"    // Funcao executada na validacao do campo
Local cSuperDel    	:= ""              // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
Local cDelOk       	:= "AllwaysTrue"   // Funcao executada para validar a exclusao de uma linha do aCols
// Objeto no qual a MsNewGetDados sera criada
Local oWnd         	:= oDlg
Public  cFieldOk   	:= "U_FVALQTD"
PubliC  cTudoOk    := "AllwaysTrue"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)
Public  cLinOk     	:= "AllwaysTrue"    // Funcao executada para validar o contexto da linha atual do aCols

Public lF3         :=.T.
// Carrega aHead
DbSelectArea("SX3")
SX3->(DbSetOrder(2)) // Campo
For nX := 1 to Len(aCpoGDa)
	If SX3->(DbSeek(aCpoGDa[nX]))
		Aadd(aHead,{ AllTrim(X3Titulo()),;
			SX3->X3_CAMPO	,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_F3 		,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX	,;
			SX3->X3_RELACAO})
	Endif
Next nX
// Carregue aqui a Montagem da sua aCol
aAux := {}
For nX := 1 to Len(aCpoGDa)
	If DbSeek(aCpoGDa[nX])
		Aadd(aAux,CriaVar(SX3->X3_CAMPO))
	Endif
Next nX        

BEGINSQL ALIAS "TRB1"
SELECT ZFB_CODPRI,ZFB_CODSEC,ZFB_QTD,ZFB_PERC,ZFB_TANQUE,ZFB_CC FROM %table:ZFB% ZFB
WHERE
ZFB_FILIAL=%xfilial:ZFB% AND
ZFB_CODPRI=%exp:cGet1% AND
ZFB.D_E_L_E_T_ <>'*'      
ENDSQL
//ZFB_CODPRI=%exp:cGet1% AND

TCSetField("TRB1",'ZFB_QTD','N',13,2)
TCSetField("TRB1",'ZFB_PERC','N',13,2)



 
DBSELECTAREA("TRB1")
DBGOTOP()
DO WHILE !EOF()

CODIGO:=TRB1->ZFB_CODSEC
DESCRICAO:=POSICIONE("SB1",1,XFILIAL("SB1")+TRB1->ZFB_CODSEC,"B1_DESC")
PERC:=TRB1->ZFB_PERC           
QTD:=TRB1->ZFB_QTD
LOCPAD   :=TRB1->ZFB_TANQUE   //POSICIONE("SB1",1,XFILIAL("SB1")+TRB1->ZFB_CODSEC,"B1_LOCPAD")                
CC		:= TRB1->ZFB_CC
//{"NOUSER",B1_COD,B1_DESC,ZFA_PERC,ZFA_QTD,B1_LOCPAD}
aAUX:={CODIGO,DESCRICAO,PERC,QTD,LOCPAD,CC,"ZZ1"}


Aadd(aAux,.F.)
Aadd(aCol,aAux)
TRB1->(DBSKIP())
ENDDO           
                

DBCLOSEAREA("TRB1")

/*
FUNCOES PARA AUXILIO NO USO DA NEWGETDADOS
PARA MAIORES DETALHES ESTUDE AS FUNCOES AO FIM DESTE FONTE
==========================================================

// Retorna numero da coluna onde se encontra o Campo na NewGetDados
Ex: NwFieldPos(oGet1,"A1_COD")

// Retorna Valor da Celula da NewGetDados
// OBS: Se nLinha estiver vazia ele acatara o oGet1:nAt(Linha Atual) da NewGetDados
Ex: NwFieldGet(oGet1,"A1_COD",nLinha)

// Alimenta novo Valor na Celula da NewGetDados
// OBS: Se nLinha estiver vazia ele acatara o oGet1:nAt(Linha Atual) da NewGetDados
Ex: NwFieldPut(oGet1,"A1_COD",nLinha,"Novo Valor")

// Verifica se a linha da NewGetDados esta Deletada.
// OBS: Se nLinha estiver vazia ele acatara o oGet1:nAt(Linha Atual) da NewGetDados
Ex: NwDeleted (oGet1,nLinha)
*/

oGetDados1:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOpc,cLinOk,cTudoOk,cIniCpos,;
                             aAlter,nFreeze,nMax,cFieldOk,cSuperDel,cDelOk,oWnd,aHead,aCol)
                    
//oGetDados1:oBrowse:bLClicked 	:= {|| fVALQTD()}
//oGetDados1:oBrowse:bEditCol	:= {|| u_fVALQTD() }

// Cria ExecBlocks da GetDados
oGetDados1:Refresh()

Return Nil

Static Function FVALIDASC2
///Busca no sc2 se existe esta OP
///
//ALERT("VALIDA ENTRADA AQUI") 
fGetDados1()
Return                 


useR Function FVALIDAQTD             

//pega o fGetDados1 e ajusta percentuais e valores...

nPosPerc := aScan(aHead,{|x| AllTrim(Upper(x[2]))=="ZFB_PERC"})
nPosVal  := aScan(aHead,{|x| AllTrim(Upper(x[2]))=="ZFB_QTD"}) 

oGetDados1:Refresh()

//primeiro varre o acol, para ver se a soma de
//percentuais = 100


For nacol:=1 to Len(acol)
    

	aCol[nAcol,nPosVal ] := ( aCol[nAcol,nPosPerc] *  cGet2 )   

    //nvalor:=(cGet2*NwFieldGet(oGetDados1,"ZFB_PERC",nacol))/100 //aCol[nacol][3])/100
   // NwFieldPut(oGetDados1,"ZFB_QTD",nacol,nvalor)
   
   
next 

/*
if nPerc > 100
   ALERT("MAIOR QUE 100"+str(nperc))
ElseIf nPerc<100
   ALERT("MENOR QUE 100"+str(nperc))
EndIf      
*/

    //oGetDados1:Refresh()
    oGetDados1:oBrowse:Refresh()
Return .T.




useR Function FVALQTD                       

//pega o fGetDados1 e ajusta percentuais e valores...

oGetDados1:Refresh()
CCAMPO:=READVAR()
//primeiro varre o acol, para ver se a soma de
//percentuais = 100

//////////////////PARA PERCENTUAL

IF "ZFB_PERC"$READVAR()  //NwFieldPos(oGetDados1,"ZFB_PERC")=3
	nPerc:=0
	
	For nacol:=1 to Len(acol)
		
		
		IF oGETDADOS1:NAT == NACOL   //M->ZFB_PERC<>aCol[nacol][3]
			//nPerc:=nPerc+M->ZFB_PERC
			nvalor:=(cGet2*M->ZFB_PERC)/100
		ELSE
			//nPerc:=nPerc+aCol[nacol][3]
			nvalor:=(cGet2*NwFieldGet(oGetDados1,"ZFB_PERC",nacol))/100 //aCol[nacol][3])/100
		ENDIF
		
		NwFieldPut(oGetDados1,"ZFB_QTD",nacol,nvalor)
		
	next
	
	
ENDIF


/////////PARA QUANTIDADE


IF "ZFB_QTD"$READVAR()    //NwFieldPos(oGetDados1,"ZFB_QTD")=4
	nPerc:=0
	
	
	For nacol:=1 to Len(acol)
		IF oGETDADOS1:NAT == NACOL   //M->ZFB_PERC<>aCol[nacol][3]
			//nPerc:=nPerc+M->ZFB_PERC
			nValor:=(M->ZFB_QTD*100)/cGet2   //(cGet2*M->ZFB_QTD)/100
		ELSE
			//nPerc:=nPerc+aCol[nacol][3]
			nvalor:=(NwFieldGet(oGetDados1,"ZFB_QTD",nacol)*100)/cGet2   //(cGet2*NwFieldGet(oGetDados1,"ZFB_QTD",nacol))/100 //aCol[nacol][3])/100
		ENDIF
		
		NwFieldPut(oGetDados1,"ZFB_PERC",nacol,nvalor)
		
	next
	
ENDIF



///////////////////////
/*
if nPerc > 100
ALERT("MAIOR QUE 100 ->"+str(nperc))
ElseIf nPerc<100
ALERT("MENOR QUE 100 ->"+str(nperc))
EndIf
*/

oGetDados1:Refresh()


Return .T.    


STATIC FUNCTION FGRAVAOP()                           

IF(MSGYESNO("CONFIRMA GRAVAÇÃO DOS DADOS?"))

Private lMsErroAuto := .F.
Private lMsHelpAuto := .T. //direciona o help para arquivos de log
Private lRet        := .F.
Private nAcol       :=  0
Private nTotQtd     :=  0
Private nTotPer     :=  0

////PRIMEIRA REGRA:
////SE TOTAL QUANTIDADE DO ACOL[X][4] (ZFB_QTD) FOR DIFERENTE DE
////QUANTIDADE PRINCIPAL (cGET2) OU
////SE TOTAL PERCENTUAL DO ACOL[X][4]  (ZFB_PERC) FOR DIFERENTE  DE
////100%
////MOSTRA AVISO E NAO GRAVA NADA....

CTANQUE:=''

FOR  NACOL	:=1 TO LEN(ACOL)
     NTOTQTD:=NTOTQTD+NwFieldGet(oGetDados1,"ZFB_QTD",nacol)
     NTOTPER:=NTOTPER+NwFieldGet(oGetDados1,"ZFB_PERC",nacol)
    
    CTANQUE	:=NwFieldGet(oGetDados1,"ZFB_TANQUE",nacol)
    
    IF ALLTRIM(CTANQUE)=='' .or. CTANQUE==NIL 
       
       MsgStop("Na linha "+ALLTRIM(str(Nacol))+" Local/Tanque "+chr(13)+;
               "Esta em branco!!!")
               RETURN .T.
    ENDIF
    
    
NEXT

IF NTOTQTD<cGet2   
   	MsgStop("ATENCAO! Tot. Qtd. Informada: "+ALLTRIM(STR(NTOTQTD))+CHR(13)+;
   	        " e menor que total informado: "+ALLTRIM(STR(cGET2)) )  
   	RETURN .T.        
EndIf

IF NTOTPER<100   
   	MsgStop("ATENCAO! Tot. Perc. Informado: "+ALLTRIM(STR(NTOTPER))+CHR(13)+;
   	        " e menor que 100%" )  
   	RETURN .T.        
EndIf

/*
TESTE=.T.
IF TESTE==.T.
     RETURN .T.
ENDIF
*/

///////////////INICIO PROCESSO DE GRAVACAO///////////////////////
/////////////GRAVA OP DOS VINCULADOS/DESMONTAGEM
//////////////

Processa( {|| GRAVANDO() } )
ENDIF

RETURN .T.

STATIC FUNCTION GRAVANDO() 
Local aNOP	  := {}    
Local apon	  := {}
Local aDocs	  := {}
Local cQuery := ""
 	

PROCREGUA(len(acol))
IncProc("Processando Desmontagem! Aguarde")



Begin Transaction
   
  cQuery := "Select Max(D3_DOC) NMAX From " + RetSqlName("SD3") + " SD3 "
  cQuery += " Where D3_DOC like 'D%' " 
  cQuery := ChangeQuery(cQuery)	
  dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TBSD3",.F.,.T.) 
  cVerNum 	 := alltrim(TBSD3->NMAX)
  if cVerNum<>""
     cNumeroDoc := Soma1(cVerNum)
  else
  	 cNumeroDoc := "D00001"
  EndIf	          
                    
 
  
  	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+cGet1 )
	
	cD3Conta    	:= SB1->B1_CONTA
	cD3Grupo		:= SB1->B1_GRUPO
	cD3Tipo         := SB1->B1_TIPO
	cD3Um			:= SB1->B1_UM
	cD3Local		:= SB1->B1_LOCPAD
	                         
	cD3Doc          := cNumeroDoc
	
	dbSelectArea("SB2")
	dbSeek(xFilial("SB2")+cget1+cD3Local)
	// procura no SB2 ja com o local buscado no local padrao
	// do produto master.
	//nTotLocal_emb 	:= IIF(SB2->B2_QATU <= 0,0,SaldoSB2())
	nD3Custo1	:= SB2->B2_CM1
	
	//dbSelectArea("SC6")
	//If nNecessidade_emb <= nTotLocal_emb
		// Necessidade em picado for menor ou igual
		// ao disponivel
		//-----
		// Gera a re-montagem
		//
		// Pega o proximo numero sequencial

		cD3NumSeq := ProxNum()
		
		DbSelectArea("SD3")
		Reclock("SD3",.t.)
		// Grava a baixa do produto Picado
		D3_FILIAL	:= xfilial("SD3")
		D3_TM		:= "999"
		D3_COD		:= cget1
		D3_UM		:= cD3Um
		D3_QUANT	:= cget2
		D3_CF		:= "RE7"
		D3_CONTA	:= cD3Conta
		D3_LOCAL	:= cD3Local
		D3_DOC		:= cD3Doc
		D3_EMISSAO	:= dDataBase
		D3_GRUPO	:= cD3Grupo
		D3_CUSTO1	:= nD3Custo1 * cget2
		D3_NUMSEQ	:= cD3NumSeq
		D3_TIPO		:= cD3Tipo
		D3_USUARIO	:= Cusuario
		D3_CHAVE	:= "E0"
		D3_RATEIO	:= 0
		MSUnlock()
		
		If SB2->( !dbSeek( xFilial( 'SB2' ) + SD3->D3_COD + SD3->D3_LOCAL, .f. ) )
			
			SB2->( RecLock( 'SB2', .t. ) )
			SB2->B2_FILIAL := xFilial( 'SB2' )
			SB2->B2_COD    := SD3->D3_COD
			SB2->B2_LOCAL  := SD3->D3_LOCAL
		Else
			SB2->( RecLock( 'SB2', .f. ) )
		EndIf
		SB2->B2_QATU  -= SD3->D3_QUANT
		SB2->B2_VATU1 -= SD3->D3_CUSTO1
		SB2->B2_CM1   := SB2->B2_VATU1 / SB2->B2_QATU
		SB2->( MsUnlock() )








	For nVinc:=1 to Len(acol)

        //"ZFB_CODSEC","B1_DESC","ZFB_PERC","ZFB_QTD","ZFB_TANQUE"
		////GRAVA VINCULADOS
		////                   
		//cNum:='000'    ///SEQUENCIA DA OP, COMEÇA COM ZERO, POIS VAI SOMAR+1 A CADA LINHA
		//cNumeroOP:=GETSX8NUM("SC2","C2_NUM")
        //IncProc("Processando OP N.: "+cNumeroOP)

		//cNumeroDoc := Soma1(cNumeroDoc)
	  	//aADD(aDocs,cNumeroDoc)        
        IncProc("Processando DOC : " + cD3Doc ) 
    /*
		cCodOrig	:= cGet1
		cLocOrig    := cArmazem
		nQuant260   := aCol[nVinc][4]
		cDocto      := cNumeroDoc
		dEmis260    := dGet3
		nQuant260D  := aCol[nVinc][4]
		cNumLote    := ""
		cLoteDigi   := ""
		dDtValid    := ""
		cNumSerie   := ""
		cLoclzOrig  := ""
		cCodDest    := aCol[nVinc][1]
		cLocDest    := aCol[nVinc][5]
		cLocLzDest  := ""
	    nPotencia:=cLoteDigiD:=""		
      */
	  	dbSelectArea("SB1")
		dbSeek(xFilial("SB1")+aCol[nVinc][1] )
		
		cD3Conta    	:= SB1->B1_CONTA
		cD3Grupo		:= SB1->B1_GRUPO
		cD3Tipo         := SB1->B1_TIPO
		cD3Um			:= SB1->B1_UM
		cD3Local		:= SB1->B1_LOCPAD
	 
	
		dbSelectArea("SB2")
		dbSeek(xFilial("SB2")+aCol[nVinc][1]+aCol[nVinc][5])
		nD3Custo1	:= SB2->B2_CM1


 
         // Grava a entrada do produto master
				DbSelectArea("SD3")
				Reclock("SD3",.t.)
				D3_FILIAL	:= xfilial("SD3")
				D3_TM		:= "499"
				D3_COD		:= aCol[nVinc][1]
				D3_UM		:= cD3Um
				D3_QUANT	:= aCol[nVinc][4]
				D3_CF		:= "DE7"
				D3_CONTA	:= cD3Conta
				D3_LOCAL	:= aCol[nVinc][5]
				D3_DOC		:= cD3Doc
				D3_EMISSAO	:= dDataBase
				D3_GRUPO	:= cD3Grupo
				// alterado por Luciano Corrëa em 14/08/02
				//D3_CUSTO1	:= (nD3Custo1_mas * nNecessidade_mas) / (nNecessidade_mas * nQe_mas)
				D3_CUSTO1	:= nD3Custo1 * aCol[nVinc][4] //vnNecessidade_emb
				D3_NUMSEQ	:= cD3NumSeq
				D3_TIPO		:= cD3Tipo
				D3_USUARIO	:= Cusuario
				D3_CHAVE	:= "E9"
				D3_RATEIO	:= aCol[nVinc][3] //0 //100
				D3_CC   	:= aCol[nVinc][6] //centro de custo
				MSUnlock()
				
				// alterado por Luciano Corrëa em 14/08/02
				// Grava a Entrada das embalagens
				If SB2->( !dbSeek( xFilial( 'SB2' ) + SD3->D3_COD + SD3->D3_LOCAL, .f. ) )
					
					SB2->( RecLock( 'SB2', .t. ) )
					SB2->B2_FILIAL := xFilial( 'SB2' )
					SB2->B2_COD    := SD3->D3_COD
					SB2->B2_LOCAL  := SD3->D3_LOCAL
				Else
					SB2->( RecLock( 'SB2', .f. ) )
				EndIf
				SB2->B2_QATU  += SD3->D3_QUANT
				SB2->B2_VATU1 += SD3->D3_CUSTO1
				SB2->B2_CM1   := SB2->B2_VATU1 / SB2->B2_QATU
				SB2->( MsUnlock() )
				
 
 
 
 //a260Processa(cCodOrig,cLocOrig,nQuant260,cDocto,dEmis260,nQuant260D,cNumLote,cLoteDigi,dDtValid,cNumSerie,cLoclzOrig,cCodDest,cLocDest,cLocLzDest,.F.,NIL,NIL,"MATA260",NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL,nPotencia,cLoteDigiD)
 //a260Processa(SD3->D3_COD,SD3->D3_LOCAL,SD3->D3_QUANT,SD3->D3_DOC,SD3->D3_EMISSAO,SD3->D3_QTSEGUM,SD3->D3_NUMLOTE,SD3->D3_LOTECTL,SD3->D3_DTVALID,SD3->D3_NUMSERI,SD3->D3_LOCALIZ,cCodDest,cLocDest,cLocLzDest,.T.,nRecOrig,nRecDest,"MATA260")
Next



//If lMSErroAuto
//	DisarmTransaction()
//	RollBackSX8()
//	MsgStop("Nao foi gerada a Desmontagem. Verifique o erro que sera mostrado.")
//	Break
//endif

End Transaction

//If lMsErroAuto
//	MostraErro()
//	lRet := .f.
//Else             
//    cNOP:=''
//    FOR X:=1 TO LEN(ANOP)
 //      cNOP:=cNOP+ANOP[X]+" "+CHR(13)
  //  NEXT  
   
	        MsgStop("Desmontagem executada com sucesso!")
 	
//Endif
                      /*
FOR nI:=0 TO Len(aDocs)

    MsgStop("Código "+nI+" //Doc: "+aDocs[nI,1] )
                    
Next                */
 /////////////////////FIM DO PROCESSO DE GRAVACAO///////////////// 
/////VAMOS LIMPAR AS TELAS
////////////////////////////////////////////////////////////////
cGET1:=SPACE(15)
cGET2:=0.00
dGET3:=DDATABASE
dGET4:=DDATABASE
aCols:={}           
        //"ZFB_CODSEC","B1_DESC","ZFB_PERC","ZFB_QTD","ZFB_TANQUE"


//Aadd(aAux,.F.)
//Aadd(aCol,aAux)

 //oGetDados1:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOpc,cLinOk,cTudoOk,cIniCpos,;
                             //aAlter,nFreeze,nMax,cFieldOk,cSuperDel,cDelOk,oWnd,aHead,aCol)
fGetdados1()
oGetDados1:Refresh() 


/////////////////////////////////////////////////////////////////

RETURN .T.



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()   ³ Autores ³ Norbert/Ernani/Mansano ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolucao horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor
	If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
		nTam *= 0.8
	ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600
		nTam *= 1
	Else	// Resolucao 1024x768 e acima
		nTam *= 1.28
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para tema "Flat"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If "MP8" $ oApp:cVersion
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
			nTam *= 0.90
		EndIf
	EndIf
Return Int(nTam)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CtrlArea º Autor ³Ricardo Mansano     º Data ³ 18/05/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºLocacao   ³ Fab.Tradicional  ³Contato ³ mansano@microsiga.com.br       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Static Function auxiliar no GetArea e ResArea retornando   º±±
±±º          ³ o ponteiro nos Aliases descritos na chamada da Funcao.     º±±
±±º          ³ Exemplo:                                                   º±±
±±º          ³ Local _aArea  := {} // Array que contera o GetArea         º±±
±±º          ³ Local _aAlias := {} // Array que contera o                 º±±
±±º          ³                     // Alias(), IndexOrd(), Recno()        º±±
±±º          ³                                                            º±±
±±º          ³ // Chama a Funcao como GetArea                             º±±
±±º          ³ P_CtrlArea(1,@_aArea,@_aAlias,{"SL1","SL2","SL4"})         º±±
±±º          ³                                                            º±±
±±º          ³ // Chama a Funcao como RestArea                            º±±
±±º          ³ P_CtrlArea(2,_aArea,_aAlias)                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nTipo   = 1=GetArea / 2=RestArea                           º±±
±±º          ³ _aArea  = Array passado por referencia que contera GetArea º±±
±±º          ³ _aAlias = Array passado por referencia que contera         º±±
±±º          ³           {Alias(), IndexOrd(), Recno()}                   º±±
±±º          ³ _aArqs  = Array com Aliases que se deseja Salvar o GetArea º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAplicacao ³ Generica.                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CtrlArea(_nTipo,_aArea,_aAlias,_aArqs)
Local _nN
	// Tipo 1 = GetArea()
	If _nTipo == 1
		_aArea   := GetArea()
		For _nN  := 1 To Len(_aArqs)
			DbSelectArea(_aArqs[_nN])
			AAdd(_aAlias,{ Alias(), IndexOrd(), Recno()})
		Next
	// Tipo 2 = RestArea()
	Else
		For _nN := 1 To Len(_aAlias)
			DbSelectArea(_aAlias[_nN,1])
			DbSetOrder(_aAlias[_nN,2])
			DbGoto(_aAlias[_nN,3])
		Next
		RestArea(_aArea)
	Endif
Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ NwFieldPos ³ Autor ³ Ricardo Mansano       ³ Data ³06/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna numero da coluna onde se encontra o Campo na         ³±±
±±³           ³ NewGetDados                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ oObjeto := Objeto da NewGetDados                             ³±±
±±³           ³ cCampo  := Nome do Campo a ser localizado                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Numero da coluna localizada pelo aScan                       ³±±
±±³           ³ OBS: Se retornar Zero significa que nao localizou o Registro ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function NwFieldPos(oObjeto,cCampo)
Local nCol := aScan(oObjeto:aHeader,{|x| AllTrim(x[2]) == Upper(cCampo)})
Return(nCol)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ NwFieldGet ³ Autor ³ Ricardo Mansano       ³ Data ³06/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna Valor da Celula da NewGetDados                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ oObjeto := Objeto da NewGetDados                             ³±±
±±³           ³ cCampo  := Nome do Campo a ser localizado                    ³±±
±±³           ³ nLinha  := Linha da GetDados, caso o parametro nao seja      ³±±
±±³           ³            preenchido o Default sera o nAt da NewGetDados    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ xRet := O Valor da Celula independente de seu TYPE           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function NwFieldGet(oObjeto,cCampo,nLinha)
Local nCol := aScan(oObjeto:aHeader,{|x| AllTrim(x[2]) == Upper(cCampo)})
Local xRet
// Se nLinha nao for preenchida Retorna a Posicao de nAt do Objeto
Default nLinha := oObjeto:nAt
	xRet := oObjeto:aCols[nLinha,nCol]
Return(xRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ NwFieldPut ³ Autor ³ Ricardo Mansano       ³ Data ³06/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Alimenta novo Valor na Celula da NewGetDados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ oObjeto := Objeto da NewGetDados                             ³±±
±±³           ³ cCampo  := Nome do Campo a ser localizado                    ³±±
±±³           ³ nLinha  := Linha da GetDados, caso o parametro nao seja      ³±±
±±³           ³            preenchido o Default sera o nAt da NewGetDados    ³±±
±±³           ³ xNewValue := Valor a ser inputado na Celula.                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function NwFieldPut(oObjeto,cCampo,nLinha,xNewValue)
Local nCol := aScan(oObjeto:aHeader,{|x| AllTrim(x[2]) == Upper(cCampo)})
// Se nLinha nao for preenchida Retorna a Posicao de nAt do Objeto
Default nLinha := oObjeto:nAt
	// Alimenta Celula com novo Valor se este foi preenchido
	If !Empty(xNewValue)
		oObjeto:aCols[nLinha,nCol] := xNewValue
	Endif
Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ NwDeleted  ³ Autor ³ Ricardo Mansano       ³ Data ³06/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Verifica se a linha da NewGetDados esta Deletada.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ oObjeto := Objeto da NewGetDados                             ³±±
±±³           ³ nLinha  := Linha da GetDados, caso o parametro nao seja      ³±±
±±³           ³            preenchido o Default sera o nAt da NewGetDados    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ lRet := True = Linha Deletada / False = Nao Deletada         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function NwDeleted(oObjeto,nLinha)
Local nCol := Len(oObjeto:aCols[1])
Local lRet := .T.
// Se nLinha nao for preenchida Retorna a Posicao de nAt do Objeto
Default nLinha := oObjeto:nAt
	// Alimenta Celula com novo Valor
	lRet := oObjeto:aCols[nLinha,nCol]
Return(lRet)





user function lixo()

//////////////////////////////FOI GERADA AS OPS, AGORA GERA NO SD3 O APONTAMENTO////
PROCREGUA(len(ANOP))
IncProc("Apontando OPs! Aguarde")



Begin Transaction


For NAP=1 to len(ANOP)

/*
        AADD(APON,{cproduto,;                
                   clocal,;
                   nquant,;
                   dDataPri,;
                   dDataPrf}
*/                               

/*
//BAIXA AS OPS
		//-- Monta array para utilizacao da Rotina Automatica
		aMata250      :={{"D3_TM"  	,"100"		,NIL},;
		{"D3_COD"		,SC2->C2_PRODUTO	,NIL},;
		{"D3_UM"		,SB1->B1_UM			,NIL},;
		{"D3_QUANT"  	,SC2->C2_QUANT		,NIL},;
		{"D3_OP"     	,cOp				,NIL},;
		{"D3_LOCAL"  	,SC2->C2_LOCAL		,NIL},;
		{"D3_EMISSAO"	,dDataBase			,NIL},;
		{"D3_CC"		,cCC				,NIL},;
		{"D3_LOTECTL"	,SC2->C2__LOTE		,Nil}}
		//		{"D3_NUMLOTE"	,SC2->C2__NUMLOT	,Nil}}
		
		lMsErroAuto := .f.
		//-- Chamada da rotina automatica
		msExecAuto({|x,Y| Mata250(x,Y)},aMata250,3)
*/
//
cD3DOC:=GETSX8NUM("SD3","D3_DOC")
///////////TEMOS DE USAR O SD3....OP 53 
/*
aItem:= {{"D3_FILIAL" ,XFILIAL("SD3")      ,Nil},;
         {"D3_COD"    ,APON[NAP][1]        ,Nil},;   
         {"D3_UM"     ,'UN'                ,Nil},;
     	 {"D3_LOCAL"  ,APON[NAP][2]        ,Nil},;
         {"D3_DOC"    ,cD3DOC              ,Nil},;  
         {"D3_QUANT"  ,APON[NAP][3]        ,NIL},;
         {"D3_OP"     ,ANOP[NAP]+'01001',NIL},;
         {"D3_PARCTOT",'T'                 ,NIL},;
         {"D3_CC",SC2->C2_CC               ,NIL},;  
         {"D3_CF","PR0"                    ,NIL},;
         {"D3_TIPO",'ME'                   ,NIL},;                      
         {"D3_TM"     ,"001"               ,Nil},;  
         {"D3_CHAVE"  ,"R0"                ,Nil},;
         {"D3_EMISSAO",DDATABASE           ,Nil}}        
*/     
aItem:= {{"D3_TM"     ,"001"               ,Nil},;  
         {"D3_COD"    ,APON[NAP][1]        ,Nil},;   
         {"D3_UM"     ,'UN'                ,Nil},;
     	 {"D3_LOCAL"  ,APON[NAP][2]        ,Nil},;
         {"D3_DOC"    ,cD3DOC              ,Nil},;  
         {"D3_QUANT"  ,APON[NAP][3]        ,NIL},;
         {"D3_OP"     ,ANOP[NAP]+'01001',NIL},;
         {"D3_CC",SC2->C2_CC               ,NIL},;  
         {"D3_CF","PR0"                    ,NIL},;
         {"D3_EMISSAO",DDATABASE           ,Nil}}        
    
                         
MSExecAuto({|x,y| mata240(x,y)},aItem,3) 	// 
NEXT
                     
End Transaction

If lMsErroAuto
	ALERT("Apontamento devera ser feito manual!!"+;
	      "Verifique o erro a que ser mostrado")
	MostraErro()
    RollBackSX8()
	
	lRet := .f.
Else             
    cNOP:=''
    FOR X:=1 TO LEN(ANOP)
       cNOP:=cNOP+ANOP[X]+" "+CHR(13)
    NEXT   
	MsgStop("Gerada Apontamento para Op. N.: "+cNOP)
    ConfirmSX8()

Endif



////////////////////////////////FIM DO APONTAMENTO

return