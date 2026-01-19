//Bibliotecas
#Include "Protheus.ch"
#INCLUDE "RWMAKE.CH"
#Include "Topconn.ch"
#INCLUDE "tbiconn.ch"

//Constantes
#Define STR_PULA    Chr(13)+Chr(10)
 

/*/ FwNoAccent
Função que Tirar Acentos de uma String sendo "Case Sensitive", mante´m o Caixa(alto/Baixa)
@param cString  ( Campo Caractere/Texto)
@example

  FwNoAccent(cString)

@return cTexto, Variável que é retornada (Sem Acentos em formato txt)
/*/

/*/{Protheus.doc} zArrToTxt
Função que exporta um array para Texto
@author Atilio
@since 21/08/2015
@version 1.0
    @param aAuxiliar, Array, Array com os dados que serão impressos
    @param lQuebr, Lógico, Define se a cada posição do array, quebra o texto
    @param cArqGera, Caracter, Arquivo a ser gerado com o conteúdo do array
    @example
    u_zArrToTxt(aArray, .T., "E:\teste_aux.txt")
    @return cTextoAux, Variável que é retornada (contendo o array em formato txt)
/*/
User Function zArrToTxt(aAuxiliar, lQuebr, cArqGera)
    Local cTextoAux := ""
    Local nLimite       := 63000 //Forçando o tamanho máximo a 63.000 bytes
    Local nLinha        := 0
    Local nColuna       := 0
    Local nNivel        := 0
    Default aAuxiliar   := {}
    Default lQuebr  := .T.
    Default cArqGera    := ""
     
    //Se tiver linhas para serem processadas
    If Len(aAuxiliar) > 0
        //Percorrendo o Array
        For nLinha := 1 To Len(aAuxiliar)
            fImprArray(aAuxiliar[nLinha], @cTextoAux, nNivel, lQuebr, nLimite, nLinha)
        Next
         
        //Se não tiver em branco, gera o arquivo
        If !Empty(cArqGera)
            MemoWrite(cArqGera, cTextoAux)
        EndIf
    EndIf
Return cTextoAux
 
/*---------------------------------------------------------------------*
 | Func:  fImprArray                                                   |
 | Autor: Daniel Atilio                                                |
 | Data:  21/08/2015                                                   |
 | Desc:  Função que gera a linha do arquivo (recursivamente)          |
 *---------------------------------------------------------------------*/
 
Static Function fImprArray(xDadAtu, cTextoAux, nNivel, lQuebr, nLimite, nPosicao)
    Local cEspac := Space(nNivel)
    Local nColuna := 0
     
    //Finaliza o laço
    If Len(cTextoAux) >= nLimite
        Return
    EndIf
     
    //Se o tipo for numérico
    If ValType(xDadAtu) == "N"
        cTextoAux += cEspac+"["+StrZero(nPosicao, 4)+"][Type:N] "+cValToChar(xDadAtu) + Iif(lQuebr, STR_PULA, '')
     
    //Se for Data
    ElseIf ValType(xDadAtu) == "D"
        cTextoAux += cEspac+"["+StrZero(nPosicao, 4)+"][Type:D] "+dToC(xDadAtu) + Iif(lQuebr, STR_PULA, '')
         
    //Se for Array
    ElseIf ValType(xDadAtu) == "A"
        cTextoAux += cEspac+"["+StrZero(nPosicao, 4)+"][Type:A]" + Iif(lQuebr, STR_PULA, '')
        nNivel++
        //Percorrendo o Array
        For nColuna := 1 To Len(xDadAtu)
            fImprArray(xDadAtu[nColuna], @cTextoAux, nNivel, lQuebr, nLimite, nColuna)
        Next
     
    //Se for Lógico
    ElseIf ValType(xDadAtu) == "L"
        cTextoAux += cEspac+"["+StrZero(nPosicao, 4)+"][Type:L] "+cValToChar(xDadAtu) + Iif(lQuebr, STR_PULA, '')
     
    //Senão, apenas mostra o conteúdo (Memo, Char, etc)
    Else
        cTextoAux += cEspac+"["+StrZero(nPosicao, 4)+"][Type:"+ValType(xDadAtu)+"] "+Alltrim(xDadAtu) + Iif(lQuebr, STR_PULA, '')
    EndIf
Return


/*/
Função Usada na Validacao do inicialisador Padro - DICIONARIO campo C6_SALDO - Virtual
@author Daniel Assis
@since  04/05/2017
@version 1.0
    u_V_C6SALDO()
    @return _RetSaldo
/*/
User Function V_C6SALDO()
Local _RetSaldo := 0
// Local x := 0
//Local _msgASSIS := ""
IF "MATA4"$FUNNAME() .and. alltrim(FUNNAME())<>"MATA416"
//   _msgASSIS := " Inicializador do Campo C6_SALDO "+STR_PULA+" Chamado pelo :"+alltrim(FUNNAME())+STR_PULA
//   For x := 1 to Len(ProcName())
//           _msgASSIS += 'PROCNAME( ' + str(x) + ') = ' + ProcName(x)+STR_PULA
//   Next
//   _msgASSIS += ' INCLUI =  ' + iif(INCLUI,".T.",".F.")+STR_PULA
//   MsgStop(_msgASSIS) 
   IF !INCLUI
      _RetSaldo:=(SC6->C6_QTDVEN - SC6->C6_QTDENT)
   endif
endif      
Return(_RetSaldo)


User Function S_TEMTK()
// Função chamada via Validação do Campo M-> C6_QTDVEN
// Parametros M->C6_PRODUTO,M->C6_QTDVEN
Local aArea := GetArea()
// Local _PrgChm := FunName()
Local _QTDB := 0 
Local _QTDAC := 0
Local _Produto := ""
Local _Qtdven  := 0
_Produto := aCols[n,GdFieldPos("C6_PRODUTO")]
_Qtdven  := aCols[n,GdFieldPos("C6_QTDVEN")]
//Alert('Entrou na Func.Usuario S_TEMTK. ')
//Alert('Irá Procurar o Conteudo = ' + _Produto)
if INCLUI
  DbSelectArea("SB1")      
  DbSetOrder(1)            
  DbGoTop()
  If DbSeek(xFilial("SB1")  + _Produto)
     if SB1->B1_tipo = 'SV' .AND. SB1->B1_IRRF='S'
        if MSGYESNO( "Este Item de Serviço tem IRRF e exige uma Natureza que calcule IRRF" + STR_PULA + ;
                 "Quer Alterar a Natureza para 1010021?" , "Serviço com IRRF" )
           M->C5_NATUREZ := "1010021"
        endif   
     elseif SB1->B1_tipo = 'SV' 
         MsgInfo( "Este Item é de Serviço! Verifique a Natureza ! " , "Item de Serviço " )
     endif
  endif
endif
DbSelectArea("SB2")      
DbSetOrder(1)            
DbGoTop()
If DbSeek(xFilial("SB2")  + _Produto)
 While !EOF() .and. (SB2->B2_COD=_Produto)
    if SB2->B2_LOCAL<>'EX'
       dbSkip()
       loop
    endif 
    _QTDB += (SB2->B2_QATU - (SB2->B2_RESERVA + SB2->B2_QEMP + SB2->B2_QACLASS))
    _QTDAC += SB2->B2_QACLASS
	dbSkip()
 enddo
 if _Qtdven > _QTDB
    MsgInfo('Quantidade em estoque insuficiente(EX). ', "VERIFICAÇÃO ESTOQUE")
    if _QTDAC > 0
       if ( _QTDAC + _QTDB) >= _Qtdven
          MsgInfo('1- Existem Quantidades a Endereçar/Classificar.' + chr(13) + chr(10) + 'Com estas Quantidades pode atender o Item ', "VERIFICAÇÃO ESTOQUE")
       else
          MsgInfo('2- Existem Quantidades a Endereçar/Classificar. ' + chr(13) + chr(10) + 'Mas mesmo assim insuficiente para atender o Item' , "VERIFICAÇÃO ESTOQUE")
       endif   
    endif
 endif
else 
    MsgInfo('Item Sem Movimento - Qtd. insuficiente(EX). ', "VERIFICAÇÃO ESTOQUE")
endif
RestArea( aArea )
return(.t.)


user Function PegaUltN()
Local cQuery := ""
Local aRetornar := ""
Local aArea := GetArea()
cQuery := " SELECT A2_COD FROM " + RetSqlName("SA2") // Atualizado em 19/08 - Cristiano Oliveira (SOLUTIO IT)
cQuery += " WHERE (D_E_L_E_T_ <> '*') AND (ISNUMERIC(A2_COD) > 0) "
cQuery += " ORDER BY A2_COD "
MemoWrit("ETQNF01.sql",cQuery)
dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB1", .F., .T.)
COUNT TO nRecCount
If nRecCount == 0
Else
    dbSelectArea("TRB1")
	dbGoTop()
	While !EOF()
    	aRetornar := strzero(val(TRB1->A2_COD)+1,6)
		dbSelectArea("TRB1")
		dbSkip()
    EndDo
endif
DBSELECTAREA("TRB1")
USE	
RestArea( aArea )
return(aRetornar)


User function VCNTT(_cParam1)
local oDlg2
Local aArea := GetArea()
Local CodCli := ""
Local LojCli := ""
Local nNomeCliente := ""
local cQuery := ""
Local aTrab := {}
Local aCampos :={}

Private TRB	 := GetNextAlias() //Alias Tabela Temporária

if _cParam1 = "SA1"
  CodCli := SA1->A1_COD 
  LojCli := SA1->A1_LOJA 
  nNomeCliente := SA1->A1_NOME 
elseif _cParam1 = "SA2"
  CodCli := SA2->A2_COD 
  LojCli := SA2->A2_LOJA 
  nNomeCliente := SA2->A2_NOME 
elseif _cParam1 = "SA4"
  CodCli := SA4->A4_COD 
  LojCli := "    "
  nNomeCliente := SA4->A4_NOME 
endif
// MsgAlert('Recebeu CodCli=' + CodCli + ' LojCli=' + LojCli ,' ATENCAO ') 
AADD(aTrab,{ "zCARGO","C", 30, 0 })
AADD(aTrab,{ "zCONTATO","C", 20, 0 })
AADD(aTrab,{ "zDDD"  ,"C", 3, 0 })
AADD(aTrab,{ "zFONE1" ,"C", 15, 0 })
AADD(aTrab,{ "zFONE2" ,"C", 15, 0 })
AADD(aTrab,{ "zCELULAR" ,"C", 15, 0 }) 
AADD(aTrab,{ "zEMAIL" ,"C", 30, 0 })

//cArqDBF0 := CriaTrab( aTrab, .T. )
//Use &cArqDBF0 Alias "TRB" Exclusive New

//-------------------
//Criação do objeto
//-------------------
If (Select(TRB) > 0)
    oTempTRB:Delete()
EndIf
oTempTRB := FWTemporaryTable():New( TRB, aTrab )
oTempTRB:AddIndex("01", { _aTemp[1][1] } )	
oTempTRB:Create()


nopcao:=0
// ,SDC.DC_LOCALIZ,
cQuery := "SELECT DISTINCT AC8.AC8_CODENT, SU5.U5_CONTAT AS CONTATO,SU5.U5_DDD AS DDD,SU5.U5_CELULAR AS CELULAR,SU5.U5_FCOM1 AS FONE1,SU5.U5_FCOM2 AS FONE2,SU5.U5_EMAIL AS EMAIL, "
cQuery += " (SELECT TOP (100) PERCENT UM_DESC AS WCARGO "
cQuery += " FROM dbo.SUM010 AS ZUM "
cQuery += " WHERE (D_E_L_E_T_ = ' ') AND (UM_CARGO = SU5.U5_FUNCAO)) AS CARGO "
cQuery += " FROM "+RetSqlName('AC8')+" AS AC8 LEFT OUTER JOIN "
cQuery += " "+RetSqlName('SU5')+" AS SU5 ON SU5.U5_CODCONT=AC8.AC8_CODCON " 
cQuery += " WHERE AC8.D_E_L_E_T_ <> '*' "
cQuery += "   AND SU5.D_E_L_E_T_ <> '*' "
cQuery += "   AND LEFT(AC8.AC8_CODENT,10) = '" + (CodCli+LojCli) + "' "
cQuery += "   AND AC8.AC8_ENTIDA = '" + _cParam1 + "' "

//Criar alias temporário
MemoWrit("VCNTT.sql",cQuery)
dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TRB1", .F., .T.)
COUNT TO nRecCount
If nRecCount > 0
   dbSelectArea("TRB1")
   dbGoTop()
   While !EOF()
		DbSelectarea(TRB)
		(TRB)->(DBAppend()) //RECLOCK( TRB, .T. )
		(TRB)->zCARGO    := left(TRB1->CARGO,20)
		(TRB)->zCONTATO  := TRB1->CONTATO
		(TRB)->zDDD      := TRB1->DDD
		(TRB)->zFONE1    := TRB1->FONE1
		(TRB)->zFONE2    := TRB1->FONE2
		(TRB)->zCELULAR  := TRB1->CELULAR
		(TRB)->zEMAIL    := TRB1->EMAIL
		(TRB)->(DBCommit()) //TRB->(MSUNLOCK())
		dbSelectArea("TRB1")
		dbSkip()
	EndDo
	AADD(aCampos,{"zCARGO"   ,"CARGO" })
	AADD(aCampos,{"zCONTATO" ,"CONTATO" })
	AADD(aCampos,{"zDDD"     ,"DDD"})
	AADD(aCampos,{"zFONE1"    ,"FONE 1"  })
	AADD(aCampos,{"zFONE2"    ,"FONE 2"  })
	AADD(aCampos,{"zCELULAR"  ,"CELULAR"  })
	AADD(aCampos,{"zEMAIL"  ,"EMAIL"  })
    dbSelectArea(TRB)
    (TRB)->(dbGoTop())
    DEFINE MSDIALOG oDlg2 TITLE "Contatos " + nNomeCliente  FROM 100, 1  TO 500, 640 COLORS 0, 16777215 PIXEL
	@ 010,010 TO 170,320 BROWSE TRB FIELDS aCampos
    @ 180,010 BUTTON '&Ok' SIZE 35 ,15 ACTION  (nopcao := 1, oDlg2:End()) Of oDlg2 PIXEL
	ACTIVATE DIALOG oDlg2 CENTERED
else 
    MsgAlert('NAO EXISTEM CONTATOS PARA ' + nNomeCliente  ,' ATENCAO ') 
endif 
TRB->(dbCloseArea())
TRB1->(dbCloseArea())	
RestArea( aArea )
return   



User Function UsuDtHr()
Local cCodUser := RetCodUsr() //Retorna o Codigo do Usuario
Local cNamUser := UsrRetName( cCodUser )//Retorna o nome do usuario 
Local _Usu_atual := ""
_Usu_atual := alltrim(cNamUser) + "-" + dtoc(date()) + "-" + left(time(),8)
return(_Usu_atual)


User Function TBpr_ATIVA(cTab)
Private lRet := .t.
if len(alltrim(cTab))>0

   lRet:=iif(POSICIONE('DA0', 1, xFilial('DA0') +cTab, 'DA0_ATIVO')='1',.T.,.F.)
   if !lRet
       MsgAlert('Tabela de Preço INATIVA( '+cTab+' ) ',' ATENCAO ') 
   endif
endif 
Return(lRet)



User Function xconsumo(_cParam)   
Local aRotAdic :={} 
Local bPre := {||}   // {||MsgAlert('Chamada antes da função')}
Local bOK  := {||.T.} // {||MsgAlert('Chamada ao clicar em OK'), .T.}
Local bTTS  := {||} // {||MsgAlert('Chamada durante transacao')}
Local bNoTTS  := {||} // {||MsgAlert('Chamada após transacao'))}    
Local aButtons := {}//adiciona botões na tela de inclusão, alteração, visualização e exclusao
Local bMSGALE := {|| U_CMSG() }
Private cString := "SZ6"
// Private cProduto := _cParam
aadd(aButtons,{ 'PRODUTO', bMSGALE  , 'Teste', 'Botão Teste' }  ) //adiciona chamada no aRotina
aadd(aRotAdic,{ "Adicional","U_Adic", 0 , 6 })
dbSelectArea("SZ6")
dbSetOrder(1)
AxCadastro(cString, "Consumiveis/Equipamento", "U_DelOk()", "U_COK()", aRotAdic, bPre, bOK, bTTS, bNoTTS, , , aButtons, , )  
Return(.T.)                        

User Function CMSG()   
 MsgAlert('Teste')
Return 

User Function DelOk()   
 MsgAlert("Chamada antes do delete") 
Return 

User Function COK() 
if INCLUI    
    // MsgAlert("Clicou botao OK na inclusao") 
else  
   // MsgAlert("Clicou botao OK na alteracao") 
endif   
Return .t.      

User Function Adic()    
MsgAlert("Rotina adicional") 
Return

User Function XML_NCM(_cNfe,_cProduto)
Local _Xretorno := "XXXXX.XX.XX"
Local _SF2CHAVE:= ""
Local _cXMLNFE :=""
Local cProduto :=""
Local cNcm :=""
Local nX
	DbSelectArea("SF2")      
	SF2->(DbSetOrder(1))
	SF2->(DbGotop())
	if SF2->(DbSeek(xFilial("SF2")  + _cNfe ))
		_SF2CHAVE:=SF2->F2_CHVNFE
	else	
		MsgAlert("Nao N.NFe : " + _cNfe + " no SF2")
		Return(_Xretorno)
	endif	
	USE SPED050 ALIAS TMPQRY SHARED NEW VIA "TOPCONN" 
	IF NetErr() 
		TMPQRY->(DbCloseArea())
		MsgAlert("Erro na Abertura da Tabela SPED050")
		Return(_Xretorno)
	Endif 
	DBSetIndex("DOCCHV050")
	Dbselectarea("TMPQRY")
	TMPQRY->(DbSetOrder(1))
	TMPQRY->(DbGotop())
	if TMPQRY->(DbSeek(_SF2CHAVE))
		_cXMLNFE:=TMPQRY->XML_ERP
	else
		TMPQRY->(DbCloseArea())
//		MsgAlert("Nao achou Chave "+ _SF2CHAVE +" no SPED050, da nota " + _cNfe)
		Return(_Xretorno)
	endif
	TMPQRY->(DbCloseArea())
	cBuffer:=_cXMLNFE
	U_GRAVA_XML_TXT(_cXMLNFE,_cNfe)
	cFile := "C:\TEMP\"+_cNfe+".XML"
	Private nHdl := fOpen(cFile,0)
	If nHdl == -1
		MsgAlert("Erro na Abertura do XML -> "+ cFile )
		If FERASE(cFile) == -1
			MsgAlert("Erro ao tentar Apagar o XML -> "+ cFile )
		endif
		Return(_Xretorno)
	Endif
	nTamFile := fSeek(nHdl,0,2)
	fSeek(nHdl,0,0)
	cBuffer  := Space(nTamFile)                // Variavel para criacao da linha do registro para leitura
	nBtLidos := fRead(nHdl,@cBuffer,nTamFile)  // Leitura  do arquivo XML
	fClose(nHdl)
	If FERASE(cFile) == -1
		MsgAlert("Erro ao tentar Apagar o XML -> "+ cFile )
	endif
	cAviso := ""
	cErro  := "" 
    cTipoXML := ""
	cBuffer := StrTran(cBuffer,"nm:","") //retira o 'nm:' do cbuffer. variavel que armazena a leitura do xml - david j g paiva 01/02/16
	oNfe := XmlParser(cBuffer,"_",@cAviso,@cErro)
    If Type("oNFe:_procEventoNFe")<> "U"
        cTipoXML:=oNFe:_procEventoNFe:_evento:_InfEvento:_tpEvento:TEXT
        if alltrim(cTipoXML) = "110110"
           cTipoXML+= " Carta de Correção" 
        endif                   
        if alltrim(cTipoXML) = "110111"
           cTipoXML+= " - Cancelamento " 
        endif                   
		MsgAlert("Estrutura do XML Não está ok, XML de " + cTipoXML)
		Return(_Xretorno)
	endif
	Private oNF
    If Type("oNFe:_NfeProc")<> "U"
		oNF := oNFe:_NFeProc:_NFe
    Else
		oNF := oNFe:_NFe
    Endif
	Private oDet       := oNF:_InfNfe:_Det
	oDet := IIf(ValType(oDet)=="O",{oDet},oDet)
	For nX := 1 To Len(oDet)
		cProduto:=Right(AllTrim(oDet[nX]:_Prod:_cProd:TEXT),20)
		if alltrim(cProduto) == alltrim(_cProduto)
			cNCM:=IIF(&("Type('oDet[' + alltrim(str(nX,3)) +']:_Prod:_NCM')=='U'"),space(12),oDet[nX]:_Prod:_NCM:TEXT)
			_Xretorno:=cNCM
		endif		
//		MsgAlert("Leitura do XML, Produto " + cProduto + " Com o NCM = " + cNCM)
	Next nX
Return(_Xretorno)


User Function _gExcl(_dINICIO,_dFINAL)
if Valtype(_dINICIO) <> "U" .and. Valtype(_dFINAL) <> "U"
	if _dFINAL<_dINICIO
		MsgAlert("Data Final Menor que Data Inicial")
		Return
	endif
	Processa( {|| A_Excel(_dINICIO,_dFINAL) }, "Aguarde...", "NCM/XML... ",.F.)
else	
	MsgAlert("Faltou Parametros")
endif	
Return                                       

Static Function A_Excel(_sdINICIO,_sdFINAL)
Local aArea		:= GetArea()
Local nCountNFE  //inserido este blocoDefault 
Local cQuery		:= ""
Local oFWMsExcel
Local oExcel
Local _xNX := 0
Local xNFE_T:=""
Local xNFE_SerT:=""
Local cArquivo	:= GetTempPath()+'zNFEExcl.xml'
cQuery := " SELECT SF2.F2_DOC AS NFISCAL, SF2.F2_SERIE AS SERIE_NF, SD2.D2_ITEM AS SEQ_ITEM, SD2.D2_COD AS COD_PROD, SF2.F2_DUPL AS DUPLICATA, " + STR_PULA 
cQuery += " SF2.F2_EMISSAO AS EMISSAO, SF2.F2_CLIENTE AS COD_CLI,SF2.F2_VEND1 AS COD_VEND, " + STR_PULA
cQuery += " YEAR(SF2.F2_EMISSAO) AS ANO, MONTH(SF2.F2_EMISSAO) AS MES, SA1.A1_NOME AS NOME_CLI, " + STR_PULA
cQuery += " SA1.A1_NREDUZ AS NOM_RED_CLI, SA1.A1_END AS ENDERECO,SA1.A1_CEP AS CEP, " + STR_PULA
cQuery += " SA1.A1_MUN AS MUNICIPIO, SA1.A1_CGC AS CNPJ, SA1.A1_EST AS UF, " + STR_PULA
cQuery += " CASE SUBSTRING(SA1.A1_CGC, 9, 4) WHEN SA1.A1_LOJA THEN 'NAO' ELSE 'SIM' END AS LOJA_DIFERENTE, " + STR_PULA
cQuery += " SA3.A3_NREDUZ AS VENDEDOR,  " + STR_PULA
cQuery += " SD2.D2_QUANT AS QTD_NF, SD2.D2_LOTECTL AS LOTE, SD2.D2_PRCVEN AS UNITARIO_NF,  " + STR_PULA
cQuery += " SD2.D2_NUMSERI AS N_SERIE, SD2.D2_DTVALID AS VALIDADE,  " + STR_PULA
cQuery += " SD2.D2_TOTAL AS SUB_TOTAL_ITEM, SD2.D2_CF AS CFOP_NF_ITEM, SD2.D2_VALFRE AS FRETE,  " + STR_PULA
cQuery += " SD2.D2_TES AS TES_NF_ITEM, SB1.B1_DESC AS PRODUTO, SB1.B1_POSIPI AS CLASS_FISCAL,  " + STR_PULA
cQuery += " SB1.B1_ORIGEM, SBM.BM_DESC AS LINHA, SZ3.Z3_DESCRIC AS F_MATERIAL, SF4.F4_DUPLIC AS GERA_FIN,  " + STR_PULA
cQuery += " SF4.F4_TEXTO AS DESCRICAO_TES, SD2.D2_TIPO AS TIPO_D, " + STR_PULA
cQuery += " SUBSTRING('JANFEVMARABRMAIJUNJULAGOSETOUTNOVDEZ',(3*MONTH(SF2.F2_EMISSAO))-2,3) AS N_MES, " + STR_PULA 
cQuery += " SD2.D2_PEDIDO AS PEDIDO, " + STR_PULA 
cQuery += " (SD2.D2_VALFRE + SD2.D2_TOTAL) AS TOTAL_ITEM, SD2.D2_CUSTO1 AS CUSTO, SD2.D2_ESTOQUE AS MOV_EST, " + STR_PULA  
cQuery += " SD2.D2_LOCAL AS ARMAZEM, SD2.D2_PRUNIT AS UNIT_REAL, SD2.D2_DESCON AS DESCO_UNIT, SF2.F2_IDCCE AS CCE " + STR_PULA 
cQuery += " FROM  dbo.SF2010 AS SF2 INNER JOIN " + STR_PULA 
cQuery += " dbo.SA1010 AS SA1 ON SF2.F2_CLIENTE = SA1.A1_COD RIGHT OUTER JOIN " + STR_PULA 
cQuery += " dbo.SA3010 AS SA3 ON SF2.F2_VEND1 = SA3.A3_COD INNER JOIN " + STR_PULA 
cQuery += " dbo.SD2010 AS SD2 ON SF2.F2_DOC = SD2.D2_DOC AND SF2.F2_SERIE = SD2.D2_SERIE INNER JOIN " + STR_PULA 
cQuery += " dbo.SB1010 AS SB1 ON SD2.D2_COD = SB1.B1_COD INNER JOIN " + STR_PULA 
cQuery += " dbo.SBM010 AS SBM ON SB1.B1_GRUPO = SBM.BM_GRUPO INNER JOIN " + STR_PULA 
cQuery += " dbo.SZ3010 AS SZ3 ON SB1.B1_FAMMAT = SZ3.Z3_COD INNER JOIN " + STR_PULA 
cQuery += " dbo.SF4010 AS SF4 ON SD2.D2_TES = SF4.F4_CODIGO " + STR_PULA 
cQuery += " WHERE (SF2.D_E_L_E_T_ = ' ') AND (SF2.F2_SERIE='1  ') AND (SD2.D_E_L_E_T_ = ' ') AND (SB1.D_E_L_E_T_ = ' ') " + STR_PULA 
cQuery += " AND (SBM.D_E_L_E_T_ = ' ') AND (SA1.D_E_L_E_T_ = ' ') AND (SF4.D_E_L_E_T_ = ' ') " + STR_PULA  
cQuery += " AND (SA3.D_E_L_E_T_ = ' ') AND (SD2.D2_TIPO <> 'D') " + STR_PULA 
if Valtype(_sdINICIO) <> "U" .and. Valtype(_sdFINAL) <> "U"
	cQuery += " AND D2_EMISSAO>='"+Dtos(_sdINICIO)+"' AND " 
	cQuery += " D2_EMISSAO<='"+Dtos(_sdFINAL)+"' " + STR_PULA
endif
// cQuery += " ORDER BY SF2.F2_DOC,SF2.F2_SERIE,SD2.D2_ITEM,SD2.D2_COD " + STR_PULA
cQuery += " UNION ALL " + STR_PULA
cQuery += " SELECT SF1.F1_DOC AS NFISCAL, SF1.F1_SERIE AS SERIE_NF, SD1.D1_ITEM AS SEQ_ITEM, SD1.D1_COD AS COD_PROD, SF1.F1_DUPL AS DUPLICATA, SF1.F1_DTDIGIT AS EMISSAO, SF1.F1_FORNECE AS COD_CLI, SF2.F2_VEND1 AS COD_VEND, " + STR_PULA
cQuery += " YEAR(SF1.F1_EMISSAO) AS ANO, MONTH(SF1.F1_EMISSAO) AS MES, SA1.A1_NOME AS NOME_CLI, SA1.A1_NREDUZ AS NOM_RED_CLI, SA1.A1_END AS ENDERECO, SA1.A1_CEP AS CEP,  " + STR_PULA
cQuery += " SA1.A1_MUN AS MUNICIPIO, SA1.A1_CGC AS CNPJ, SA1.A1_EST AS UF, CASE SUBSTRING(SA1.A1_CGC, 9, 4) WHEN SA1.A1_LOJA THEN 'NAO' ELSE 'SIM' END AS LOJA_DIFERENTE,  " + STR_PULA
cQuery += " SA3.A3_NREDUZ AS VENDEDOR, SD1.D1_QUANT AS QTD_NF, SD1.D1_LOTECTL AS LOTE, SD1.D1_VUNIT * - 1 AS UNITARIO_NF,  " + STR_PULA
cQuery += " SD1.D1_LOTECTL AS N_SERIE,  SD1.D1_DTVALID AS VALIDADE, SD1.D1_TOTAL * - 1 AS SUB_TOTAL_ITEM, SD1.D1_CF AS CFOP_NF_ITEM, SD1.D1_VALFRE * - 1 AS FRETE,  " + STR_PULA
cQuery += " SD1.D1_TES AS TES_NF_ITEM, SB1.B1_DESC AS PRODUTO, SB1.B1_POSIPI AS CLASS_FISCAL, SB1.B1_ORIGEM, SBM.BM_DESC AS LINHA, SZ3.Z3_DESCRIC AS F_MATERIAL, SF4.F4_DUPLIC AS GERA_FIN,  " + STR_PULA
cQuery += " SF4.F4_TEXTO AS DESCRICAO_TES, SD1.D1_TIPO AS TIPO_D, SUBSTRING('JANFEVMARABRMAIJUNJULAGOSETOUTNOVDEZ', (3 * MONTH(SF1.F1_EMISSAO)) - 2, 3) AS N_MES, SD1.D1_PEDIDO AS PEDIDO,  " + STR_PULA
cQuery += " ((SD1.D1_VALFRE + SD1.D1_TOTAL) * - 1) AS TOTAL_ITEM, (SD1.D1_VUNIT * - 1) AS CUSTO, SF4.F4_ESTOQUE AS MOV_EST,  " + STR_PULA
cQuery += " SD1.D1_LOCAL AS ARMAZEM, (SD1.D1_VUNIT * - 1) AS UNIT_REAL, (SD1.D1_DESC * - 1) AS DESCO_UNIT, SF1.F1_IDCCE AS CCE " + STR_PULA
cQuery += " FROM dbo.SF1010 AS SF1 INNER JOIN " + STR_PULA
cQuery += " dbo.SD1010 AS SD1 ON SF1.F1_DOC = SD1.D1_DOC AND SF1.F1_SERIE = SD1.D1_SERIE INNER JOIN " + STR_PULA
cQuery += " dbo.SF2010 AS SF2 ON SF2.F2_DOC = SD1.D1_NFORI AND SF2.F2_SERIE = SD1.D1_SERIORI INNER JOIN " + STR_PULA
cQuery += " dbo.SA1010 AS SA1 ON SF2.F2_CLIENTE = SA1.A1_COD INNER JOIN " + STR_PULA
cQuery += " dbo.SA3010 AS SA3 ON SF2.F2_VEND1 = SA3.A3_COD INNER JOIN " + STR_PULA
cQuery += " dbo.SB1010 AS SB1 ON SD1.D1_COD = SB1.B1_COD INNER JOIN " + STR_PULA
cQuery += " dbo.SZ3010 AS SZ3 ON SB1.B1_FAMMAT = SZ3.Z3_COD INNER JOIN " + STR_PULA
cQuery += " dbo.SBM010 AS SBM ON SB1.B1_GRUPO = SBM.BM_GRUPO INNER JOIN " + STR_PULA
cQuery += " dbo.SF4010 AS SF4 ON SD1.D1_TES = SF4.F4_CODIGO " + STR_PULA
cQuery += " WHERE (SF1.D_E_L_E_T_ = ' ') AND (SD1.D_E_L_E_T_ = ' ') AND (SF1.F1_TIPO = 'D') AND (SF2.D_E_L_E_T_ = ' ')  " + STR_PULA
cQuery += " AND (SA1.D_E_L_E_T_ = ' ') AND (SA3.D_E_L_E_T_ = ' ') AND (SB1.D_E_L_E_T_ = ' ') AND  " + STR_PULA
cQuery += " (SBM.D_E_L_E_T_ = ' ') AND (SF4.D_E_L_E_T_ = ' ') AND (SD1.D1_TIPO = 'D') " + STR_PULA
if Valtype(_sdINICIO) <> "U" .and. Valtype(_sdFINAL) <> "U"
	cQuery += "AND SF1.F1_DTDIGIT>='"+Dtos(_sdINICIO)+"' AND "
	cQuery += "SF1.F1_DTDIGIT<='"+Dtos(_sdFINAL)+"' " + STR_PULA
endif
//cQuery += " ORDER BY SF1.F1_DOC,SF1.F1_SERIE,SD1.D1_ITEM,SD1.D1_COD"

cQuery += " ORDER BY NFISCAL,SERIE_NF,SEQ_ITEM,COD_PROD " 

// MsgAlert("Irá Executa a Funcao ASR_QRYEXCL, Com a Query: " +  STR_PULA + cQuery )
// Pegando os dados
// TCQuery cQuery New Alias "QRYPRO"

dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"QRYPRO", .F., .T.)
COUNT TO nCountNFE
//	MsgAlert("Total de Registros : " +  str(nCountNFE) )
	ProcRegua(nCountNFE)
	//Criando o objeto que irá gerar o conteúdo do Excel
	oFWMsExcel := FWMSExcel():New()
	oFWMsExcel:AddworkSheet("Vendas")
	//  ASSIS BLOCK		//Criando a Tabela
	oFWMsExcel:AddTable("Vendas","Faturamento")
	//  ASSIS BLOCK		//Criando Colunas
	oFWMsExcel:AddColumn("Vendas","Faturamento","NFISCAL",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","SERIE_NF",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","DUPLICATA",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","EMISSAO",1,4)
	oFWMsExcel:AddColumn("Vendas","Faturamento","COD_CLI",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","COD_VEND",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","ANO",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","MES",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","NOME_CLI",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","NOM_RED_CLI",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","ENDERECO",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","CEP",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","MUNICIPIO",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","CNPJ",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","UF",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","LOJA_DIFERENTE",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","VENDEDOR",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","SEQ_ITEM",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","COD_PROD",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","QTD_NF",2)
	oFWMsExcel:AddColumn("Vendas","Faturamento","LOTE",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","UNITARIO_NF",3,2)
	oFWMsExcel:AddColumn("Vendas","Faturamento","N_SERIE",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","VALIDADE",1,4)
	oFWMsExcel:AddColumn("Vendas","Faturamento","SUB_TOTAL_ITEM",1,2)
	oFWMsExcel:AddColumn("Vendas","Faturamento","CFOP_NF_ITEM",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","FRETE",1,2)
	oFWMsExcel:AddColumn("Vendas","Faturamento","TES_NF_ITEM",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","PRODUTO",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","CLASS_FISCAL",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","B1_ORIGEM",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","LINHA",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","F_MATERIAL",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","GERA_FIN",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","DESCRICAO_TES",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","TIPO_D",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","N_MES",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","PEDIDO",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","TOTAL_ITEM",3,2)
	oFWMsExcel:AddColumn("Vendas","Faturamento","CUSTO",3,2)
	oFWMsExcel:AddColumn("Vendas","Faturamento","MOV_EST",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","ARMAZEM",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","UNIT_REAL",3,2)
	oFWMsExcel:AddColumn("Vendas","Faturamento","DESCO_UNIT",3,2)
	oFWMsExcel:AddColumn("Vendas","Faturamento","CCE",1,1)
	oFWMsExcel:AddColumn("Vendas","Faturamento","NCM_XML",1,1)
	//Criando as Linhas... Enquanto não for fim da query
	Dbselectarea("QRYPRO")
	DbGoTop()
	X_NCM :={}
	Do Whil !(QRYPRO->(eof()))
			IF xNFE_T <> QRYPRO->NFISCAL
				xNFE_T 		:=QRYPRO->NFISCAL
				xNFE_SerT 	:=QRYPRO->SERIE_NF
				// MsgAlert("Registro -> No Do whil "+ str(QRYPRO->(Recno())) + " nota " + xNFE_T )
				X_NCM  	:={}
				X_ncm 	:= U_XML_NF_NCM(xNFE_T,xNFE_SerT)
				Dbselectarea("QRYPRO")
				_xNX:=1
				Do Whil (QRYPRO->NFISCAL = xNFE_T) .and. (QRYPRO->SERIE_NF = xNFE_SerT)
					w_ncm:="XXXX.XX.XX"
					for _xNX:=1 to len(x_ncm)
						if alltrim(X_NCM[_xNX,1])=alltrim(QRYPRO->COD_PROD)
							w_ncm:=X_NCM[_xNX,2]
						endif
					Next _xNX
					IncProc('Leitura da NF-e : ' + xNFE_T)
					oFWMsExcel:AddRow("Vendas","Faturamento",{;
					QRYPRO->NFISCAL, ;
					QRYPRO->SERIE_NF, ;
					iif(Empty(QRYPRO->DUPLICATA),"SEM DP",QRYPRO->DUPLICATA), ;
					stod(QRYPRO->EMISSAO), ;
					QRYPRO->COD_CLI, ;
					QRYPRO->COD_VEND, ;
					QRYPRO->ANO, ;
					QRYPRO->MES, ;
					QRYPRO->NOME_CLI, ;
					QRYPRO->NOM_RED_CLI, ;
					QRYPRO->ENDERECO, ;
					QRYPRO->CEP, ;
					QRYPRO->MUNICIPIO, ;
					QRYPRO->CNPJ, ;
					QRYPRO->UF, ;
					QRYPRO->LOJA_DIFERENTE, ;
					QRYPRO->VENDEDOR, ;
					QRYPRO->SEQ_ITEM, ;
					QRYPRO->COD_PROD, ;
					QRYPRO->QTD_NF, ;
					iif(EMPTY(QRYPRO->LOTE),'S/LOTE',QRYPRO->LOTE), ;
					QRYPRO->UNITARIO_NF, ;
					iif(EMPTY(QRYPRO->N_SERIE),'S/NS',QRYPRO->N_SERIE), ;
					iif(EMPTY(QRYPRO->VALIDADE),stod('19000101'),stod(QRYPRO->VALIDADE)), ;
					QRYPRO->SUB_TOTAL_ITEM, ;
					QRYPRO->CFOP_NF_ITEM, ;
					QRYPRO->FRETE, ;
					QRYPRO->TES_NF_ITEM, ;
					QRYPRO->PRODUTO, ;
					QRYPRO->CLASS_FISCAL, ;
					QRYPRO->B1_ORIGEM, ;
					QRYPRO->LINHA, ;
					QRYPRO->F_MATERIAL, ;
					QRYPRO->GERA_FIN, ;
					QRYPRO->DESCRICAO_TES, ;
					QRYPRO->TIPO_D, ;
					QRYPRO->N_MES, ;
					QRYPRO->PEDIDO, ;
					QRYPRO->TOTAL_ITEM, ;
					QRYPRO->CUSTO, ;
					QRYPRO->MOV_EST, ;
					QRYPRO->ARMAZEM, ;
					QRYPRO->UNIT_REAL, ;
					QRYPRO->DESCO_UNIT, ;
					iif(EMPTY(QRYPRO->CCE),'S/CCe',QRYPRO->CCE), ;
					w_ncm ;
					})
					
					//Pulando Registro
					
					QRYPRO->(DbSkip())
				Enddo
			ENDIF
	Enddo
	//Ativando o arquivo e gerando o xml

	oFWMsExcel:Activate()
	oFWMsExcel:GetXMLFile(cArquivo)
		
	//Abrindo o excel e abrindo o arquivo xml
	oExcel:= MsExcel():New() 			//Abre uma nova conexão com Excel
	oExcel:WorkBooks:Open(cArquivo) 	//Abre uma planilha
	oExcel:SetVisible(.T.) 				//Visualiza a planilha
	oExcel:Destroy()					//Encerra o processo do gerenciador de tarefas

	QRYPRO->(DbCloseArea())
	RestArea(aArea)

Return(Nil)


User Function XML_NF_NCM(_cNfe,_cSerNfe)
Local _Xretorno := {}
Local _SF2CHAVE:= ""
Local _SF1CHAVE:= ""
Local _cXMLNFE :=""
Local cProduto :=""
Local cNcm :=""
Local nX
	DbSelectArea("SF2")      
	SF2->(DbSetOrder(1))
	SF2->(DbGotop())
	if SF2->(DbSeek(xFilial("SF2")  + _cNfe + _cSerNfe))
		_SF2CHAVE:=SF2->F2_CHVNFE
	else	
		DbSelectArea("SF1")      
		SF1->(DbSetOrder(1))
		SF1->(DbGotop())
		if SF1->(DbSeek(xFilial("SF1")  + _cNfe +  _cSerNfe))
			_SF1CHAVE:=SF1->F1_CHVNFE
		ELSE	
			MsgAlert("Nao N.NFe : " + _cNfe + " no SF2/SF1")
		ENDIF
		Return(_Xretorno)
	endif	
	USE SPED050 ALIAS TMPQRY SHARED NEW VIA "TOPCONN" 
	IF NetErr() 
		TMPQRY->(DbCloseArea())
		MsgAlert("Erro na Abertura da Tabela SPED050")
		Return(_Xretorno)
	Endif 
	DBSetIndex("DOCCHV050")
	Dbselectarea("TMPQRY")
	TMPQRY->(DbSetOrder(1))
	TMPQRY->(DbGotop())
	IF LEN(ALLTRIM(_SF2CHAVE))>0
		if TMPQRY->(DbSeek(_SF2CHAVE))
			_cXMLNFE:=TMPQRY->XML_ERP
		else
			TMPQRY->(DbCloseArea())
			Return(_Xretorno)
		endif
	ELSE
		if TMPQRY->(DbSeek(_SF1CHAVE))
			_cXMLNFE:=TMPQRY->XML_SIG
		else
			TMPQRY->(DbCloseArea())
			Return(_Xretorno)
		endif
	ENDIF
	TMPQRY->(DbCloseArea())
	cBuffer:=_cXMLNFE
//	U_GRAVA_XML_TXT(_cXMLNFE,_cNfe)
//	cFile := "C:\TEMP\"+_cNfe+".XML"
//	Private nHdl := fOpen(cFile,0)
//	If nHdl == -1
//		MsgAlert("Erro na Abertura do XML -> "+ cFile )
//		If FERASE(cFile) == -1
//			MsgAlert("Erro ao tentar Apagar o XML -> "+ cFile )
//		endif
//		Return(_Xretorno)
//	Endif
//	nTamFile := fSeek(nHdl,0,2)
//	fSeek(nHdl,0,0)
//	cBuffer  := Space(nTamFile)                // Variavel para criacao da linha do registro para leitura
//	nBtLidos := fRead(nHdl,@cBuffer,nTamFile)  // Leitura  do arquivo XML
//	fClose(nHdl)
//	If FERASE(cFile) == -1
//		MsgAlert("Erro ao tentar Apagar o XML -> "+ cFile )
//	endif

	cAviso := ""
	cErro  := "" 
    cTipoXML := ""
	cBuffer := StrTran(cBuffer,"nm:","") //retira o 'nm:' do cbuffer. variavel que armazena a leitura do xml - david j g paiva 01/02/16
	oNfe := XmlParser(cBuffer,"_",@cAviso,@cErro)
    If Type("oNFe:_procEventoNFe")<> "U"
        cTipoXML:=oNFe:_procEventoNFe:_evento:_InfEvento:_tpEvento:TEXT
        if alltrim(cTipoXML) = "110110"
           cTipoXML+= " Carta de Correção" 
        endif                   
        if alltrim(cTipoXML) = "110111"
           cTipoXML+= " - Cancelamento " 
        endif                   
		MsgAlert("Estrutura do XML Não está ok, XML de " + cTipoXML)
		Return(_Xretorno)
	endif
	Private oNF
    If Type("oNFe:_NfeProc")<> "U"
		oNF := oNFe:_NFeProc:_NFe
    Else
		oNF := oNFe:_NFe
    Endif
	Private oDet       := oNF:_InfNfe:_Det
	oDet := IIf(ValType(oDet)=="O",{oDet},oDet)
	For nX := 1 To Len(oDet)
		cProduto:=Right(AllTrim(oDet[nX]:_Prod:_cProd:TEXT),20)
		cNCM:=IIF(&("Type('oDet[' + alltrim(str(nX,3)) +']:_Prod:_NCM')=='U'"),space(12),oDet[nX]:_Prod:_NCM:TEXT)
		AADD(_Xretorno,{cProduto,cNCM})
	Next nX
Return(_Xretorno)


User Function GRAVA_XML_TXT(_Cconteudo,_Cnfe)
Local _Dec_Grv 	:= _Cnfe + ".XML"
Local _Dir_Grv  := "C:\TEMP"
Local _Arq_Grv  := _Dir_Grv + "\" + _Dec_Grv
Local hhdl
if valtype(_Cconteudo) == "U"
   MsgInfo( "Falta parametro com conteudo para Gravar no log" )
   Return
elseif len(alltrim(_Cconteudo))<=0
   MsgInfo( "Falta Dados no conteudo para Gravar no log" )
   Return
endif
if ! ExistDir(_Dir_Grv)  
   nRet := MakeDir( _Dir_Grv)
   if nRet != 0
      MsgInfo( "Não foi possível criar o diretório "+_Dir_Grv+" . Erro: " + cValToChar( FError() ) )
      Return
   endif
endif     
hdl := FCreate(_Arq_Grv, 0)
FWrite(hdl,_Cconteudo+STR_PULA)
FClose(hdl)
Return


User Function LogZ9(_cOrigem,_cAcao,_cTipop)
Local    _aArea := GetArea()
	DbSelectArea("SZ9")
    RecLock("SZ9",.T.)
    SZ9->Z9_FILIAL := xFilial("SZ9")
    SZ9->Z9_USUARIO :=UsrRetName( RetCodUsr ())
    SZ9->Z9_DATA := date()
    SZ9->Z9_HORA := time()
    SZ9->Z9_ORIGEM := _cOrigem
    SZ9->Z9_TIPOP := _cTipop
    SZ9->Z9_ACAO := _cAcao
    MsUnlock()
    RestArea(_aArea)
Return Nil

User Function ASRGRVLOG(c_cAlias,c_cOrigem,c_cTIPOP,c_cAcao)
Local aArea := GetArea()
Local x := 0
Local xacao :=""
Private aCampASR := {}
Private _cSX3 	:= GetNextAlias()

OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,_cSX3,"SX3",Nil,.F.)
lOpen := Select(_cSX3) > 0
If (lOpen)
  dbSelectArea(_cSX3)
  (_cSX3)->(dbSetOrder(1)) 
  (_cSX3)->(dbSeek(c_cAlias))
  While ( !(_cSX3)->(Eof()) .And. &("(_cSX3)->X3_ARQUIVO") == c_cAlias )
        If (&("(_cSX3)->X3_CONTEXT") <> 'V')
         Aadd(aCampASR, { &("(_cSX3)->X3_CAMPO"), &("(_cSX3)->X3_TIPO"), &("(_cSX3)->X3_TAMANHO"), &("(_cSX3)->X3_DECIMAL"),&("(_cSX3)->X3_TITULO") } )
      Endif
    (_cSX3)->(DBSkip())
   EndDo
Endif
(_cSX3)->(dbCloseArea())


/*dbSelectArea("SX3")
dbSetOrder(1)
dbSeek(c_cAlias)
While !EOF() .And. (x3_arquivo == c_cAlias)
      If SX3->X3_context <> 'V'
         Aadd(aCampASR, { SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL,SX3->X3_TITULO } )
      Endif
      dbSkip()
EndDO
*/

                                 
 // Verifica se há alguma alteração
 if c_cTIPOP="ALTERA"
	For x := 1 To Len(aCampASR)
		If &(c_cAlias+"->"+aCampASR[x,1]) <> &("M->"+aCampASR[x,1])
      		cCampoAtu:=&(c_cAlias+"->"+aCampASR[x,1])
			cMemorAtu:=&("M->"+aCampASR[x,1])
          	//xacao:=c_cAlias + " Campo " + alltrim(aCampASR[x,1]) + " de:"+cCampoAtu+ " -> "+cMemorAtu
          	// #20297. Alterado devido a erro na gravacao do log. Mauro - Solutio. 29/06/2018.
          	xacao:=c_cAlias + " Campo " + alltrim(aCampASR[x,1]) + " de:"+Iif(ValType(cCampoAtu) == 'C',cCampoAtu, AllTrim( STR(cCampoAtu)))+ " -> "+ Iif(ValType(cMemorAtu) == 'C', cMemorAtu, AllTrim( STR(cMemorAtu)))
			// LogZ9(_cOrigem,_cAcao,_cTipop)
			U_LogZ9(c_cOrigem,xacao,c_cTIPOP)
		Endif 
	next
 elseif c_cTIPOP="DELETE"
	U_LogZ9(c_cOrigem,c_cAcao,c_cTIPOP)
 endif

Restarea(aArea)

Return Nil
