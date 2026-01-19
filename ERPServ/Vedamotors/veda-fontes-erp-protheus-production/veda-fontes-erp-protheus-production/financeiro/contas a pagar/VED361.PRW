#Include "rwmake.ch"
#Include "topconn.ch"
#Include "colors.ch"
#Include "barra.ch"
#include "TbiConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED361      บAutor  Willian Wamser    บ Data ณ  14/10/20    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de provis๓rio de pedido de compras.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function VED361(cPc)
	********************
	Local aHdrItem:={}

	Private oDlg
	Private oMarkItem
    Private aColsItem:={}
    Private lReadOnly:=.T.

    Private cIptPc:=Space(6)
    Private cIptFornec:=Space(69)
    Private dIptDtEnt:=Space(8)
    Private cIptCondPag:=Space(21)
    //Private cIptVlrIPI:=Space(16)
    Private cIptFator:=Space(16)
    Private cIptVlrTot:=Space(16)
    Private cIptVlTlFt:=Space(16)
    
    
    aadd(aColsItem,{"LBNO",,,,,,,.F.})

	oDlg := MsDialog():New(1,1,600,1225,OemToAnsi("Provis๓rio do pedido de compra "+cPc),,,.F.,,,,,oMainWnd,.T.,,,.F.)
	//oDlg:lMaximized := .T.
	oDlg:lEscClose  := .F.

	//Pain้is
	oPnlTot := TPanel():New(nil,nil,,oDlg,,.T.,.F.,,,1,1,,)
	oPnlTot:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlCab := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,50,30,,)
	oPnlCab:Align := CONTROL_ALIGN_TOP

	oPnlCorpo := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,1000,500,,)
	oPnlCorpo:Align:= CONTROL_ALIGN_ALLCLIENT

	oPnlRodape := TPanel():New(nil,nil,,oPnlTot,,.T.,.F.,,,50,18,,)
	oPnlRodape:Align := CONTROL_ALIGN_BOTTOM

    aHdrItem := fHeader()

    //oPnlCab

        oIptPc:= TGet():New(05,05,bSetGet(cIptPc),oPnlCab,50,14,,,,,,,,.T.,,,{||.T.},,,/*{|| }*/,lReadOnly,,,,,,,,,,'Ped. Compra',1)
        oIptFornec:= TGet():New(05,57,bSetGet(cIptFornec),oPnlCab,240,14,,,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,,,,'Fornecedor',1)
        oIptDtEmis:= TGet():New(05,299,bSetGet(dIptDtEnt),oPnlCab,30,14,,,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,,,,'Dt. Entrega',1)
        oIptConPag:= TGet():New(05,333,bSetGet(cIptCondPag),oPnlCab,90,14,,,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,,,,'Cond. Pagamento',1)
        //oIptVlrIpi:= TGet():New(05,425,bSetGet(cIptVlrIPI),oPnlCab,60,14,"@E 999,999,999,999,999.99",,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,,,,'Vl. IPI',1)
        oIptFator:= TGet():New(05,425,bSetGet(cIptFator),oPnlCab,60,14,"@E 999,999,999,999,999.9999",,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,,,,'Fator Importa็ใo',1)
        oIptVlrTot:= TGet():New(05,487,bSetGet(cIptVlrTot),oPnlCab,60,14,"@E 999,999,999,999,999.99",,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,,,,'Vl. Total',1)
        oIptVlTlFt:= TGet():New(05,549,bSetGet(cIptVlTlFt),oPnlCab,60,14,"@E 999,999,999,999,999.99",,,,,,,.T.,,,{||.T.},,,,lReadOnly,,,,,,,,,,'Vl. Total + Fat. Imp.',1)
	//oPnlCorpo

	    //Grade itens
	    
        oMarkItem :=MsNewGetDados():New(100,100,100,100,GD_UPDATE,"AllwaysTrue","AllwaysTrue",,{'E2_VENCTO'},,,,,,oPnlCorpo,aHdrItem,aColsItem)
        //oMarkItem:oBrowse:blDblClick := {|| fDbClkItem()}
        oMarkItem:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
    
	//oPnlRodape
        oBotVisual:= TButton():New(01,439,"&Visualizar"     ,oPnlRodape,{|| MsgRun("Aguarde, carregando visualiza็ใo do pedido de compra..",,{|| fbtnVisual(cPc)})},55,16,,,,.T.)
        oBotPadrao:= TButton():New(01,496,"&Parc. Padrใo"     ,oPnlRodape,{||fbtnPadrao(cPc)},55,16,,,,.T.)
        oBotGravar:= TButton():New(01,553,"&Gravar"	            ,oPnlRodape,{|| MsgRun("Aguarde, registrando os provis๓rios..",,{|| fBtnGravar()})},55,16,,,,.T.)  
        MsgRun("Aguarde, obtendo dados do PC "+cPc+"..",,{||fgetListPc(cPc)})
	
    Activate msDialog oDlg Centered 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED361     บAutor  Willian Wamser    บ Data ณ  15/10/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do componente       บฑฑ
ฑฑบ          ณ oBotVisual.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnVisual(cPc)
    Mata121("Pedido de compra - Visualiza็ใo",,2)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED361     บAutor  Willian Wamser    บ Data ณ  15/10/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do componente       บฑฑ
ฑฑบ          ณ oBotPadrao.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fbtnPadrao(cPc)

    MsgRun("Aguarde, obtendo dados do PC "+cPc+"..",,{||fgetDadGrd(cPc)})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED361     บAutor  Willian Wamser    บ Data ณ  15/10/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel pelo evento OnClick do componente       บฑฑ
ฑฑบ          ณ oBotGravar.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fBtnGravar()

    Local i:=1
    Local j:=1
    Local lErro:=.F.

    	while ((i<=len(oMarkItem:aCols)) .and. (lErro=.F.))
		    If(Empty(oMarkItem:acols[i][1]))
                Aviso("Gravar","A data de vencimento da parcela "+cValToChar(i)+" esta vazia. Por favor, verifique. ",{"Ok"})
                lErro:=.T.
            EndIf
		i+=1
	EndDo

    If(lErro=.F.)
        i:=1
        lErro:=.F.

        while ((i<=len(oMarkItem:aCols)) .and. (lErro=.F.))
            while ((j<=len(oMarkItem:aCols)) .and. (lErro=.F.))
                If(i<>j)
                    If(oMarkItem:acols[i][1]=oMarkItem:acols[j][1])
                        Aviso("Gravar","As datas de vencimento da parcela "+cValToChar(i)+" e "+cValToChar(j)+" sใo iguais. Por favor, verifique.",{"Ok"})
                        lErro:=.T.
                    EndIf
                EndIf
                j+=1
            EndDo
            i+=1
        EndDo
    EndIf

    If(lErro=.F.)
        //Chama fun็ใo gravar registros
        If(Aviso("Gravar","Deseja realmente inserir os provis๓rios do pedido de compra "+cIptPc+"?",{"Sim","Nใo"})=1)
            If(fInsereSE2(cIptPc,oMarkItem:aCols))
                Alert("Erro ao inserir parcelas na tabela SE2.")
            Else
                Aviso("Gravar","Provis๓rios cadastrados com sucesso!",{"Ok"})
                Close(oDlg)
            EndIf
        Else
            Aviso("Gravar","Opera็ใo abortada.",{"Ok"})
        EndIf
    EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED361     บAutor  Willian Wamser    บ Data ณ  15/10/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por inserir os dados na tabela SE2.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fInsereSE2(cPc,aVenc)
    
    Local i:=1
    Local lExiste:=.F.
    Local cLetra:='A'

    Local cForn:=""
    Local cLjForn:=""
    Local cMoeda:=""
    Local aDadosTit:={}
               
    DbSelectArea("SC7")
    DbSetOrder(1)
    MsSeek(xFilial("SC7")+cPc)
        cForn:=SC7->C7_FORNECE
        cLjForn:=SC7->C7_LOJA
        cMoeda:=SC7->C7_MOEDA
    dbCloseArea("SC7")

    // Verifica se existe a taxa na data do vencimento do titulo, se nao existir, utiliza a taxa da database
	/*lTxMoeda := SM2->(MsSeek(SE2->E2_VENCREA)) .And. SM2->&("M2_MOEDA"+Alltrim(Str(mv_par02))) != 0
	nSaldup  := xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))*/

    lExiste:=fValDoc(cPc,cForn,cLjForn,"PR")
        
    If(lExiste)
        
        If(Aviso("Gravar","O pedido de compra "+cPc+" jแ tem provis๓rios cadastrados, deseja excluir as parcelas antigas e cadastras as novas?",{"Sim","Nใo"})=1)
            
            If(fExcluiSE2(cPc,cForn,cLjForn,"PR"))
                Alert("Erro ao excluir parcelas na tabela SE2.")
            EndIf
                
        Else
            Aviso("Gravar","Opera็ใo abortada.",{"Ok"})
            Return
        EndIf
                        
    Endif
    
    While (i<=Len(aVenc))
       
        aDadosTit := {}	
        aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2") , Nil})
        aAdd(aDadosTit,{"E2_PREFIXO" ,""	         , Nil})    
        aAdd(aDadosTit,{"E2_NUM"     , cPc      	 , Nil})
        
        If(Len(aVenc)>1 .and. aVenc[i][3]=0 )
            aAdd(aDadosTit,{"E2_PARCELA" ,cLetra    	 , Nil})
        Else
            aAdd(aDadosTit,{"E2_PARCELA" ,""    	 , Nil})
        EndIf
        
        aAdd(aDadosTit,{"E2_TIPO"    ,"PR" 		     , Nil})
        aAdd(aDadosTit,{"E2_FORNECE" ,cForn          , Nil})
        aAdd(aDadosTit,{"E2_LOJA"    ,cLjForn        , Nil})
    
        aAdd(aDadosTit,{"E2_VALOR"   ,aVenc[i][2]	 , Nil})
        aAdd(aDadosTit,{"E2_DIRF"    ,'2'			 , Nil})
        aAdd(aDadosTit,{"E2_PORTADO" , "422"		 , Nil})  
        aAdd(aDadosTit,{"E2_EMISSAO" , DATE()	     , Nil})
        aAdd(aDadosTit,{"E2_VENCTO"  , aVenc[i][1]	 , Nil})
        aAdd(aDadosTit,{"E2_VENCREA" , DataValida(aVenc[i][1],.T.)	, Nil})
        aAdd(aDadosTit,{"E2_NATUREZ" , '6000'  	     , Nil})
        aAdd(aDadosTit,{"E2_MOEDA" , cMoeda  	     , Nil}) 

        aDadosTit:=FWVetByDic( aDadosTit, 'SE2' )

        Private lAutoErrNoFile := .F.
	    Private lMsHelpAuto := .T.
	    Private lMsErroAuto := .F.
        
        //dDataAnt := dDatabase 
        
        //Begin Transaction
            
            //dDatabase := cEmissao
                
            /*If GetMv("MV_DATAFIN") > DDATABASE     
                cMSG := "Nใo sใo permitidas movimenta็๕es financeiras com datas menores que a data"+;
                        "limite de movimenta็๕es no Financeiro."+ ENTER + "Solu็ใo: Verificar parametro MV_DATAFIN"+;
                        "Favor solicitar reabertura ou lan็ar com data posterior a " + GetMv("MV_DATAFIN")
                ::RETORNO:Codigo   := '2' 
                ::RETORNO:Mensagem := cMSG
                ::RETORNO:Sucesso  := .F.	
                RestArea(aArea)	
                Return .T.
            EndIf*/
            
            MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aDadosTit,,3)  // 3 - Inclusao, 4 - Altera็ใo, 5 - Exclusใo
            // MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aDadosTit,,3) 
            //  dDatabase := dDataAnt
            
            If lMsErroAuto
                DisarmTransaction()
               
                Mostraerro() 
                             
            Else
            
                /*cMSG := "OK"
                
                //-----------------------------------------------------------------------------------------------
                //Cadastrar Item Contแbil Somente se nใo estiver cadastrado
                CTD->(dbSetOrder( 1 ) )
                IF !CTD->(DbSeek( xFilial("CTD") + cNumero ))
                    
                    aDadosCTD:= {{"CTD_FILIAL" , xFilial("CTD")	   , Nil},;
                                {"CTD_ITEM"   , cNumero           , Nil},;
                                {"CTD_CLASSE" , "2"			   , Nil},;
                                {"CTD_DESC01" , "IMPORTACAO - " + cNumero, Nil},;
                                {"CTD_BLOQ"   , "2"			   , Nil},;
                                {"CTD_DTEXIS" , CTOD("01/01/01")  , Nil},;
                                {"CTD_ITLP"   , cNumero           , Nil}}
                    
                    lAutoErrNoFile := .T.
                    lMsHelpAuto := .T.
                    lMsErroAuto := .F.
                            
                        MSExecAuto({|x, y| CTBA040(x, y)},aDadosCTD, 3)
                    
                        If lMsErroAuto	
                            DisarmTransaction()
                            aErroLog := GetAutoGRLog()
                            cErroLog := ""
                            For i := 1 To Len(aErroLog)
                                cErroLog += aErroLog[i] + Chr(13)+ Chr(10)
                            Next i
                            cErroLog := oemtoAnsi(iif(Empty(cErroLog),'Erro na grava็ใo do Item Contแbil.',cErroLog))
                            
                            cMSG := cErroLog
                            
                            RestArea(aArea)	
                            Return .T.
                        EndIf
                
                Endif
                //-----------------------------------------------------------------------------------------------
            
                ::RETORNO:Codigo   := '4' 
                ::RETORNO:Mensagem := cMSG
                ::RETORNO:Sucesso  := .T.*/
                
            Endif
        //End Transaction


        i+=1
        cLetra:=Soma1(cLetra)
    EndDo

Return lMsErroAuto

Static Function fRetFatImp(cForn,cLjForn,cMoeda)

    Local cQuery:=""
    Local nRetorno:=0
    
    cQuery+=" SELECT  TOP 1"
    cQuery+="  Z10_FATOR "
    cQuery+=" FROM "
    cQuery+="  "+RetSqlName("Z10")+" "
    cQuery+=" WHERE "
    cQuery+="  D_E_L_E_T_<>'*' "
    cQuery+="  AND "
    cQuery+="  Z10_MOEDA="+cValToChar(cMoeda)+" "
    cQuery+="  AND "
    cQuery+="  Z10_FORN='"+cForn+"' "
    cQuery+="  AND "
    cQuery+="  Z10_LOJA='"+cLjForn+"' "
    cQuery+="  AND "
    cQuery+="  Z10_FILIAL='"+xFilial("Z10")+"' "
    cQuery+="  ORDER BY R_E_C_N_O_ DESC "

    If Select("QRYZ10") <> 0
		QRYZ10->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYZ10"

    If(QRYZ10->(!Eof()))
        
        nRetorno:=QRYZ10->Z10_FATOR
    
    EndIf

Return nRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED361    บAutor  ณWillian Wamser      บ Data ณ  16/10/20   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exclusao dos provis๓rios do PC.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function fExcluiSE2(cPc,cForn,cLoja,cTipo)

    Local cQuery:=""
    Local aDadosTit := {}	
   	
    cQuery+=" SELECT "
    cQuery+="  E2_PREFIXO, "
    cQuery+="  E2_NUM, "
    cQuery+="  E2_PARCELA, "
    cQuery+="  E2_TIPO, "
    cQuery+="  E2_FORNECE, "
    cQuery+="  E2_LOJA "
    cQuery+=" FROM "
    cQuery+="  "+RetSqlName("SE2")+" E2 "
    cQuery+=" WHERE "
    cQuery+="  D_E_L_E_T_<>'*' "
    cQuery+="  AND "
    cQuery+="  E2_FILIAL='"+xFilial("SE2")+"' "
    cQuery+="  AND "
    cQuery+="  E2_NUM='"+cPc+"' "
    cQuery+="  AND "
    cQuery+="  E2_FORNECE='"+cForn+"' "
    cQuery+="  AND "
    cQuery+="  E2_LOJA='"+cLoja+"' "
    cQuery+="  AND "
    cQuery+="  E2_TIPO='"+cTipo+"' "

    If Select("QRYSE3") <> 0
		QRYSE3->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSE3"

	While(QRYSE3->(!Eof()))

        aDadosTit := {}	
        aAdd(aDadosTit,{"E2_FILIAL"  ,xFilial("SE2")	, Nil})
        aAdd(aDadosTit,{"E2_PREFIXO" ,QRYSE3->E2_PREFIXO	, Nil})
        aAdd(aDadosTit,{"E2_NUM"     ,QRYSE3->E2_NUM		, Nil})
        aAdd(aDadosTit,{"E2_PARCELA" ,QRYSE3->E2_PARCELA	, Nil})
        aAdd(aDadosTit,{"E2_TIPO"    ,QRYSE3->E2_TIPO		, Nil})
        aAdd(aDadosTit,{"E2_FORNECE" ,QRYSE3->E2_FORNECE 	, Nil})
        aAdd(aDadosTit,{"E2_LOJA"    ,QRYSE3->E2_LOJA		, Nil})
                
        Private lAutoErrNoFile := .T.
        Private lMsHelpAuto := .T.
        Private lMsErroAuto := .F.

        MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aDadosTit,,5)  // 3 - Inclusao, 4 - Altera็ใo, 5 - Exclusใo
                
        If lMsErroAuto
          
            MostraErro()
            
        Else
            
        Endif		

        QRYSE3->(dbSkip())
    EndDo
    
Return lMsErroAuto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED361     บAutor  Willian Wamser    บ Data ณ  16/10/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMarkItem                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fValDoc(cPc,cForn,cLoja,cTipo)

    Local cQuery:=""
    Local lRetorno:=.F.

    cQuery+=" SELECT "
    cQuery+="  R_E_C_N_O_ RECNO "
    cQuery+=" FROM "
    cQuery+="  "+RetSqlName("SE2")+" E2 "
    cQuery+=" WHERE "
    cQuery+="  D_E_L_E_T_<>'*' "
    cQuery+="  AND "
    cQuery+="  E2_FILIAL='"+xFilial("SE2")+"' "
    cQuery+="  AND "
    cQuery+="  E2_NUM='"+cPc+"' "
    cQuery+="  AND "
    cQuery+="  E2_FORNECE='"+cForn+"' "
    cQuery+="  AND "
    cQuery+="  E2_LOJA='"+cLoja+"' "
    cQuery+="  AND "
    cQuery+="  E2_TIPO='"+cTipo+"' "

    If Select("QRYSE2") <> 0
		QRYSE2->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSE2"

	If(QRYSE2->(!Eof()))

        lRetorno:=.T.

    EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVED361     บAutor  Willian Wamser    บ Data ณ  14/10/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por montar o aHeader para o componente  บฑฑ
ฑฑบ          ณ grade oMarkItem                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fHeader(nOpcao)
	*************************
	Local aHdr := {}

	SX3->(DbSetOrder(2))
				
		SX3->(dbSeek("E2_VENCTO"))
		Aadd(aHdr,{"Vencimento" , SX3->X3_CAMPO , SX3->X3_PICTURE , 100  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})

		SX3->(dbSeek("E2_VALOR"))
		Aadd(aHdr,{"Valor" , SX3->X3_CAMPO , SX3->X3_PICTURE , SX3->X3_TAMANHO  , SX3->X3_DECIMAL,"",SX3->X3_Usado,SX3->X3_TIPO,SX3->X3_F3,"",SX3->X3_CBOX ,"","",SX3->X3_VISUAL,""})
	
Return aHdr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED361    บAutor  Willian Wamser    บ Data ณ  14/10/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que alimenta os dados do PC na tela.       		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadoPc(cPc)

    Local cQuery:=""
    Local aTotais:={}
    Local nFator:=0
    Local aRetorno:={}
     
    cQuery+="  SELECT "
    cQuery+="   C7.C7_NUM, "
    cQuery+="   C7.C7_EMISSAO, "
    cQuery+="   C7.C7_DATPRF, "
    cQuery+="   C7.C7_COND, "
    cQuery+="   E4.E4_DESCRI, "
    cQuery+="   C7.C7_FORNECE, "
    cQuery+="   A2.A2_NOME, "
    cQuery+="   C7.C7_MOEDA, "
    cQuery+="   C7.C7_LOJA "
    cQuery+=" FROM "
    cQuery+="  "+RetSqlName("SC7")+" C7 "
    cQuery+=" 	INNER JOIN "+RetSqlName("SA2")+" A2 ON "
    cQuery+=" 		A2.A2_COD = C7.C7_FORNECE AND A2.A2_FILIAL='"+xFilial("SA2")+"' "
    cQuery+=" 	INNER JOIN "+RetSqlName("SE4")+" E4 ON "
	cQuery+=" 	    E4.E4_CODIGO = C7.C7_COND AND E4.E4_FILIAL='"+xFilial("SE4")+"' "
    cQuery+=" WHERE "
    cQuery+="  C7.D_E_L_E_T_<>'*' "
    cQuery+="  AND "
    cQuery+="  C7.C7_FILIAL='"+xFilial("SC7")+"' "
    cQuery+="  AND "
    cQuery+="  A2.D_E_L_E_T_<>'*' "
    cQuery+="  AND "
    cQuery+="  C7.C7_NUM='"+cPc+"' "
    cQuery+=" GROUP BY  "
    cQuery+=" 	C7.C7_NUM, "
    cQuery+=" 	C7.C7_EMISSAO, "
    cQuery+="   C7.C7_DATPRF, "
    cQuery+=" 	C7.C7_COND, "
    cQuery+="   E4.E4_DESCRI, "
    cQuery+="   C7.C7_FORNECE, "
    cQuery+=" 	A2.A2_NOME, "
    cQuery+="   C7.C7_MOEDA, "
    cQuery+="   C7.C7_LOJA "

    If Select("QRYSC7") <> 0
		QRYSC7->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSC7"

	If(QRYSC7->(!Eof()))
    
        aTotais:=fgetTotPc(cPc)
        nFator:=fRetFatImp(QRYSC7->C7_FORNECE,QRYSC7->C7_LOJA,QRYSC7->C7_MOEDA)

        /*1*/AAdd(aRetorno,QRYSC7->C7_NUM)
        /*2*/AAdd(aRetorno,QRYSC7->C7_FORNECE)
        /*3*/AAdd(aRetorno,QRYSC7->A2_NOME)
        /*4*/AAdd(aRetorno,STOD(QRYSC7->C7_DATPRF))
        /*5*/AAdd(aRetorno,QRYSC7->C7_COND)
        /*6*/AAdd(aRetorno,QRYSC7->E4_DESCRI)
        /*7*/AAdd(aRetorno,aTotais[1])
        /*8*/AAdd(aRetorno,aTotais[2])
        /*9*/AAdd(aRetorno,aTotais[2]*nFator)
        /*10*/AAdd(aRetorno,nFator)
    EndIf
    
Return aRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED361    บAutor  Willian Wamser    บ Data ณ  14/10/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que alimenta os dados do PC na tela.       		  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetListPc(cPc)
    
    Local aPc:={}
  
	aPc:=fgetDadoPc(cPc)

    /*1 Pedido */
    /*2 Codigo Fornecedor*/
    /*3 Nome Fornecedor*/
    /*4 Data Entrega*/
    /*5 Codigo Cond Pagamento*/
    /*6 Descricao Cond Pagamento*/
    /*7 Total IPI*/
    /*8 Total Pedido*/
    /*9 Total Pedido x Fator */
    /*10 Fator*/

	If(Len(aPc)>0)
    
        cIptPc:=aPc[1]
        cIptFornec:=(aPc[2]+" - "+aPc[3])
        dIptDtEnt:=aPc[4]
        cIptCondPag:=(aPc[5]+" - "+aPc[6])   
        //cIptVlrIPI:=aPc[7]
        cIptFator:=aPc[10]
        cIptVlrTot:=aPc[8]
        
        If(aPc[10]>0) //SE FATOR MAIOR QUE ZERO COLOCO TOTAL + FATOR
            cIptVlTlFt:=aPc[9]
        Else
            cIptVlTlFt:=aPc[8]
        EndIf

        fgetDadGrd(cPc)
    EndIf
    
Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED361    บAutor  Willian Wamser    บ Data ณ  14/10/20  	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna os valores totalizadores do PC em array.บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetTotPc(cPc)

    Local cQuery:=""
    Local aRetorno:={}

    cQuery+=" SELECT "
    cQuery+="  SUM(C7.C7_VALIPI) C7_VALIPI, "
    cQuery+="  SUM((C7.C7_QUANT-C7.C7_QUJE)*C7.C7_PRECO)C7_TOTAL "
    cQuery+=" FROM "
    cQuery+="  "+RetSqlName("SC7")+" C7 "
    cQuery+=" WHERE "
    cQuery+="  C7.D_E_L_E_T_<>'*' "
    cQuery+="  AND "
    cQuery+="  C7.C7_FILIAL='"+xFilial("SC7")+"' "
    cQuery+="  AND "
    cQuery+="  C7.C7_NUM='"+cPc+"' "

    If Select("QRYSC72") <> 0
		QRYSC72->(dbCloseArea())
	End

	cQuery := ChangeQuery(cQuery)
    TCQUERY cQuery NEW ALIAS "QRYSC72"

	If(QRYSC72->(!Eof()))
    
        AAdd(aRetorno,QRYSC72->C7_VALIPI)
        AAdd(aRetorno,QRYSC72->C7_TOTAL)
    
    EndIf
    
Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  VED361      บAutor  Willian Wamser    บ Data ณ  14/10/20     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por obter os dados da consulta SQL para บฑฑ
ฑฑบDesc.     ณ alimentar o componente oMarkItem.    					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function fgetDadGrd(cPc)

    //Local aTotais:={}
    Local aVenc:={}
    Local aItens:={}
    Local i:=1
    Local aPc:={}

    aPc:=fgetDadoPc(cPc)
        /*1 Pedido */
        /*2 Codigo Fornecedor*/
        /*3 Nome Fornecedor*/
        /*4 Data entrega*/
        /*5 Codigo Cond Pagamento*/
        /*6 Descricao Cond Pagamento*/
        /*7 Total IPI*/
        /*8 Total Pedido*/
        /*9 Total Pedido x Fator */
        /*10 Fator*/

    //aTotais:=fgetTotPc(cPc)
        
    IF(aPc[8]>0)
            
        aVenc := Condicao(aPc[8],aPc[5],aPc[7],aPc[4]) // sem fator
        
        While (i<=Len(aVenc))
            aadd(aItens,{aVenc[i][1],aVenc[i][2],0,.F.})
            i+=1
        EndDo
        
        If(aPc[10]>0)
            aadd(aItens,{aPc[4],(aPc[9]-aPc[8]),1,.F.}) //terceiro campo com valor 1 indica que ้ a parcela dos impostos.
        EndIf
                
    Else
        Aviso("Provis๓rio do PC "+cPc,"O pedido de compra "+cPc+" jแ foi totalmente entregue. Por favor, verifique.",{"Ok"}) 
        Return
    EndIf
	    
    oMarkItem:aCols:=aItens
	oMarkItem:oBrowse:Refresh()
    oDlg:Refresh()

Return
