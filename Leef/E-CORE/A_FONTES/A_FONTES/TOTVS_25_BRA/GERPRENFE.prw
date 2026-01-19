#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include 'FWMVCDef.ch'
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : GERPRENFE                                                   ±±
±± Autor     : Leandro - RPO Soluções                                      ±±
±± Data      : 11/10/2022                                                  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Rotina q gera PRE NOTA fiscal de servico                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : Leef tecnologia                                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/ 
User Function GERPRENFE(aNFE)
// Declaracao de variavel
	Local   aCabec      :=  {}
	Local   aLinha      :=  {}
	Local   aItens      :=  {}
	Local   nCont       :=  1
	Local   nItem       :=  "001"
	Local   aSA2        :=  {}
	Local   cProduto    :=  "SERV001"
	Local   cFornec     :=  ""
	Local   cLjFornec   :=  ""
	Local   cCond       :=  ""
	Private cOper       :=  ""
	Private lMsErroAuto :=  .F.
	Private cAccount    :=  ""

	cFilant := FWPesqSM0("M0_FILIAL")

	For nCont := 1 To Len(aNFE)

		// Busca o fornecedor
		aSA2        :=  GetSA2(aNFE[nCont])
		cFornec     :=  aSA2[1]
		cLjFornec   :=  aSA2[2]
		cCond       :=  aSA2[3]

		If cFornec <> 'BLQ'

			// Informe a Account ID
			If Pergunte("SZ3")

				cAccount := MV_PAR01

				DbselectArea("SZ3")
				Dbsetorder()
				Dbgotop()
				If Dbseek(xFilial("SZ3")+cAccount)

					cOper := Z3_OPERD
					bCont := .T.

				Else

					bCont := .F.

				Endif

				If bCont
					
					//If Pergunte("")
					
					
					cProduto := MostraProd(cOper,aNFE[nCont][01],aNFE[nCont][05])


					If Empty(cProduto)

						Aviso('Atenção','Operação cancelada pelo operador. NF ' + aNFE[nCont][01] + ' não sera processda.',{'Ok'},2)
						aCabec  :=  {}
						aLinha  :=  {}
						aItens  :=  {}

					Else

						//cProduto := MV_PAR01

						// Cabecalho
						aAdd(aCabec,{"F1_FILIAL"	,cFilant,	NIL})
						aAdd(aCabec,{"F1_DOC"		,PADR(aNFE[nCont][01],9," "),   NIL})
						aAdd(aCabec,{"F1_SERIE"		,aNFE[nCont][05],   NIL})
						aAdd(aCabec,{"F1_FORNECE"	,cFornec,	        NIL})
						aAdd(aCabec,{"F1_LOJA"		,cLjFornec,	        NIL})
						aAdd(aCabec,{"F1_EMISSAO"	,aNFE[nCont][07],   NIL})
						aAdd(aCabec,{"F1_COND" 		,cCond,	            NIL})
						aAdd(aCabec,{"F1_TIPO"		,"N",		        NIL})
						aAdd(aCabec,{"F1_FORMUL"	,"N",	            NIL})
						aAdd(aCabec,{"F1_ESPECIE"	,"NFS",	            NIL})

						aAdd(aLinha,{"D1_FILIAL"    ,cFilant     		,Nil,Nil})
						aAdd(aLinha,{"D1_ITEM",		nItem				,Nil,Nil})
						aAdd(aLinha,{"D1_COD",		cProduto			,Nil,Nil})
						aAdd(aLinha,{"D1_UM",		Posicione("SB1",1,xFilial("SB1")+cProduto,"B1_UM")	,Nil,Nil})
						aAdd(aLinha,{"D1_QUANT",	1			        ,Nil,Nil})
						aAdd(aLinha,{"D1_VUNIT",	aNFE[nCont][13]	    ,Nil,Nil})
						aAdd(aLinha,{"D1_TOTAL",	aNFE[nCont][13]	    ,Nil,Nil})
						aAdd(aLinha,{"D1_FORNECE"	,cFornec,			,Nil,Nil})
						aAdd(aLinha,{"D1_LOJA"		,cLjFornec,			,Nil,Nil})
						aAdd(aLinha,{"D1_CC"		,CRIAVAR("D1_CC")   ,Nil,Nil})
						aAdd(aLinha,{"D1_EC10D"		,cAccount           ,Nil,Nil})

                        /*
                        aAdd(aLinha,{"D1_BASEISS"	,0,        ,Nil,Nil})
                        aAdd(aLinha,{"D1_VALISS"	,0,        ,Nil,Nil})
                        aAdd(aLinha,{"D1_BASEPIS"	,0,        ,Nil,Nil})
                        */

						aAdd(aLinha,{"AUTDELETA",	"N"                 ,Nil,Nil})

						aAdd(aItens,aLinha)
						aLinha   := {}

						// ExecAuto da pre-nota
						nModulo := 4
						aCabec := FWVetByDic(aCabec,"SF1",.F.)
						aItens := FWVetByDic(aItens,"SD1",.T.)

						DbSelectArea("SF1")
						DbSetOrder(1)
						Dbgotop()
						If !(MsSeek(cFilant+PADR(aNFE[nCont][01],9," ")+PADR(aNFE[nCont][05],3," ")+cFornec+cLjFornec))

							MSExecAuto({|a,b,c,d| Mata140(a,b,c)},aCabec,aItens,3)

							If lMsErroAuto

								MostraErro()
								//Copia o arquivo para pasta de IMPORTADOS
								__CopyFile("XMLNFSE\NAOIMPORTADO\"+aNFE[nCont][45],"XMLNFSE\NAOIMPORTADO\ERRO\"+aNFE[nCont][45])
								FERASE("XMLNFSE\NAOIMPORTADO\"+aNFE[nCont][45])

							Else

								//Copia o arquivo para pasta de IMPORTADOS
								__CopyFile("XMLNFSE\NAOIMPORTADO\"+aNFE[nCont][45],"XMLNFSE\IMPORTADO\"+aNFE[nCont][45])
								FERASE("XMLNFSE\NAOIMPORTADO\"+aNFE[nCont][45])

							Endif

						Else

							Aviso("Atenção","A nota fiscal " + aNFE[nCont][01] + " ja se encontra no sistema.",{"Ok"},2)

							//Copia o arquivo para pasta de IMPORTADOS
							__CopyFile("XMLNFSE\NAOIMPORTADO\"+aNFE[nCont][45],"XMLNFSE\IMPORTADO\"+aNFE[nCont][45])
							FERASE("XMLNFSE\NAOIMPORTADO\"+aNFE[nCont][45])

						Endif

						aCabec  :=  {}
						aLinha  :=  {}
						aItens  :=  {}

					Endif

				Else

					Aviso('Atenção','Account ID não localizado na tabela SZ3.',{'Ok'},2)
					aCabec  :=  {}
					aLinha  :=  {}
					aItens  :=  {}

				Endif

			Else

				Aviso('Atenção','Operação cancelada pelo operador. NF ' + aNFE[nCont][01] + ' não sera processda.',{'Ok'},2)
				aCabec  :=  {}
				aLinha  :=  {}
				aItens  :=  {}

			Endif

		Else

			Aviso('Atenção','Fornecedor de CNPJ ' + aNFE[nCont][33] + ' bloqueado para uso no sistema.',{'Ok'},2)
			aCabec  :=  {}
			aLinha  :=  {}
			aItens  :=  {}

		Endif

	Next


Return

Static Function GetSA2(aDNFE)
// Declaracao de variavel



//##########################################################################################
//INICIO BUSCA FORNECEDOR
//##########################################################################################
	DbselectArea("SA2")
	Dbsetorder(3)

	If Dbseek(xFilial("SA2")+Padr(aDNFE[33],14," "))

		If A2_MSBLQL <> '1'

			aRet := {A2_COD,A2_LOJA,IIF(EMPTY(A2_COND),'001',A2_COND)}

		Else

			aRet := {'BLQ',A2_LOJA,IIF(EMPTY(A2_COND),'001',A2_COND)}

		Endif

	Else


		// BLoqueia o registro para alteração
		If RECLOCK("SA2", .T.)

			cCOD := GETSX8NUM("SA2","A2_COD")
			SA2->A2_FILIAL  :=  xFilial("SA2")
			SA2->A2_COD     :=  cCOD
			SA2->A2_LOJA    :=  '01'

			SA2->A2_CGC     :=  aDNFE[33]
			SA2->A2_INSCRM  :=  aDNFE[34]
			SA2->A2_NOME    :=  aDNFE[35]
			SA2->A2_END     :=  Alltrim(aDNFE[36]) + ',' + Alltrim(aDNFE[37])
			SA2->A2_COMPLEM :=  aDNFE[38]
			SA2->A2_BAIRRO  :=  aDNFE[39]
			SA2->A2_COD_MUN :=  SUBSTR(Alltrim(aDNFE[40]),3,LEN(Alltrim(aDNFE[40])))
			SA2->A2_EST     :=  aDNFE[41]
			SA2->A2_CEP     :=  aDNFE[42]
			SA2->A2_CONTATO :=  aDNFE[43]
			SA2->A2_MSBLQL  :=  '1'

			// Destrava o registro
			MSUNLOCK()
			ConfirmSX8()

			FWExecView('Altetar fornecedor', 'MATA020', MODEL_OPERATION_UPDATE)

		Endif

		DbSelectArea("SA2")
		If SA2->A2_MSBLQL <> '1'

			aRet := {A2_COD,A2_LOJA,IIF(EMPTY(A2_COND),'001',A2_COND)}

		Else

			aRet := {'BLQ',A2_LOJA,IIF(EMPTY(A2_COND),'001',A2_COND)}

		Endif

	Endif

Return aRet



//-----------------------------------------------------------------
// Selecionar o cliente ou fornecedor quando cnpj estiver duplicado
//-----------------------------------------------------------------
Static Function MostraProd( cOperD,cDoc,cSerie )

	Local _lRetorno := .F.
	Local _nOpca    := 0
	Local bOk       := {|| _nOpca:=1, _lRetorno := SXSF_036(), oDlgF:End() }
	Local bCancel   := {|| _nOpca:=0, oDlgF:End() }
	Local _cArqEmp  := ""  //Arquivo temporário com os fornecedores/clientes
	Local _aStruTrb := {}  //Estrutura do temporario
	Local _aBrowse  := {}  //Array do Browse para seleção dos fornecedores/clientes
	//Local aRetEnt   := {}  //Array de retorno com o fornecedor/cliente escolhido

	Private lInverte := .F. //Variaveis para o MsSelect
	Private cMarca   := ""  //Variaveis para o MsSelect
	Private oBrwTrb         //Objeto do MsSelect
	Private oDlgF

	/*
	aAdd( _aStruTrb, { "B1_COD" , "C", TamSX3("B1_COD" )[1] } )
	aAdd( _aStruTrb, { "B1_DESC", "C", TamSX3("B1_DESC")[1] } )
	aAdd( _aStruTrb, { "B1_OK"  , "C", 02 } )

	aAdd( _aBrowse, { "B1_OK"  , "", ""      } )
	aAdd( _aBrowse, { "B1_COD" , "", "Código"} )
	aAdd( _aBrowse, { "B1_DESC", "", "Nome  "} )

	If Select("TRBENT") > 0
		TRBENT->( DbCloseArea() )
	Endif

	_cArqEmp := CriaTrab( _aStruTrb )
	dbUseArea( .T., __LocalDriver, _cArqEmp, "TRBENT" )

	cQry := "SELECT B1_COD,B1_DESC FROM " + RetSQLName("SB1") + " WHERE D_E_L_E_T_ = '' AND B1_COD LIKE '9%' ORDER BY B1_COD "

	cAlias := GetNextAlias()
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),cAlias,.T.,.T.)

	DBSelectArea(cAlias)
	While !Eof()

		RecLock("TRBENT",.T.)

		TRBENT->B1_OK   := " "
		TRBENT->B1_COD  := (cAlias)->B1_COD
		TRBENT->B1_DESC := (cAlias)->B1_DESC

		MsUnlock()

		DBSelectArea(cAlias)
		dbSkip()

	Enddo
	*/
	SB1FIL("9",@_cArqEmp,@_aBrowse,@_aStruTrb)
	cMarca := GetMark( .F., "TRBENT", "B1_OK" ) // Define a marca para o campo
	cEnt   := "Produtos"
	cFProd := SPACE(15)

	Define MsDialog oDlgF Title cEnt +" com a mesma amarração " + cOperD  +"( NFS: "+ cDoc +"/" + cSerie +" )" From C(001),C(001) To C(300),C(600) Pixel

	//@ 2.5,002 SAY OemToAnsi("Selecione o "+ cEnt +" que deseja utilizar")

	oSayV:= TSay():New(042,002,{||"Filtro produto"},oDlgF,,,,,,.T.,,,200,20)
    oGetV:= TGet():New(042,200, { | u | If( PCount() == 0, cFProd, cFProd := u ) },oDlgF,060, 010, "@!",{|u| SB1FIL(cFProd),oBrwTrb:oBrowse:Refresh()  }, 0, 16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,"SB1","cFProd",,,,.T.,.F.)
        

	oBrwTrb := MsSelect():New("TRBENT", "B1_OK" ,"",_aBrowse,@lInverte,@cMarca,{062,001,190,380})
	oBrwTrb:bMark := { || SXSF_036( cMarca ) }
	Eval(oBrwTrb:oBrowse:bGoTop)
	oBrwTrb:oBrowse:Refresh()

	Activate MsDialog oDlgF On Init ( EnchoiceBar( oDlgF, bOk, bCancel,,) ) Centered Valid _lRetorno

	TRBENT->( DbGotop() )

	If _nOpca == 1

		dbSelectArea("TRBENT")
		TRBENT->(dbGoTop())
		Do While TRBENT->( !Eof() )

			If !Empty( TRBENT->B1_OK )//se usuario marcou o registro
				cRet :=  TRBENT->B1_COD
				exit
			EndIf

			TRBENT->( DbSkip() )

		EndDo

	Else
		cRet := ""
	Endif

	If Select("TRBENT") > 0
		DbSelectArea("TRBENT")
		TRBENT->(DbCloseArea())
		Ferase( _cArqEmp + OrdBagExt() )
	Endif

Return( cRet)

Static Function SB1FIL(cFProd,_cArqEmp,_aBrowse,_aStruTrb)

	_aBrowse 	:= {}
	_aStruTrb 	:= {}

	aAdd( _aStruTrb, { "B1_COD" , "C", TamSX3("B1_COD" )[1] } )
	aAdd( _aStruTrb, { "B1_DESC", "C", TamSX3("B1_DESC")[1] } )
	aAdd( _aStruTrb, { "B1_OK"  , "C", 02 } )

	aAdd( _aBrowse, { "B1_OK"  , "", ""      } )
	aAdd( _aBrowse, { "B1_COD" , "", "Código"} )
	aAdd( _aBrowse, { "B1_DESC", "", "Nome  "} )

	If Select("TRBENT") > 0
		TRBENT->( DbCloseArea() )
	Endif

	_cArqEmp := CriaTrab( _aStruTrb )
	dbUseArea( .T., __LocalDriver, _cArqEmp, "TRBENT" )

	cQry := "SELECT B1_COD,B1_DESC FROM " + RetSQLName("SB1") + " WHERE D_E_L_E_T_ = '' AND B1_COD LIKE '" + Alltrim(cFProd) + "%' ORDER BY B1_COD "

	cAlias := GetNextAlias()
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),cAlias,.T.,.T.)

	DBSelectArea(cAlias)
	While !Eof()

		RecLock("TRBENT",.T.)

		TRBENT->B1_OK   := " "
		TRBENT->B1_COD  := (cAlias)->B1_COD
		TRBENT->B1_DESC := (cAlias)->B1_DESC

		MsUnlock()

		DBSelectArea(cAlias)
		dbSkip()

	Enddo

Return
//--------------------------------------------------------------------
// Função para validar que exista somente um fornecedor marcado
//--------------------------------------------------------------------
Static Function SXSF_036()

	Local _lOk  := .F.
	Local _nReg := TRBENT->( Recno() )
	Local _nSel := 0

	DbSelectArea("TRBENT")
	dbGoTop()

	While !TRBENT->( Eof() )
		If !Empty( TRBENT->B1_OK )
			_nSel++
		EndIf
		TRBENT->( dbSkip() )
	End

	If _nSel == 0
		MsgAlert("Nenhum produto selecionado!")
	ElseIf _nSel > 1
		MsgAlert("Selecionar apenas um produto!")
	Else
		_lOk := ( _nSel == 1 )
	EndIf

	TRBENT->( dbGoTo( _nReg ) )

	oBrwTrb:oBrowse:Refresh()

Return _lOk
