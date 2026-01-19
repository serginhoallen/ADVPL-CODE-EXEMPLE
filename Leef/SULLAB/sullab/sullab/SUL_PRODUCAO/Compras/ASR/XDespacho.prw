#INCLUDE "protheus.ch"
#include "RWMAKE.ch"
#include "Colors.ch"
#include "Font.ch"
#Include "HBUTTON.CH"
#include "Topconn.ch"
#INCLUDE "AP5MAIL.CH"
#DEFINE CRLF Chr( 13)+Chr( 10)

 //+--------------------------------------------------------------------+
 //| Descr. | Cadastro de Consumiveis Utilizando MODELO3() com 2tabelas |
 //|        | SZC Cabecalho contendo Registro (codigo unico) e Cod.Eqp  |
 //|        | SZD Itens consumiveis do Equipamento                      |
 //+--------------------------------------------------------------------+

User Function XDespXu()
Private cCadastro      := "Minuta de Expedição - NF-e por Transportadora"
Private aRotina      := {}
Private cDelFunc      := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock
Private cAlias      := "SZC"
Private aCols		:= {}
Private aHeader		:= {}
Private aCores := {	{ "SZC->ZC_ENCERRA == space(1)" , 'BR_VERDE'},; //ABERTO
 					{ "SZC->ZC_ENCERRA = 'S'", 'BR_VERMELHO'	}}  // ENCERRADO

Private TF2 	:= GetNextAlias() //Alias Tabela Temporária
Private oTF2

Private cLinOk
Private cTudOk
Private nOpcE
Private nOpcG
Private nOpcx
Private cFieldOk
Private _nPosCon,_nPosItem,_nPosDel,_nPosTipo,_nPosDoc,_nPosSerie,_nPosEmiss,_nPosVolume,_nPosPbruto,_nPosVbruto,_nPosNomc,_lPodePassar
 AADD(aRotina,{ "Pesquisa"	,"AxPesqui"   ,0,1})
 AADD(aRotina,{ "Visualiza" ,"U_Md3Xt('SZC',SZC->(Recno()),2)",0,2})
 AADD(aRotina,{ "Incluir"	,"U_SelZC(1)",0,3})
 AADD(aRotina,{ "Altera"    ,"U_Md3Xt('SZC',SZC->(Recno()),4)",0,4})
 AADD(aRotina,{ "Exclui"    ,"U_Md3Xt('SZC',SZC->(Recno()),5)",0,5})
 AADD(aRotina,{ "Imprimir"  ,"U_ImpZC",0,6})
 AADD(aRotina,{ "Encerra"   ,"U_EncZC",0,7})
 AADD(aRotina,{ "Legenda"   ,"U_LEGMINUTA()", 0, 8 })
// AADD(aRotina,{ "Relatorio1" ,"U_XRDESP",0,9})
// AADD(aRotina,{ "Relatorio" ,"U_MINU002",0,9})
 AADD(aRotina,{ "Relatorio" ,"U_MINU003",0,9})
 dbSelectArea(cAlias)
 dbSetOrder(1)
 mBrowse( 6,1,22,75,cAlias,,,,,,aCores)
 Return


User Function LEGMINUTA()
aLegenda := { { "BR_VERDE"   , "Minuta Aberta"    },;
              { "BR_VERMELHO", "Minuta Encerrada" } }
BRWLEGENDA( cCadastro, "Legenda", aLegenda )
return(.T.)


 User Function Md3Xt(cAlias,nReg,nOpcx)
 Local cTitulo 	:= "Minuta de Expedição"
 Local cAliasE 	:= "SZC"
 Local cAliasG 	:= "SZD"
 Local cLinOk 	:= "AllwaysTrue()"
 Local cTudOk 	:= "AllwaysTrue()"
 Local cFieldOk	:= "AllwaysTrue()"
 LocaL aButtons := {}
 Local nOpcE
 Local nOpcG
 Local aCposE := {}
 Local nX := 0
 Local _cSX3 	:= GetNextAlias()

 Private nUsado := 0
//+--------------------------------------------------------------+//| Opcoes de acesso para a Modelo 3 |//+--------------------------------------------------------------+
// MsgAlert("nOpcx = " + str(nOpcx,2), "Atenção")
// AADD(aButtons, { 3,.T.,{|| U_SelZC(2) } } )
cOpcao := "VISUALIZAR"
_lPodePassar := .T.
Do Case
    Case nOpcx == 2  ; nOpcE := 2 ; nOpcG := 2 ; cOpcao:="VISUALIZAR"
    Case nOpcx == 4  ; nOpcE := 4 ; nOpcG := 4 ; cOpcao:="ALTERAR" ; AADD(aButtons, {'Seleciona',{|| U_SelZC(2) },"Adicionar Notas","Adicionar Notas"} )
    Case nOpcx == 5  ; nOpcE := 5 ; nOpcG := 5 ; cOpcao:="EXCLUIR"
EndCase
DbSelectArea("SZC")
DbSetOrder(1)
if nOpcx == 3
	DbGotop()
	_lPodePassar := .T.
endif
//+--------------------------------------------------------------+//| Cria variaveis M->????? da Enchoice |//+--------------------------------------------------------------+
 RegToMemory("SZC",(nOpcx==3))
 aHeader:={}
 aCols:= {}

OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,_cSX3,"SX3",Nil,.F.)
lOpen := Select(_cSX3) > 0
If (lOpen)
  dbSelectArea(_cSX3)
  (_cSX3)->(dbSetOrder(1))
  (_cSX3)->(dbSeek("SZD"))
  While ( !(_cSX3)->(Eof()) .And. &("(_cSX3)->X3_ARQUIVO") == "SZD" )
   	If Alltrim(&("(_cSX3)->x3_campo")) == "ZD_NUMERO"
   		(_cSX3)->(dbSkip())
   		Loop
    Endif
    If X3USO(&("(_cSX3)->x3_usado")).And. cNivel>= &("(_cSX3)->x3_nivel")
         nUsado := nUsado+1
         Aadd(aHeader,{ TRIM( &("(_cSX3)->x3_titulo")), &("(_cSX3)->x3_campo"), &("(_cSX3)->x3_picture"),;
             &("(_cSX3)->x3_tamanho"), &("(_cSX3)->x3_decimal"),"AllwaysTrue()",;
             &("(_cSX3)->x3_usado"), &("(_cSX3)->x3_tipo"), &("(_cSX3)->x3_arquivo"), &("(_cSX3)->x3_context") } )
      Endif
    (_cSX3)->(DBSkip())
   EndDo
Endif
(_cSX3)->(dbCloseArea())

 /*dbSelectArea("SX3")
 SX3->(dbSetOrder(1))
 SX3->(dbSeek("SZD"))
 While SX3->(!Eof()).And.(SX3->x3_arquivo=="SZD")
      If Alltrim(SX3->x3_campo)=="ZD_NUMERO"
           SX3->(dbSkip())
           Loop
      Endif
      If X3USO(SX3->x3_usado).And.cNivel>=SX3->x3_nivel
         nUsado:=nUsado+1
         Aadd(aHeader,{ TRIM(SX3->x3_titulo), SX3->x3_campo, SX3->x3_picture,;
             SX3->x3_tamanho, SX3->x3_decimal,"AllwaysTrue()",;
             SX3->x3_usado, SX3->x3_tipo, SX3->x3_arquivo, SX3->x3_context } )
      Endif
     SX3->(dbSkip())
 End
 */
 
 If nOpcx == 4 .or. nOpcx == 5 .or. nOpcx == 2
 	aCols:={}
	 
    dbSelectArea("SZD")
	SZD->(dbSetOrder(3))
    SZD->(dbSeek(xFilial()+SZC->ZC_NUMERO))
    While SZD->(!eof()) .and. xFilial() == SZD->ZD_FILIAL .And. ;
        SZD->ZD_NUMERO == SZC->ZC_NUMERO
		AADD(aCols,Array(nUsado+1))
		For nX:=1 to nUsado
            If Upper(AllTrim(aHeader[nX,10])) != "V" // Campo Real
                aCols[Len(aCols),nX]:=FieldGet(FieldPos(aHeader[nX,2]))
            Else // Campo Virtual
                cCpo := AllTrim(Upper(aHeader[nX,2]))
                aCols[Len(aCols),nX] := CriaVar(aHeader[nX,2])
            Endif
        Next
		aCols[Len(aCols),nUsado+1]:=.F.
		SZD->(dbSkip())
	End
 Endif
_nPosItem 	:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZD_ITEM" })
_nPosCon  	:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZD_CODCLI" })
_nPosNomc 	:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZD_NOMCLI" })
_nPosTipo 	:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZD_TIPO" })
_nPosDoc 	:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZD_DOC" })
_nPosSerie 	:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZD_SERIE" })
_nPosEmiss 	:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZD_EMISSAO" })
_nPosVolume	:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZD_VOLUME" })
_nPosPbruto	:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZD_PBRUTO" })
_nPosVbruto := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="ZD_VALBRUT" })
_nPosDel  	:= Len(aHeader) + 1
IF nOpcx==4 .or. nOpcx==5
  If SZC->ZC_ENCERRA='S'
	  _lPodePassar := .F.
  endif
endif
If Len(aCols)>0 .and. _lPodePassar
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
      //?Executa a Modelo 3                                           ?
     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
      aCposE := {}
      lRetMod3 := Modelo3(cTitulo, cAliasE, cAliasG, aCposE , cLinOk, cTudOk, nOpcE, nOpcG,cFieldOk,.T.,,,,aButtons)
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
      //?Executar processamento                                       ?
     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
      If lRetMod3
           IF nOpcx==3
	           SLBGRAVA(.T.)
           ELSEIF nOpcx==4
	            SLBGRAVA(.F.)
	       ELSEIF nOpcx == 5
	           SLBEXCLUI()
           ENDIF
      else
	      if nOpcx==3 .or. nOpcx==4
	           RollbackSx8()
	      endif
      Endif
Endif
if !_lPodePassar
    MsgInfo( "Minuta já foi encerrada !")
endif
Return


Static Function SLBGRAVA(lNovo)
Local nIt := 0
dbSelectArea("SZC")
if lNovo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
	//?Gravacao do Cabecalho - SZC  INCLUSAO                               ?
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
	RecLock("SZC",.T.)
	SZC->ZC_FILIAL := xFilial()
	SZC->ZC_NUMERO := M->ZC_NUMERO
	SZC->ZC_TRANSP := mv_par01
	SZC->ZC_NOMTRA := POSICIONE("SA4",1,XFILIAL("SA4")+mv_par01,"A4_NOME")
	SZC->ZC_EMISSAO:= M->ZC_EMISSAO
	MsUnLock()
	ConfirmSx8()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
	//?Gravacao dos itens - SZD INCLUSAO                                   ?
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
	For nIt := 1 To Len(aCols)
	    If !aCols[nIt,_nPosDel]
	        dbSelectArea("SZD")
	        dbSetOrder(3)
	        RecLock("SZD",.T.)
	        SZD->ZD_FILIAL 		:= xFilial()
			SZD->ZD_NUMERO   	:=M->ZC_NUMERO
	        SZD->ZD_ITEM    	:=aCols[nIt,_nPosItem]
	        SZD->ZD_CODCLI   	:=aCols[nIt,_nPosCon]
	        SZD->ZD_NOMCLI	    :=POSICIONE("SA1",1,XFILIAL("SA1")+M->ZD_CODCLI,"A1_NOME")
	        SZD->ZD_TIPO     	:=aCols[nIt,_nPosTipo]
			SZD->ZD_DOC      	:=aCols[nIt,_nPosDoc]
			SZD->ZD_SERIE    	:=aCols[nIt,_nPosSerie]
			SZD->ZD_EMISSAO  	:=aCols[nIt,_nPosEmiss]
			SZD->ZD_VOLUME   	:=aCols[nIt,_nPosVolume]
			SZD->ZD_PBRUTO   	:=aCols[nIt,_nPosPbruto]
			SZD->ZD_VALBRUT  	:=aCols[nIt,_nPosVbruto]
	        MsUnLock()
	    Endif
	Next nIt
else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
	//?Gravacao dos itens - SZD  - ALTERACAO                               ?
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
		For nIt := 1 To Len(aCols)
		    If !aCols[nIt,_nPosDel]
		        dbSelectArea("SZD")
		        SZD->(dbSetOrder(3))
		        If SZD->(!dbSeek(xFilial()+M->ZC_NUMERO+aCols[nIt,_nPosItem]))
		            RecLock("SZD",.F.)
			        SZD->ZD_FILIAL 	:= xFilial()
					SZD->ZD_NUMERO 	:= M->ZC_NUMERO
			        SZD->ZD_ITEM    :=strzero(nIt,2)
		        	SZD->ZD_CODCLI 	:= aCols[nIt,_nPosCon]
	       			SZD->ZD_NOMCLI  := POSICIONE("SA1",1,XFILIAL("SA1")+SZD->ZD_CODCLI,"A1_NOME")
		        	SZD->ZD_TIPO   	:= aCols[nIt,_nPosTipo]
					SZD->ZD_DOC     :=aCols[nIt,_nPosDoc]
					SZD->ZD_SERIE   :=aCols[nIt,_nPosSerie]
					SZD->ZD_EMISSAO :=aCols[nIt,_nPosEmiss]
					SZD->ZD_VOLUME  :=aCols[nIt,_nPosVolume]
					SZD->ZD_PBRUTO  :=aCols[nIt,_nPosPbruto]
					SZD->ZD_VALBRUT :=aCols[nIt,_nPosVbruto]
		            MsUnLock()
		        Endif
		    Else
		        dbSelectArea("SZD")
		        SZD->(dbSetOrder(3))
		        If SZD->(dbSeek(xFilial()+M->ZC_NUMERO+aCols[nIt,_nPosItem]))
		            RecLock("SZD",.F.)
		            dbDelete()
		            MsUnLock()
		            /*dbSelectArea("SX2")
		            SX2->(dbSeek("SZD"))
		            RecLock("SX2",.F.)
		            SX2->X2_DELET := SX2->X2_DELET + 1
		            MsUnLock()*/
		        Endif
		    Endif
		Next nIt
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
		//?Renumera os itens do cadastro                                       ?
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
		nNumIt := 1
		dbSelectArea("SZD")
		SZD->(dbSetOrder(3))
		SZD->(dbSeek(xFilial("SZD")+SZC->ZC_NUMERO))
		While SZD->(!EOF()) .And. xFilial("SZD") == SZD->ZD_FILIAL .And. SZD->ZD_NUMERO == SZC->ZC_NUMERO
		    RecLock("SZD",.F.)
		    SZD->ZD_ITEM := StrZero(nNumIt,2)
		    nNumIt       := nNumIt + 1
		    MsUnLock()
		    SZD->(dbSkip())
		EndDo
endif
dbSelectArea("SZC")
Return

Static Function SLBEXCLUI
Local _nIt := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
//?Exclui os itens                                                     ?
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
For _nIt := 1 To Len(aCols)
	dbSelectArea("SZD")
	dbSetOrder(3)
	If dbSeek(xFilial()+M->ZC_NUMERO+aCols[_nIt,_nPosItem])
		RecLock("SZD",.F.)
		dbDelete()
		MsUnLock()
		//dbSelectArea("SX2")
		//dbSeek("SZD")
		//RecLock("SX2",.F.)
		//SX2->X2_DELET := SX2->X2_DELET + 1
		//MsUnLock()
	Endif
Next _nIt
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
//?Exclui o cabecalho                                                  ?
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
dbSelectArea("SZC")
dbSetOrder(1)
If dbSeek(xFilial()+M->ZC_NUMERO)

	RecLock("SZC",.F.)
	dbDelete()
	MsUnLock()
	//dbSelectArea("SX2")
	//dbSeek("SZC")
	//RecLock("SX2",.F.)
	//SX2->X2_DELET := SX2->X2_DELET + 1
	//MsUnLock()
Endif
return



******************************************

User Function SelZC(nTipo)
Local cWhere := ""
Local cAliasNew  := "SZC"
Local cCodUser := RetCodUsr() //Retorna o Codigo do Usuario
Local cNamUser := UsrRetName( cCodUser )//Retorna o nome do usuario
Local cTexto   := ""
Local nX := 0
Private _cMarca   		:= GetMark()
Private aFields   		:= {}
Private _nNOVOZC := ""
PRIVATE nLastKey:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//?Verifica as perguntas selecionadas                           ?
//?Usando Perguntas do Relatorio de NF? por Transportadora     ?
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    if !(pergunte("MIN001"))
		Return()
	Endif
    nLastKey  := IIf(LastKey() == 27,27,nLastKey)
	If nLastKey == 27
		Return()
	Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//?Variaveis utilizadas para parametros                         ?
//?mv_par01         // Transportadora da Minuta
//?mv_par02        	// Da Transportadora                     ?     mv_par01
//?mv_par03        	// Ate a Transportadora                  ?     mv_par02
//?mv_par04        	// Da Nota                               ?     mv_par03
//?mv_par05        	// Ate a Nota                            ?     mv_par04
//?mv_par06        	// Qual moeda                            ?     mv_par05
//?mv_par07        	// Da Emissao                            ?     mv_par06
//?mv_par08        	// Ate Emissao                           ?     mv_par07
//?mv_par09        	// Considera Beneficiamento?             ?     mv_par08
//?mv_par10        	// Considera Dev. de Compra?             ?     mv_par09
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    mv_par02:=mv_par01
    lFim:=.T.
	aCampos := {}
	AADD(aCampos,{'ZC_OK'				,'#','@!','2','0'})
	AADD(aCampos,{'ZC_DOC'				,'Documento','@!','9','0'})
	AADD(aCampos,{'ZC_SERIE'			,'Serie','@!','3','0'})
	AADD(aCampos,{'ZC_CLIENTE'			,'Cd.Cli','@!','6','0'})
	AADD(aCampos,{'ZC_NOMCLI'			,'Cliente/Fornecedor','@!','15','0'})
	AADD(aCampos,{'ZC_EMISSAO'			,'Emissao'	,'99/99/9999','10','0'})
	AADD(aCampos,{'ZC_VOLUME'			,'Vol.'		,'@EZ 999.999','7','3'})
	AADD(aCampos,{'ZC_PBRUTO'			,'Peso.B'	,'@EZ 999.999','7','3'})
	AADD(aCampos,{'ZC_VBRUTO'			,'Valor.B'	,'@EZ 9,999,999.99','12','2'})
	AADD(aCampos,{'ZC_TIPO'				,'Tipo'		,'!','1','0'})
	Cria_TF2()
    MsAguarde({|lFim| Monta_TF2(@lFim)},"Processamento","Aguarde a finalização do processamento...")
// Monta_TF2()
	lOk := .f.
	lOut := .f.
	If !Empty((TF2)->(RecCount()))
		cTexto := " Documento..... de: "+mv_par03+" até "+mv_par04 + CRLF
		cTexto += " Emissão....... de: "+Dtoc(mv_par06)+" até "+Dtoc(mv_par07) +CRLF
		cTexto += " Transportadora de: "+mv_par01+" até "+mv_par02 +CRLF
		cTexto += " Considera Devoluções de Compras: "+iif(mv_par09==1,"NÃO","SIM")+CRLF
		cTexto += " Considera Beneficiamento       : "+iif(mv_par08==1,"NÃO","SIM")+CRLF
		//DbSelectArea('TF2')
		dbSelectArea(TF2)
		@ 100,005 TO 500,750 DIALOG oDlgPedidos TITLE 'Notas Fiscais para a Minuta de Expedição  '
		@ 006,005 TO 150,325 BROWSE TF2 MARK "ZC_OK" FIELDS aCampos Object _oBrwPed //@ 006,005 TO 150,325 BROWSE "TF2" MARK "ZC_OK" FIELDS aCampos Object _oBrwPed
		@ 006,330 BUTTON "Marcar"         SIZE 40,15 ACTION MsAguarde({||MarcarTudo()},'Marcando Registros...')
		@ 026,330 BUTTON "Desmarcar"      SIZE 40,15 ACTION MsAguarde({||DesMarcaTudo()},'Desmarcando Registros...')
		@ 046,330 BUTTON "Processar"	  SIZE 40,15 ACTION MsAguarde({|| lOk := .t. , Close(oDlgPedidos)},'Gerando e Enviando Documentos...')
		@ 066,330 BUTTON "Sair"			  SIZE 40,15 ACTION MsAguarde({|| lOut := .t., Close(oDlgPedidos)},'Saindo do Sistema')
		@ 155,005 Say " Parametros " Size 40,15 COLOR CLR_HBLUE PIXEL OF oDlgPedidos
		@ 160,005 SAY cTexto  OF oDlgPedidos PIXEL SIZE 150,050
		dbSelectArea(TF2) //DbSelectArea('TF2')
		_oBrwPed:bMark := {|| Marcar()}
		ACTIVATE DIALOG oDlgPedidos CENTERED
		//Verifica se o usu?io clicou no bot? para sair, anteriormente se ele clicasse para sair o sistema ainda fazia a inser?o dos dados, agora n?. - Poliester
		If lOut
			Return()
		Endif
		// Verifica se o usuario selecionou alguma Nota
		dbSelectArea(TF2) //dbSelectArea("TF2")
		(TF2)->(dbGoTop())
		ProcRegua(Reccount())
		lMarcou := .f.
		While !Eof() .And. lOk
			IncProc()
			If (TF2)->ZC_OK  <> _cMarca
				dbSelectArea(TF2)
				(TF2)->(dbSkip(1));Loop
			Else
				lMarcou := .t.
				Exit
			Endif
			(TF2)->(dbSkip(1))
		Enddo
		if lMarcou .and. lOk
		    if nTipo == 1
			    _nNOVOZC:=GetSx8Num("SZC","ZC_NUMERO")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
				//?Gravacao do Cabecalho - SZC  INCLUSAO                               ?
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
				RecLock("SZC",.T.)
				SZC->ZC_FILIAL := xFilial()
				SZC->ZC_NUMERO := _nNOVOZC
				SZC->ZC_TRANSP := mv_par01
				SZC->ZC_NOMTRA := POSICIONE("SA4",1,XFILIAL("SA4")+mv_par01,"A4_NOME")
				SZC->ZC_EMISSAO:= date()
				MsUnLock()
				ConfirmSx8()
				_itx:=0
			elseif 	nTipo == 2
			    _nNOVOZC:=SZC->ZC_NUMERO
				_itx:=len(aCols)
     		endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
			//?Gravacao dos itens - SZD INCLUSAO                                   ?
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
			dbSelectArea(TF2) //dbSelectArea("TF2")
			(TF2)->(dbGoTop())
			ProcRegua(Reccount())
			While !Eof() .And. lOk
				IncProc()
				If (TF2)->ZC_OK  <> _cMarca
					dbSelectArea(TF2) //dbSelectArea("TF2")
					(TF2)->(dbSkip(1));Loop
				Endif
				_itx++
				        dbSelectArea("SZD")
				        dbSetOrder(1)
				        RecLock("SZD",.T.)
				        SZD->ZD_FILIAL := xFilial()
						SZD->ZD_NUMERO   := _nNOVOZC
				        SZD->ZD_ITEM     :=strzero(_itx,2)
				        SZD->ZD_CODCLI   := (TF2)->ZC_CLIENTE
	        			SZD->ZD_NOMCLI   := (TF2)->ZC_NOMCLI
				        SZD->ZD_TIPO     := (TF2)->ZC_TIPO
						SZD->ZD_DOC      := (TF2)->ZC_DOC
						SZD->ZD_SERIE    := (TF2)->ZC_SERIE
						SZD->ZD_EMISSAO  := (TF2)->ZC_EMISSAO
						SZD->ZD_VOLUME   := (TF2)->ZC_VOLUME
						SZD->ZD_PBRUTO   := (TF2)->ZC_PBRUTO
						SZD->ZD_VALBRUT  := (TF2)->ZC_VBRUTO
				        MsUnLock()
						// BLOCO NOVO - PARA ATUALIZAR A aCOLS
						if 	nTipo == 2
						   		AADD(aCols,Array(nUsado+1))
								For nX:=1 to nUsado
						            If Upper(AllTrim(aHeader[nX,10])) != "V" // Campo Real
						                aCols[Len(aCols),nX]:=FieldGet(FieldPos(aHeader[nX,2]))
						            Else // Campo Virtual
						                cCpo := AllTrim(Upper(aHeader[nX,2]))
						                aCols[Len(aCols),nX] := CriaVar(aHeader[nX,2])
						            Endif
						        Next
								aCols[Len(aCols),nUsado+1]:=.F.
						endif
						///
				(TF2)->(dbSkip(1))
			Enddo
		endif
	else
	    MsgInfo( "Nenhuma NF-e Encontrada com os Filtros atuais")

	Endif
Return()


Static Function MarcarTudo()
dbSelectArea(TF2) //DbSelectArea('TF2')
(TF2)->(dbGoTop())
While !Eof()
	MsProcTxt('Aguarde...')
	RecLock(TF2,.F.)
	(TF2)->ZC_OK := _cMarca
	(TF2)->(MsUnlock())
	DbSkip()
EndDo
DbGoTop()
DlgRefresh(oDlgPedidos)
SysRefresh()
Return(.T.)

******************************************
Static Function DesmarcaTudo()
dbSelectArea(TF2) //DbSelectArea('TF2')
(TF2)->(dbGoTop())
dbGoTop()
While !Eof()
	MsProcTxt('Aguarde...')
	RecLock(TF2,.F.)
	(TF2)->ZC_OK := ThisMark()
	(TF2)->(MsUnlock())
	DbSkip()
EndDo
DbGoTop()
DlgRefresh(oDlgPedidos)
SysRefresh()
Return(.T.)


******************************************
Static Function Marcar()
dbSelectArea(TF2) //DbSelectArea('TF2')
RecLock(TF2,.F.)
If Empty((TF2)->ZC_OK)
	(TF2)->ZC_OK := _cMarca
Endif
(TF2)->(MsUnlock())
SysRefresh()
Return(.T.)


Static FUNCTION Cria_TF2()

//If Select("TF2") <> 0
	//TF2->(dbCloseArea())
//Endif

aFields   := {}
AADD(aFields,{'ZC_OK'     	,"C",02,0})
AADD(aFields,{'ZC_DOC'		,"C",9,0})
AADD(aFields,{'ZC_SERIE'	,"C",3,0})
AADD(aFields,{'ZC_CLIENTE'	,"C",6,0})
AADD(aFields,{'ZC_NOMCLI'	,"C",15,0})
AADD(aFields,{'ZC_EMISSAO'	,"D",08,0})
AADD(aFields,{'ZC_VOLUME'	,"N",3,0})
AADD(aFields,{'ZC_PBRUTO'	,"N",10,3})
AADD(aFields,{'ZC_VBRUTO'	,"N",12,2})
AADD(aFields,{'ZC_TRANSP'	,"C",6,0})
AADD(aFields,{'ZC_TIPO'		,"C",1,0})
AADD(aFields,{'ZC_REG' 		,"N",10,0})

//cArq:=Criatrab(aFields,.T.)
//DBUSEAREA(.t.,,cArq,"TF2")

If (Select(TF2) > 0)
    oTF2:Delete()
EndIf

oTF2 := FWTemporaryTable():New( TF2, aFields )
oTF2:AddIndex("01", { aFields[1][1] } )
oTF2:Create()

Return


********************************************
Static Function Monta_TF2(lFim)
Local _nX := 1
Local cWhere := ""
Local cQuery := ""
cWhere := " And (SF2.F2_DOC     >= '"+mv_par03+"'       and SF2.F2_DOC     <= '"+mv_par04+"')"
cWhere += " And (SF2.F2_EMISSAO >= '"+Dtos(mv_par06)+"' And SF2.F2_EMISSAO <= '"+Dtos(mv_par07)+"')"
cWhere += " And (SF2.F2_TRANSP  >= '"+mv_par01+"'       And SF2.F2_TRANSP  <= '"+mv_par02+"')"
If mv_par09 == 1
	cWhere += " And (SF2.F2_TIPO <> 'D')"
EndIf
// cWhere  += " And !("+IsRemito(2,'SF2->F2_TIPODOC')+")"
If mv_par08 == 1
	cWhere += " And (SF2.F2_TIPO <> 'B')"
EndIf

cWhere += " AND NOT EXISTS (SELECT SZD.ZD_NUMERO FROM " +RetSqlName("SZD") + " AS SZD WHERE (D_E_L_E_T_ = ' ') AND (SZD.ZD_DOC = SF2.F2_DOC) AND (SZD.ZD_SERIE = SF2.F2_SERIE))"

cQuery := " SELECT SF2.F2_DOC AS ZC_DOC, SF2.F2_SERIE AS ZC_SERIE,"
cQuery += " CASE MIN(SF2.F2_TIPO) WHEN 'D' THEN "
cQuery += " (SELECT MIN(A2_NREDUZ) AS A2_NREDUZ FROM   " +RetSqlName("SA2") + " AS SA2 WHERE (D_E_L_E_T_ = ' ') AND (A2_COD = SF2.F2_CLIENTE))"
cQuery += "  ELSE "
cQuery += " (SELECT MIN(A1_NREDUZ) AS A1_NREDUZ FROM   " +RetSqlName("SA1") + " AS SA1 WHERE (D_E_L_E_T_ = ' ') AND (A1_COD = SF2.F2_CLIENTE)) "
cQuery += " END AS ZC_NOMCLI, "
cQuery += " MIN(SF2.F2_TIPO) AS ZC_TIPO, MIN(SF2.F2_EMISSAO) AS ZC_EMISSAO, MIN(SF2.F2_CLIENTE) AS ZC_CLIENTE, MIN(SF2.F2_LOJA) AS ZC_LOJA,"
cQuery += " MIN(SF2.F2_TRANSP) AS ZC_TRANSP, MIN(SF2.F2_VOLUME1) AS ZC_VOLUME, MIN(SF2.F2_VALBRUT) AS ZC_VBRUTO, MIN(SF2.F2_PBRUTO) AS ZC_PBRUTO, MIN(SA4.A4_NOME) AS A4_NOME,"
cQuery += " SUM(SD2.D2_QUANT) AS TOTQUANT,MIN(SF2.R_E_C_N_O_) AS ZC_REG "
cQuery += " FROM " +RetSqlName("SF2") + " AS SF2 "
cQuery += " LEFT JOIN "+RetSqlName("SA4") + " AS  SA4 ON SA4.A4_COD = SF2.F2_TRANSP "
cQuery += " INNER JOIN "+RetSqlName("SD2") + " AS SD2 ON SF2.F2_DOC = SD2.D2_DOC AND SF2.F2_SERIE = SD2.D2_SERIE "
cQuery += " WHERE (SF2.D_E_L_E_T_ = ' ') AND (SA4.D_E_L_E_T_ = ' ') AND (SD2.D_E_L_E_T_ = ' ') "
cQuery += cWhere
cQuery += " GROUP BY SF2.F2_DOC, SF2.F2_SERIE,SF2.F2_CLIENTE "
cQuery += " ORDER BY ZC_EMISSAO, ZC_TRANSP, ZC_DOC, ZC_SERIE"


cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CAD",.T.,.T.)
TcSetField("CAD","ZC_EMISSAO","D",8,0)


Dbselectarea("CAD")

While CAD->(!EOF())
	//RecLock("TF2",.T.)
	dbSelectArea(TF2)
	(TF2)->(DBAppend())
	For _nX := 1 To Len(aFields)
		If !(aFields[_nX,1] $ 'ZC_OK')
//			If !(aFields[_nX,1] $ 'ZC_REG')
			If aFields[_nX,2] = 'C'
				_cX := '(TF2)->'+aFields[_nX,1]+' := Alltrim(CAD->'+aFields[_nX,1]+')'
			Else
				_cX := '(TF2)->'+aFields[_nX,1]+' := CAD->'+aFields[_nX,1]
			Endif
			_cX := &_cX
//			endif
		Endif
	Next
  	(TF2)->ZC_OK := _cMarca //ThisMark()
  	(TF2)->ZC_REG:= 0
	//MsUnLock()
	(TF2)->(DBCommit())

	DbSelectArea('CAD')
	CAD->(dBSkip())
EndDo
Dbselectarea("CAD")
DbCloseArea()
//Dbselectarea("TF2")
//DbGoTop()
dbSelectArea(TF2)
(TF2)->(dbGoTop())
//_cIndex:=Criatrab(Nil,.F.)
//_cChave:="ZC_DOC"
//Indregua(TF2,_cIndex,_cChave,,,"Ordenando registros selecionados...")
//DbSetIndex(_cIndex+ordbagext())
dbSetOrder(1)
SysRefresh()
Return

User Function EncZC()
Local aArea			:= GetArea()						//Armazena area atual
Local cProposta	:= SZC->ZC_NUMERO
private _e_saida      := .F.
RecLock("SZC",.F.)
SZC->ZC_ENCERRA := 'S'
MsUnlock()
Return()

User Function nNfZD()
Local nNotas:=0
SZD->(dbSetOrder(3))
SZD->(dbGotop())
SZD->(dbSeek(xFilial()+SZC->ZC_NUMERO))
While SZD->(!eof()) .and. xFilial() == SZD->ZD_FILIAL .And.  SZD->ZD_NUMERO == SZC->ZC_NUMERO
     nNotas++
	SZD->(dbSkip())
End
Return(nNotas)
