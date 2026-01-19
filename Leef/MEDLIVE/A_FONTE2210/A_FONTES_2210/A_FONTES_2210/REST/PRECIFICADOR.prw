#Include "TOTVS.CH"
#include "TBICONN.ch"
#include "PROTHEUS.ch"
#Include "RESTFUL.CH"
#Include "RWMAKE.CH"
#Include "TOPCONN.CH"

WSRESTFUL PRECIFICADOR DESCRIPTION "Geração de preço dos produtos"
	WSMETHOD POST GERAPRECO DESCRIPTION "Realiza a definição de preço de um produto/cliente" PATH "/gerapreco"
END WSRESTFUL

WSMETHOD POST GERAPRECO WSSERVICE PRECIFICADOR
	Local lOk		:= .T.
	Local cBody		:= ::GetContent()
	Local cUaNum    := ""
	Local nIndex    := 0
    Local aRet      := {}
    Local nPreco    := 0

	Private oJson

	::SetContentType("application/json") //Define o tipo de retorno do metodo
	If !FWJsonDeserialize(cBody,@oJson) //Converte a estrutura Json em Objeto
		lOk := .F.
		SetRestFault(99, "Nao foi possivel processar a estrutura Json." )
	Else
		If (oJson:FILIAL <> '0101')
		    RpcClearEnv()
		    RpcSetType(3)
		    RPCSetEnv("01", oJson:FILIAL,"","","FAT","", {})
		EndIf

        DBSelectArea("SB1")
        DBSetOrder(1)
        DBSeek(xFilial("SB1") + PadR(oJson:CODIGO, TamSx3('B1_COD')[1]))

        If !Found()
            SetRestFault(10, "Produto Não Encontrado!")
            Return .F.
        EndIf

        DBSelectArea("SA1")
        DBSetOrder(1)
        DBSeek(xFilial("SA1") + PadR(oJson:CODCLIENTE, TamSx3('A1_COD')[1]) + oJson:LOJA)

        If !Found()
            SetRestFault(20, "Cliente Não Encontrado!")
            Return .F.
        EndIf

        aRet := MMNew(SA1->A1_COD, SA1->A1_LOJA)

        Do Case
            Case SA1->A1_CLASVEN == 'A'
                nPreco := aRet[1][1]
            Case SA1->A1_CLASVEN == 'B'
                nPreco := aRet[1][2]
            Case SA1->A1_CLASVEN == 'C'
                nPreco := aRet[1][3]
            Case SA1->A1_CLASVEN == 'D'
                nPreco := aRet[1][4]
            Case SA1->A1_CLASVEN == 'E'
                nPreco := aRet[1][5]
        EndCase

		::SetStatus(200)
		::SetResponse('{')
		::SetResponse('"errorCode": "0",' )
		::SetResponse('"errorMessage": ' + CHR(34) + "Processo finalizado." + CHR(34) + "," )
        ::SetResponse('"dados": ' + FWJsonSerialize(aRet[1], .T., .T.) + ",")
        ::SetResponse('"preco": ' + cValToChar(nPreco) + ",")
        ::SetResponse('"cliente": ' + CHR(34) + RTRIM(SA1->A1_NOME) + CHR(34) + ",")
        ::SetResponse('"memorial": ' + FWJsonSerialize(aRet[2], .T., .T.))
		::SetResponse('}')
	EndIf
Return( lOk )

Static Function MMNew(pCCli,pCLoj)   // retorna preços por faixa.
	Local aRet
	Local aArray      := {}
	Local nX          := 0
	Local nPos        := 0
	Local nPreco      := 0
	Local aPlanilhas  := {}
	Local aPlanilhaB  := {} //para considerar credito presumido e produtos gen?icos
	Local nI
	Local _xi
	Local p13
	local cb1cod      :=SB1->B1_COD
	local filsb1      :=xfilial("SB1")
    Private nbQuantid := 1
    Private nbPrUniVen := 0
	Private cArqMemo  := ""
	Private lDirecao  := .T.
	Private nQualCusto:= 1
	Private cProg     := "R430"
	Private aMarge    :={}
	t11memcalc:={}  // zera memoria de calculo
	if MaFisFound()
		MaFisEnd()
	endif
	DBSelectArea("SB1")
	DBSetOrder(1)
	DBSeek(filsb1+cb1cod)
    
    //nbPrUniVen:= SB1->B1_MPRCMIN

	cTes := MaTesInt(2,"01",pCCli,pCLoj,"C",SB1->B1_COD)
	// -- inicio de calculo fiscal
	p13:=IF(.F.,pCCli+pCLoj,"")
	MaFisIni( pCCli,;             // 1-Codigo Cliente/Fornecedor
        pCLoj,;          // 2-Loja do Cliente/Fornecedor
        "C",;           // 3-C:Cliente , F:Fornecedor
        "N",;           // 4-Tipo da NF
        sa1->a1_tipo,;    // 5-Tipo do Cliente/Fornecedor
        Nil,;           // 6-Relacao de Impostos que suportados no arquivo
        Nil,;           // 7-Tipo de complemento
        Nil,;           // 8-Permite Incluir Impostos no Rodape .T./.F.
        Nil,;           // 9-Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
        "MATA461",;             // 10-Nome da rotina que esta utilizando a funcao
        Nil,;           // 11-Tipo de documento
        Nil,;                // 12-Especie do documento
        p13)   // 13- Codigo e Loja do Prospect
        //
        MaFisAdd( SB1->B1_COD,;       // 01-Codigo do Produto ( Obrigatorio )
        cTes,;           // 02-Codigo do TES ( Opcional )
        nbQuantid,;         // 03-Quantidade ( Obrigatorio )
        nbPrUniVen,;         // 04-Preco Unitario ( Obrigatorio )
        0,;        // 05-Valor do Desconto ( Opcional )
        "",;          // 06-Numero da NF Original ( Devolucao/Benef )
        "",;       // 07-Serie da NF Original ( Devolucao/Benef )
        0,;          // 08-RecNo da NF Original no arq SD1/SD2
        0,;           // 09-Valor do Frete do Item ( Opcional )
        0,;           // 10-Valor da Despesa do item ( Opcional )
        0,;           // 11-Valor do Seguro do item ( Opcional )
        0,;           // 12-Valor do Frete Autonomo ( Opcional )
        Round(nbQuantid*nbPrUniVen,4),;  // 13-Valor da Mercadoria ( Obrigatorio )
        0)
	//
	aTab := {{},{}}
	aTab2 := {{},{}}
	If SB1->B1_MFPRECO == "2"//pre? standard
		aPlanilhas := StrToKarr( GetMV( "FS_PLANIL2" ), ";" )
		aPlanilhaB := StrToKarr( GetMV( "FS_PLANB2" ), ";" )
	Else //ultimo preco  ou default
		aPlanilhas := StrToKarr( GetMV( "FS_PLANILH" ), ";" )
		aPlanilhaB := StrToKarr( GetMV( "FS_PLANB" ), ";" )
	Endif
	For nI := 1 To Len( aPlanilhas )
		AADD( aTab[01], aPlanilhas[nI] )
	Next
	For nI := 1 To Len( aPlanilhaB )
		AADD( aTab2[01], aPlanilhaB[nI] )
	Next
	aADD(aTab[02],Transform(0,"@e 99,999,999.99999"))
	aADD(aTab[02],Transform(0,"@e 99,999,999.99999"))
	aADD(aTab[02],Transform(0,"@e 99,999,999.99999"))
	aADD(aTab[02],Transform(0,"@e 99,999,999.99999"))
	aADD(aTab[02],Transform(0,"@e 99,999,999.99999"))
	aADD(aTab2[02],Transform(0,"@e 99,999,999.9999"))
	aADD(aTab2[02],Transform(0,"@e 99,999,999.9999"))
	aADD(aTab2[02],Transform(0,"@e 99,999,999.99999"))
	aADD(aTab2[02],Transform(0,"@e 99,999,999.99999"))
	aADD(aTab2[02],Transform(0,"@e 99,999,999.99999"))
	aRet:=array(Len(aTab[01]))
	afill(aRet,0)
	For _xi := 1 to Len(aTab[01])
		aArray := {}
		nX     := 0
		nPos   := 0
		nPreco := 0
		lDirecao   := .T.
		nQualCusto := 1
		cProg      := "R430"
		Pergunte("MTC010",.F.)
		dbselectarea("SB1")
		dbsetorder(1)
		dbseek(filsb1+cb1cod)
		cArqMemo := aTab[01,_xi]
		aArray   := u_MC010Forma("SB1",SB1->(RecNo()),98, nil, nil, .F. )  // FB107FAT
		If ValType(aArray) <> "A"
			aArray := {}
		Endif
		// -- preco final
		nPos  := aScan(aArray,{|x| "@" $ x[03] })
		If nPos > 0
			nPreco := aArray[nPos,6]
		EndIf
		aRet[_xi]:= nPreco
	Next
	if MaFisFound()
		MaFisEnd()
	endif
Return { aRet, aArray }
