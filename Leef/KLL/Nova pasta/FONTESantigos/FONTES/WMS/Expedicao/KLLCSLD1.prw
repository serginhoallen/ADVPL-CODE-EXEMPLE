#INCLUDE "rwmake.ch"
#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLCSLD1
Rotina consulta de saldo de produtos x pedidos de vendas
WMS - Separação

@type function
@author Rafael Scheibler
@since 01/10/2020
@version P12.1.25

@return null
/*/
User Function KLLCSLD1()

Local aPergs    := {}

Local dDataDe   := Ctod("")
Local dDataAt   := Ctod("")

Local cPedIni   := SPACE(TamSX3("C5_NUM")[1])
Local cPedFim   := SPACE(TamSX3("C5_NUM")[1])

Local cCliIni   := SPACE(TamSX3("C5_CLIENTE")[1])
Local cCliFim   := SPACE(TamSX3("C5_CLIENTE")[1])

Private cAlias  := "" //Retorna Alias com consulta dos pedidos


//Perguntas da rotina
aAdd(aPergs, {1, "Cliente De"   , cCliIni   ,  "", ".T."     , "SA1CLI", ".T.", 80,  .F.})
aAdd(aPergs, {1, "Cliente Até"  , cCliFim   ,  "", "!Vazio()", "SA1CLI", ".T.", 80,  .F.})


aAdd(aPergs, {1, "Pedido De"    , cPedIni   ,  "", ".T."     , "SC5", ".T.", 80,  .F.})
aAdd(aPergs, {1, "Pedido Até"   , cPedFim   ,  "", "!Vazio()", "SC5", ".T.", 80,  .F.})

aAdd(aPergs, {1, "Entrega De"   , dDataDe   ,  "", ".T.", ""   , ".T.", 80,  .T.})
aAdd(aPergs, {1, "Entrega Até"  , dDataAt   ,  "", ".T.", ""   , ".T.", 80,  .T.})

 
If ParamBox(aPergs, "Informe os parâmetros da Consulta")
    
    cAlias := PesqSC5()

    if Empty(cAlias)
        Return
    EndIf

    MsgRun("Aguarde ... ", "Montando Consulta", {|| MntTela1()})

EndIf

Return



//Rotina para Consulta dos Pedidos
Static Function PesqSC5()

Local cquery := ""
Local cRet   := ""

Local cTmp := GetNextAlias()

    cQuery := "SELECT DISTINCT SC5.C5_NUM,SC5.R_E_C_N_O_  "
    cQuery += "FROM "+RetSqlName("SC5")+" SC5 INNER JOIN "+RetSqlName("SC6")+" SC6 ON SC5.C5_FILIAL = SC6.C6_FILIAL AND SC5.C5_NUM = SC6.C6_NUM "

    cQuery += "WHERE SC5.D_E_L_E_T_ <> '*' AND SC6.D_E_L_E_T_ <> '*' "
    cQuery += "AND SC5.C5_FILIAL = '"+xFilial("SC5")+"' "
    cQuery += "AND SC5.C5_CLIENTE >= '"+MV_PAR01+"' AND SC5.C5_CLIENTE <= '"+MV_PAR02+"' "
    cQuery += "AND SC5.C5_NUM     >= '"+MV_PAR03+"' AND SC5.C5_NUM     <= '"+MV_PAR04+"' "
    cQuery += "AND SC6.C6_ENTREG  >= '"+DTOS(MV_PAR05)+"' AND SC6.C6_ENTREG      <= '"+DTOS(MV_PAR06)+"' "
    cQuery += "ORDER BY SC5.C5_NUM "

    DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cTmp, .F., .F. )

    If (cTmp)->( EOF() )
        MsgInfo("Não há registros para exibição","INFO")
        Return cRet
    EndIf

    cRet := cTmp

Return cRet


//Rotina para montagem da Tela Inicial
Static Function MntTela1()

Local aTemp := {}

Private oTempTable

//Variáveis para MarkBrowse
Private cMark    := ""
Private oMark

    cMark := GetMark()

    if Select("TRB") <> 0
        TRB->(DbCloseArea())
    endif

    aAdd(aTemp,{"OK"        ,"C",002					,0}) //Campo Mark
	aAdd(aTemp,{"PEDIDO"	,"C",TamSX3("C5_NUM")[1]	,0}) //Pedido
	aAdd(aTemp,{"CLIENTE" 	,"C",TamSX3("C5_CLIENTE")[1],0}) //Cliente
	aAdd(aTemp,{"LOJA"	    ,"C",TamSX3("C5_LOJACLI")[1],0}) //Loja
	aAdd(aTemp,{"NOME"      ,"C",TamSX3("A1_NREDUZ")[1]	,0}) //Nome Cliente
	aAdd(aTemp,{"EMISSAO"	,"D",008					,0}) //Emissão
	aAdd(aTemp,{"TRANSP"    ,"C",TamSX3("C5_TRANSP")[1] ,0}) //Cod. Transp.
	aAdd(aTemp,{"NTRANSP"   ,"C",TamSX3("A4_NOME")[1]   ,0}) //Nome Transportadora
    aAdd(aTemp,{"VEND"      ,"C",TamSX3("C5_VEND1")[1]  ,0}) //Vendedor
    aAdd(aTemp,{"NVEND"     ,"C",TamSX3("A3_NREDUZ")[1] ,0}) //Nome Vendedor
	aAdd(aTemp,{"CONDP"     ,"C",TamSX3("C5_CONDPAG")[1],0}) //Cond. Pagto
    aAdd(aTemp,{"NCOND"     ,"C",TamSX3("E4_DESCRI")[1] ,0}) //Desc. Cond
    aAdd(aTemp,{"DENTR"     ,"D",008                    ,0}) //Data de Entrega

    //ADICIONAR SERVIÇO + VERIFICAÇÃO SE JÁ FOI FINALIZADO OU NÃO

	oTempTable := FWTemporaryTable():New( "TRB", aTemp ) //-> Objeto FWTemporaryTable
	oTempTable:Create()

    DbSelectArea(cAlias)
    (cAlias)->(DBGotop())

    While (cAlias)->(!eof())
        
        DBSelectArea("SC5")
        SC5->(DBGoto((cAlias)->R_E_C_N_O_))

            TRB->(DBAppend(.f.)) //DBAppend( .F. )
				TRB->PEDIDO 	:= SC5->C5_NUM
				TRB->CLIENTE	:= SC5->C5_CLIENTE
				TRB->LOJA	    := SC5->C5_LOJACLI
                if SC5->C5_TIPO $ "B"   // beneficiamento
	 	            TRB->NOME	:= Posicione("SA2",1,xFilial("SA2")+SC5->C5_CLIENTE+SC5->C5_LOJACLI,"SA2->A2_NOME")
                else
                    TRB->NOME	:= Posicione("SA1",1,xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI,"SA1->A1_NREDUZ")
                endif
				TRB->EMISSAO	:= SC5->C5_EMISSAO
				TRB->TRANSP	    := SC5->C5_TRANSP
				TRB->NTRANSP	:= Posicione("SA4",1,xFilial("SA4")+SC5->C5_TRANSP,"SA4->A4_NREDUZ")
				TRB->VEND       := SC5->C5_VEND1
                TRB->NVEND      := Posicione("SA3",1,xFilial("SA3")+SC5->C5_VEND1,"SA3->A3_NREDUZ")
                TRB->CONDP      := SC5->C5_CONDPAG
                TRB->NCOND      := Posicione("SE4",1,xFilial("SE4")+SC5->C5_CONDPAG,"SE4->E4_DESCRI")
                TRB->DENTR      := SC5->C5_FECENT
			TRB->(DBCommit())

        (cAlias)->(DBSkip())
    Enddo

    SelLista() //Função que chama a Tela de Seleção

Return

//Tela de Seleção dos itens
Static Function SelLista(lExecucaoPosterior)

Local aCpoBro := {}
Local oDlg1

Private lInverte := .F.

lExecucaoPosterior := If( lExecucaoPosterior == Nil, .F., lExecucaoPosterior )

//Define quais colunas (campos da TRB) serao exibidas na MsSelect
aCpoBro	:= 	{	{ "OK"	 	,, "" 						,"@!" },;
                { "PEDIDO"	,, "Pedido" 				,"@!" },;
                { "CLIENTE"	,, "Cliente" 			    ,"@!" },;
                { "LOJA"	,, "Loja" 			        ,"@!" },;
                { "NOME"	,, "Nome Cliente" 			,"@!" },;
                { "EMISSAO"	,, "Dt. Emissao" 			,"@!" },;
                { "TRANSP"	,, "Transp" 			    ,"@!" },;
                { "NTRANSP"	,, "Nome Transp" 			,"@!" },;
                { "VEND"	,, "Vend" 			        ,"@!" },;
                { "NVEND"	,, "Nome Vend" 			    ,"@!" },;
                { "CONDP"	,, "Cond." 			        ,"@!" },;
                { "NCOND"	,, "Pagamento" 			    ,"@!" },;
                { "DENTR"   ,, "Dt. Entrega"            ,"@!" }}

DbSelectArea("TRB")
TRB->(DbGotop())

//Janela externa
n1 := 450
n2 := 1430

//Janela interna
n3 := 30
n4 := 1
n5 := 219
n6 := 717

//TELA DE MARCAÇÃO PARA AS ETIQUETAS A IMPRIMIR
DEFINE MSDIALOG oDlg1 TITLE "PEDIDOS DE VENDA" From 9,0 To n1,n2 PIXEL
oMark := MsSelect():New("TRB","OK","",aCpoBro,@lInverte,@cMark,{n3,n4,n5,n6},,,,,)
oMark:bMark := {| | Disp()}
oMark:oBrowse:lCanAllmark := .T.
oMark:oBrowse:bAllMark :={|| RdMarkAll("TRB", oMark, cMark, "OK")}

ACTIVATE MSDIALOG oDlg1 CENTERED ON INIT EnchoiceBar(oDlg1,{|| (/*oDlg1:End(),*/ U_KLLCSLD2() )},{|| (oDlg1:End(),CloseTMP())})

Return


//FUNÇÃO PARA MARCAR E DESMARCAR ITENS NO GRID
Static Function Disp()

	RecLock("TRB",.F.)
	If Marked("OK")
		TRB->OK := cMark
	Else
		TRB->OK := ""
	Endif
	MSUNLOCK()
	oMark:oBrowse:Refresh()

Return()


//Função para marcar todos os itens no GRID
Static Function RDMarkAll( _cAlias, oMark, cMarca, cCpoMark )
	Local nRecno
	DbSelectArea( _cAlias )
	nRecno:=Recno()
	DbGoTop()

	Do While !Eof()
		RecLock(_cAlias,.F.)

		If Empty(&(cCpoMark))
			Replace &(cCpoMark) With cMarca
		Else
			Replace &(cCpoMark) With "  "
		EndIf
		MsUnlock()
		DbSkip()
	End
	DbGoTo(nRecno)
	oMark:oBrowse:Refresh()
Return( .T. )


//Fecha tabela temporaria TMP
Static Function CloseTMP()

	oTempTable:Delete()

Return()
