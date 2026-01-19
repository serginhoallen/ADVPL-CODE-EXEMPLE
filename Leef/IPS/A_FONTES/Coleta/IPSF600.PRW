#Include "Protheus.Ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ IPSF600  ³ Autor ³ Fernando Mazzarolo    ³ Data ³22/09/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ CDC - Cessao Direito Certificado                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ SEM PARAMETROS                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PETROQUIMICA DO SUL                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function IPSF600()

Local aCores		:= {	 { "ZK1_STATUS = 'A'" ,"ENABLE"     },;	  
							 { "ZK1_STATUS = 'E'" ,"DISABLE"    }}    

Private cCadastro	:= "Cessao Direito Certificados"                          

Private aRotina		:= { { "Pesquisar"      ,"AxPesqui"   ,0,1},;
						 { "Visualizar"     ,"U_PSF600Mnt",0,2},;
						 { "Inclui"         ,"U_PSF600Mnt",0,3},;
						 { "Alterar"        ,"U_PSF600Mnt",0,4},;
						 { "Excluir"        ,"U_PSF600Mnt",0,5},;
						 { "Cta Pagar"      ,"U_PSF600Mnt",0,6},;
						 { "Legenda"        ,"U_LegPSF600",0,7} }


ZK1->( DbSetOrder( 1 ) )

mBrowse( 6,1,22,75,"ZK1",,,,,, aCores)

Return

/*
--------------------------------------------------------------------------------------------
*/

User Function PSF600Mnt( cAlias, nReg, nOpcx )

//-- Genericas
Local nCntFor		:= 0
//-- Enchoice
Local aVisual		:= {} 
Local aAltera		:= {}
Local aButtons		:= {}
Local nOpca			:= 0
Local oEnch
//-- Dialog
Local oDlgEsp
//-- GetDados
Local aNoFields	    := {}
Local nUsado        := 0
//-- Controle de dimensoes de objetos
Local aObjects		:= {}
Local aInfo			:= {}
//-- Enchoice 
Private aTela[0][0]
Private aGets[0]
//-- GetDados
Private aHeader := {}
Private aCols	 := {}
Private aPosObj := {}
Private oGetD
                                      
//Rodape
Private nQtdCertif := 0



//-- Configura variaveis da Enchoice
RegToMemory( cAlias, nOpcx==3 ) // pega todos os dados que está nesse registro.


//////Validacoes
If M->ZK1_STATUS = "E" .And. nOpcx >= 3 .And. nOpcx <= 5
	Iw_MsgBox("CDC Finalizada.","Cessao Direito Certificado","INFO")
	Return()
EndIf



// Campos que irao aparecer na GetDados
// aAdd( aVisual, 'XXX_XXXX')
 

//Incluindo Botoes na Enchoice
aADD(aButtons, {"PENDENTE", { || U_F600Certif( oGetD , oDlgEsp ) } , "Certificados" })


//-- Campos que nao irao aparecer na GetDados
aAdd( aNoFields, 'ZK2_FILIAL')
aAdd( aNoFields, 'ZK2_NUM'   )
//aAdd( aNoFields, 'ZF6_STATUS')

//-- Configura variaveis do aHeader do aCols
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("ZK1")
Do While ( !Eof() .And. SX3->X3_ARQUIVO == "ZK1" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
		aAdd( aVisual , { TRIM(SX3->X3_CAMPO) } )
	EndIf
	DbSelectArea("SX3")
	DbSkip()
EndDo       

DbSeek("ZK2")
Do While ( !Eof() .And. SX3->X3_ARQUIVO == "ZK2" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
		If aScan(aNoFields, AllTrim(SX3->X3_CAMPO)) = 0
			nUsado++
			aAdd(aHeader,{	TRIM(X3Titulo())		,;
							TRIM(SX3->X3_CAMPO)		,;
								 SX3->X3_PICTURE	,;
								 SX3->X3_TAMANHO	,;
								 SX3->X3_DECIMAL	,;
								 SX3->X3_VALID		,;
								 SX3->X3_USADO		,;
								 SX3->X3_TIPO		,;
								 SX3->X3_ARQUIVO	,;
								 SX3->X3_CONTEXT } )
		EndIf
	EndIf
	DbSelectArea("SX3")
	DbSkip()
EndDo       





// carrega os dados para o aCols
n := 0
DbSelectArea('ZK2')
DbSetOrder(1) // Filial + Cod + Item
DbSeek(xFilial("ZK2")+M->ZK1_NUM )
While !Eof() .And. ZK2->ZK2_FILIAL + ZK2->ZK2_NUM == xFilial("ZK2") + M->ZK1_NUM
	n++
	aAdd(aCols,Array(nUsado+1)) // Carrego a posicao do aCols como NIL
	For nCntFor := 1 To nUsado
		If ( aHeader[nCntFor][10] != "V" ) // Pego campo somente que eh REAL
			aCols[Len(aCols)][nCntFor] := FieldGet(FieldPos(aHeader[nCntFor][2]))
		Else // Se for campo virtual inicializa com conteudo do campo
			aCols[Len(aCols)][nCntFor] := CriaVar(aHeader[nCntFor][2])
		EndIf
	Next
	aCols[Len(aCols)][Len(aHeader)+1] := .F. // Marco a linha como NAO deletado
	DbSkip()
EndDo

n:=1
//-- Inicializa o item da getdados se a linha estiver em branco.
If Len( aCols ) == 1 .And. Empty( GDFieldGet( 'ZK2_NUM', 1 ) ) // Retorna o conteudo do campo
  	GDFieldPut( 'ZK2_SEQ'  , StrZero(1,Len(ZK2->ZK2_SEQ)), 1 ) // Coloca no campo o seu conteudo
EndIf







//***********************************************
//**** Somatorio da Qtd dos Certificados
//***********************************************	
nPosQtd    := aScan(aHeader,{|x| AllTrim(x[2]) == "ZK2_QUANT" })
nQtdCertif := 0   
aEval( aCols,{ |X| nQtdCertif += Iif( aTail(X), 0 , X[ nPosQtd ] ) } )	 
    

//oSay1:SetText(Transform(nQtdCertif,"@E 999,999,999.99"))
//oGetD:oBrowse:Refresh()






If nOpcx == 6 // Inclusao da Integracao Financeira - faz uma validacao antes 

	//***********************************************
	//**** Somatorio da Qtd dos Certificados
	//***********************************************	
	//nPosQtd    := aScan(aHeader,{|x| AllTrim(x[2]) == "ZK2_QUANT" })
  	//nQtdCertif := 0   
	//aEval( aCols,{ |X| nQtdCertif += Iif( aTail(X), 0 , X[ nPosQtd ] ) } )	 
    
                
    If nQtdCertif <> M->ZK1_QTDTOT
		Alert( "Quantidade total(Cabecalho): " + cValtochar(M->ZK1_QTDTOT) + " é diferente do somatorio das quantidade dos certificados(Itens): " + cValToChar(nQtdCertif) + " ! Verifique! CDC nao foi encerrado!" )    	
    	Return
    EndIf
EndIf



//-- Dimensoes padroes
aSize := MsAdvSize()
AAdd( aObjects, { 100, 045, .T., .T. } ) // -- Coordenadas do Caecalho (enchoice)
AAdd( aObjects, { 100, 055, .T., .T. } ) // -- Coordenadas do GetDados
AAdd( aObjects, { 100, 015, .T., .T. } ) // -- Coordenadas do Rodape
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)

nOpcMenu := If(nOpcx=6,2,nOpcx)
cFieldOk := IIF(nOpcx==3 .or. nOpcx == 4,"U_PSF600CpoOK()","")

Define MsDialog oDlgEsp Title cCadastro From aSize[7],00 To aSize[6],aSize[5] Pixel // -- Monta a Janela maior onde montara o Enchoice e o GetDados

	//-- Monta a enchoice.
	oEnch     := MsMGet():New("ZK1"  ,nReg      ,nOpcMenu    , , , , ,aPosObj[1]    ,,3,,,,,,.T.)
    //-- Parametros MsMGet(): 1-Alias, 2-Recno(),3-Opcao Menu,4,5,6,7

	oGetD := MSGetDados():New(aPosObj[ 2, 1 ], aPosObj[ 2, 2 ],aPosObj[ 2, 3 ], aPosObj[ 2, 4 ], nOpcMenu,'U_PSF600LinOk','U_PSF600TudOk','+ZK2_SEQ' ,    .T.,      ,       ,      ,9999,cFieldOk,         ,       ,      ,    )
	//-- Parametros MsGetDados(            nT,              nL,             nB,              nR,     nOpc,       cLinhaOk,        cTudoOk,   cIniCpos,lDeleta,aAlter,nFreeze,lEmpty,nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd)


	@ aPosObj[ 3, 1 ]      , aPosObj[ 3, 2 ] To aPosObj[ 3, 3 ], aPosObj[ 3, 4 ] Label " Certificados " Pixel Of oDlgEsp
	@ aPosObj[ 3, 1 ] + 010, aPosObj[ 3, 2 ] + 050 Say "Quantidade Total: " Pixel
	@ aPosObj[ 3, 1 ] + 010, aPosObj[ 3, 2 ] + 150 Say oSay1 PROMPT Transform(nQtdCertif,"@E 999,999,999.99") Pixel


Activate MsDialog oDlgEsp On Init EnchoiceBar(oDlgEsp                     ,{||nOpca:=1, If( oGetD:TudoOk(),oDlgEsp:End(),nOpca := 0)},{||oDlgEsp:End()},,aButtons )
                               // EnchoiceBar(1-Objeto da Janela Principal,2-Sera executado se pressionado Ok                           ,3-Botao Cancela  ,,5-Para acrescentar botoes na barra

If nOpcx != 2

	If nOpcA == 1
		
		If __lSX8  // RETORNA .T. SE ALGUM CAMPO TEM NUMERACAO AUTOMATICA
			ConfirmSX8() // CONFIRMA O INCREMENTO +1 NO NUMERADOR AUTOMATICO
		EndIf

		//ROTINA DE GRAVACAO
		PSF600Grv( nOpcx )
	
	Else
		If __lSX8
			RollbackSX8() // CANCELA O INCREMENTO +1 NO NUMERADOR AUTOMATICO
		EndIf
	Endif
EndIf

Return(nOpca)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³PSF600LinoK ³ Autor ³ Frm                ³ Data ³05/04/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacoes da linha da GetDados                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´*/
User Function PSF600LinOk()

Local lRet := .T.

//LOCAL cCODMOT := M->ZF5_CODMOT
//LOCAL cLOJMOT := M->ZF5_LOJMOT
//LOCAL nPCODMUN:= AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_CODMUN"}) //PEGO A POSIÇÃO DO MUNICIPIO NO ACOLS
//LOCAL cMUNCOL := aCOLS[n,nPCODMUN] //PASSO O COD. MUNICIPIO PARA VALIDAÇÃO

//-- Nao avalia linhas deletadas.
If	!GDDeleted( n ) // Retorna se a Linha esta deletada, (n) Linha da posicao do GetDados

	//-- Analisa se ha itens duplicados na GetDados.
	//lRet := GDCheckKey( { 'ZF6_CERTIF' }, 4 ) // Vereifica se nao ha chave duplicada, 4 -> Mensagem padrao

EndIf                                                                          


//***********************************************
//**** Somatorio da Qtd dos Certificados
//***********************************************	
nPosQtd    := aScan(aHeader,{|x| AllTrim(x[2]) == "ZK2_QUANT" })
nQtdCertif := 0   
aEval( aCols,{ |X| nQtdCertif += Iif( aTail(X), 0 , X[ nPosQtd ] ) } )	 
    

oSay1:SetText(Transform(nQtdCertif,"@E 999,999,999.99"))
oGetD:oBrowse:Refresh()

Return(lRet)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³PSF600TudOk³ Autor ³ Frm                  ³ Data ³05/04/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao Geral                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PSF600TUDoK()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function PSF600TudOk()

	Local lRet := .T.
	//Local nPosQtd := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZF6_QTDE"  } )
	//Local nPosArm := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZF6_ARMAZ" } )

	//Local nPosDeletado := Len(aHeader)+1
	//Local cUpDate      := ""
	//Local nPosItem     := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_ITEM" })
	//Local nScan        := 0
	/////////////////////////////
	
	//-- Analisa se os campos obrigatorios da Enchoice foram informados.
	lRet := Obrigatorio( aGets, aTela )
	//-- Analisa se os campos obrigatorios da GetDados foram informados.
	
	//-- Analisa o linha ok.
	If lRet
		lRet := U_PSF600LinOk()
	EndIf
	//-- Analisa se todas os itens da GetDados estao deletados.
	If lRet .And.;
	   Ascan( aCols, { |x| x[ Len( x ) ] == .F. } ) == 0 // ASCAN: LOCALIZA UM CONTEUDO DNTRO DE UM ARRAY, RETORNA A POSICAO DA LOCALIZACAO
		Help( ' ', 1, 'OBRIGAT2')
		lRet := .F.
	EndIf
	

	//***********************************************
	//**** Somatorio da Qtd dos Certificados
	//***********************************************	
  	//nQtdCertif := 0   
	//Retorna na Variavel , a Soma de todas as Quantidades 
	//aEval( aCols,{ |X| nQtdCertif += Iif( aTail(X), 0 , X[ nPosQtd ] ) } )	 


	//If nQtdCertif > 0 .And. nQtdCertif <> M->ZF5_QBRUTA
	 //	MsgAlert( "Quantidade Bruta: "+ cValtochar( M->ZF5_QBRUTA ) + " diferente da Quantidade de Certificados Coletados: " + cValtochar(nQtdCertif) )
	 //	lRet := .f.
	//EndIf


	
Return( lRet )




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³PSF600CpoOK³ Autor ³ FRM            ³ Data ³09/09/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao DE CAMPO NA GETDADOS                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PSF600CpoOK()                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

USER FUNCTION PSF600CpoOK()

LOCAL lRet    := .T.   
LOCAL cCampo  := READVAR()	//PEGO O CAMPO QUE ESTA SENDO LIDO NO ACOLS (M->ZF6_CAMPO)
LOCAL cValCpo := ""			//VALOR DO CAMPO EM MEMORIA QUE ESTOU POSICIONADO 
Local aArea   := GetArea()    
Local nPosCert:= aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZK2_CERTIF"  } )                                                                            

IF "ZK2_CERTIF" $ cCAMPO

	//PASSO O VALOR DO CAMPO QUE ESTOU VALIDANDO
	cValCpo := &cCampo
	
	IF !Empty(cValCpo) //NAO ESTA VAZIO!!!
			
		cQuery := "SELECT ZK1_NUM "
		cQuery += "FROM " + RetSQLName("ZK1") + " ZK1, "  + RetSQLName("ZK2") + " ZK2 " 
		cQuery += "	WHERE 	ZK2_CERTIF = '" + cVALCPO       + "' AND "	   
		cQuery += " 		ZK2_FILIAL = '" + xFILIAL("ZK2")+ "' AND " 
		cQuery += " 		ZK1_NUM     = ZK2_NUM   AND "               
		cQuery += " 		ZK1_FORNEC  = '" + M->ZK1_FORNEC + "' AND " 
		cQuery += " 		ZK1_LOJA    = '" + M->ZK1_LOJA   + "' AND " 
		cQuery += " 		ZK1_NUM    <> '" + M->ZK1_NUM    + "' AND "  
		cQuery += " 		ZK1_STATUS  = 'E'       AND "               
		cQuery += " 		ZK2.D_E_L_E_T_ <> '*'   AND " 
		cQuery += " 		ZK1.D_E_L_E_T_ <> '*' " 
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB1",.F.,.T.)                       
		DbGoTop()
		IF !EOF("TB1")
			IW_MsgBOX("Este certificado já foi utilizado na CDC: "+ TB1->ZK1_NUM +".","Certificado Utilizado!","INFO")
			lRet := .F.
		EndIf
		TB1->(DbCloseArea())	
	
	
	EndIf
	
	If lRet
	    
	 	For nX := 1 To Len( aCols )

			If nX <> N
				
				If	aCols[nX][nPosCert]	== cVALCPO
					IW_MsgBOX("Este certificado já foi utilizado nessa CDC!","Certificado Utilizado!","INFO")
					lRet := .F.
					
				EndIf							
	 	    EndIf
	 	Next   
	
	EndIf
EndIf
	
RestArea(aArea)

Return(lRET)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ PSF600Grv ³ Autor ³ FRM                  ³ Data ³05/09/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar dados                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ OPCAO                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function PSF600Grv( nOpcx )

Local bCampo	:= { |nCpo| Field(nCpo) }
Local nCntFor	:= 0
Local nCntFo1	:= 0
Local nPosQtd   := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZK2_QUANT"  } )

If	nOpcx == 5	//-- Excluir
	Begin Transaction  
        DbSelectArea('ZK2')
		DbSetOrder( 1 ) 
		DbSeek( xFilial( 'ZK2' ) + M->ZK1_NUM, .F. ) 
		Do While ZK2_FILIAL + ZK2_NUM == xFilial( 'ZK2' ) + M->ZK1_NUM .AND. !EOF()
	 		  RecLock('ZK2',.F.) 
			  DbDelete()
			  MsUnLock()
			  DbSkip()
		EndDo
        DbSelectArea('ZK1')
	    RecLock('ZK1',.F.)
	    DbDelete()
        MsUnLock()
	End Transaction  
EndIf

If	nOpcx == 3 .Or. nOpcx == 4 //-- Incluir ou Alterar
	          
	If	nOpcx == 3
		//----------------------------------------------------------------------------------------
		// Verifica se a coleta ja esta gravado no banco de dados
		//----------------------------------------------------------------------------------------
		cQuery := " SELECT ZK1_NUM "
		cQuery += " FROM " + RetSQLName("ZK1")
		cQuery += " WHERE ZK1_FILIAL = '" + xFILIAL("ZK1") + "' AND " 
		cQuery += "		  ZK1_NUM    = '" + M->ZK1_NUM     + "' AND "
		cQuery += " 	  D_E_L_E_T_ <> '*' " 
		cQuery := ChangeQuery( cQuery)
		DbUseArea( .T., "TOPCONN", TCGENQRY( ,,cQuery), "TRB01", .F., .T.)
		IF !Eof("TRB01")
			M->ZK1_NUM := GetSxeNum( "ZK1", "ZK1_NUM")
			IW_MSGBOX( "N° da CDC foi alterada para " + M->ZK1_NUM + ".", "Atenção", "Info")
		EndIf
		TRB01->( DbCloseArea())	
        DbSelectArea("ZK1")
	EndIf


	Begin Transaction  
	    
		//Grava o cabecalho
		DbSelectArea("ZK1")
		Reclock("ZK1",nOpcx==3)
		For nCntFor := 1 to fCount() 
			Fieldput(nCntFor,M->&(Fieldname(nCntFor)))  
		Next
		ZK1->ZK1_FILIAL	:= xFilial("ZK1")
	    ZK1->ZK1_STATUS := "A"	
		MsUnlock()
		
		//Itens
        DbSelectArea('ZK2')
		DbSetOrder( 1 )
		For nCntFor := 1 To Len( aCols )
			If	!GDDeleted( nCntFor )		// SE LINHA NAO ESTA DELETADA PODE SER GRAVADA
				RecLock('ZK2', !DbSeek( xFilial('ZK2') + M->ZK1_NUM + aCols[nCntFor,1 ] ) )

				For nCntFo1 := 1 To Len(aHeader)
					If	aHeader[nCntFo1,10] != 'V' //-- SE NAO E CAMPO VIRTUAL
   		         		FieldPut(FieldPos(aHeader[nCntFo1,2]), aCols[nCntFor,nCntFo1]) //-- GRAVA UM CAMPO NUMA TABELA
	    			EndIf
				Next
				ZK2->ZK2_FILIAL	:= xFilial('ZK2')
				ZK2->ZK2_NUM    := M->ZK1_NUM
				MsUnLock()
			Else
				If	DbSeek( xFilial('ZK2') + M->ZK1_NUM +  aCols[nCntFor,1 ], .F. ) 
					RecLock('ZK2',.F.)
					ZK2->(DbDelete())
					MsUnLock()
				EndIf
			EndIf
		Next
		
	 End Transaction 
	 
EndIf


If	nOpcx == 6 //-- Integrar Contas a Pagar



    
    nOpcFin := If( ZK1->ZK1_STATUS == "E" , 5, 3 ) 
    
    
    aGrvSe2 := {   { "E2_FILIAL"    , xFilial("SE2")          		, Nil },; 
				   { "E2_PREFIXO"   , "CDC"                   		, Nil },;
			       { "E2_NUM"		, ZK1->ZK1_Num      	  		, Nil },;
		           { "E2_PARCELA"	, ""                      		, Nil },; 			
		           { "E2_TIPO"		, "NF "  		    	  		, Nil },;
		           { "E2_NATUREZ"	, GetNewPar("IP_NATCDC","10001"), Nil },;  ////  100001 - Adiantamento compra Oleo Usado - GetMV("IP_NATCDC")
	               { "E2_FORNECE"	, ZK1->ZK1_Fornec         		, Nil },;
		           { "E2_LOJA"   	, ZK1->ZK1_Loja			  		, Nil },;
				   { "E2_EMISSAO"	, ZK1->ZK1_Emissa   	  		, Nil },;
			       { "E2_VENCTO"	, ZK1->ZK1_Vencto		  		, Nil },;
				   { "E2_VALOR"  	, ZK1->ZK1_VlrTot    	  		, Nil },;
				   { "E2_HIST"   	, "CESSAO DIREITO CERTIFICADO"	, Nil } }
				                           
	lMsErroAuto := .f.
					
	Fina050(aGrvSe2,,nOpcFin)
		
	If lMsErroAuto
			
		MostraErro()      
	   	lMsErroAuto := .f.	
		
	Else                    
	
	
		DbSelectArea("ZK1")
		RecLock("ZK1",.f.)                           
		ZK1_DTEFET := dDataBase
		ZK1_STATUS := If( nOpcFin == 5 ,"A" , "E" )
		MsUnlock()
		      
		MsgInfo( If( nOpcFin == 5 , "Exclusao" , "Inclusao") + " da integracao financeira executada com sucesso!" )
	EndIf
		
EndIf

Return(Nil)

/*------------------------------------------------------------------------------------------
Legenda
-----------------------------------------------------------------------------------------*/
User Function LegPSF600(cP_ALIAS,nP_REG,nP_OPC)

	BrwLegenda(cCadastro, 'Situação', {{"ENABLE"    ,'Aberta'   },;
    	                               {"DISABLE"   ,'Encerrada'}})

Return(Nil)
                                                                                   


/*------------------------------------------------------------------------------------------
Importa Certificados "CSV"
-----------------------------------------------------------------------------------------*/
User Function F600Certif( oGetD , oDlgEsp )
	
	Local aDados := {}
	Local cTipo := "Arquivos (*.csv) |*.csv|"
	Local cPathArq
	Local nPosCert := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZK2_CERTIF"  } )
	Local nPosSeq  := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZK2_SEQ"     } )
		
	If !MsgYesNo("Importa certificados de um arquivo Texto formato CSV(separado por ';') com as colunas 1-Data;2-Certificado;3-Qtd;4-UF . Deseja continuar ? " )
		Return		
  	EndIf		
	// Usuario seleciona o arquivo a ser processado
	cPathArq := cGetFile( cTipo , "Selecione o arquivo *.CSV",,)
	
	If FT_FUse( cPathArq ) <> -1 //Verifica se o Projeto esta Disponivel para uso
	
		// posiciona no Inicio do Arquivo
		FT_FGOTOP()
		
		While !FT_FEOF()
			
			IncProc("Lendo Arquivo Texto...")
	
			cLinha := AllTrim( FT_FREADLN() )
			
			aArquivo := aBIToken( cLinha, ";")
	
			If Len( aArquivo ) > 0 	
			        
	        	
				aAdd(aDados,{ CtoD( aArquivo[1] ) ,;//1-Data
						      cValtoChar(aArquivo[2] ),;//2-Certificado
				    		  aArquivo[3],;//3-Qtd
						      aArquivo[4] })//4-UF
	
			EndIf		
	
			// Proxima linha
			FT_FSKIP()
		EndDo
		
		// libera o arquivo
		FT_FUSE()
	EndIf
	
	
	If Len( aDados ) > 0
	
		cSeq := aCols[ Len(aCols) ][ nPosSeq ] 
		           
		For nI := 1 To Len(aDados)	
                                                       
			lRet := .t.
			
			//Validacoes
			cQuery := "SELECT ZK1_NUM "
			cQuery += "FROM " + RetSQLName("ZK1") + " ZK1, "  + RetSQLName("ZK2") + " ZK2 " 
			cQuery += "	WHERE 	ZK2_CERTIF = '" + aDados[nI][2]  + "' AND "	   
			cQuery += " 		ZK2_FILIAL = '" + xFILIAL("ZK2") + "' AND " 
			cQuery += " 		ZK1_NUM     = ZK2_NUM   AND "               
			cQuery += " 		ZK1_FORNEC  = '" + M->ZK1_FORNEC + "' AND " 
			cQuery += " 		ZK1_LOJA    = '" + M->ZK1_LOJA   + "' AND " 
			cQuery += " 		ZK1_NUM    <> '" + M->ZK1_NUM    + "' AND "  
			cQuery += " 		ZK1_STATUS  = 'E'       AND "               
			cQuery += " 		ZK2.D_E_L_E_T_ <> '*'   AND " 
			cQuery += " 		ZK1.D_E_L_E_T_ <> '*' " 
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB1",.F.,.T.)                       
			DbGoTop()
			IF !EOF("TB1")
				IW_MsgBOX("Certificado: " + aDados[nI][2]  + " já foi utilizado na CDC: "+ TB1->ZK1_NUM +".","Certificado Utilizado!","INFO")
				lRet := .F.
			EndIf
			TB1->(DbCloseArea())	
		
			If lRet
			    
			 	For nX := 1 To Len( aCols )
		
					If	aCols[nX][nPosCert]	== aDados[nI][2]
						IW_MsgBOX("Certificado: "+aDados[nI][2] +" já foi utilizado nessa CDC!","Certificado Utilizado!","INFO")
						lRet := .F.
					EndIf							

			 	Next   
			
			EndIf
		               
			
			
			If lRet			
			    
				If Len( aCols ) == 1 
					If Empty( aCols[1][2] )
						aCols[1][2] := aDados[nI][1]
						aCols[1][3] := aDados[nI][2]
						aCols[1][4] := aDados[nI][3]
						aCols[1][5] := aDados[nI][4]
										
				    Else
				    	cSeq := Soma1( cSeq )
						aAdd( aCols,{ cSeq , aDados[nI][1], aDados[nI][2], aDados[nI][3], aDados[nI][4],.f. } )
				    EndIf
			    Else
			    	cSeq := Soma1( cSeq )
					aAdd( aCols,{ cSeq , aDados[nI][1], aDados[nI][2], aDados[nI][3], aDados[nI][4],.f. } )
				EndIf
						
			EndIf	
		Next
				
	EndIf
	
	oGetD:Refresh()
	oDlgEsp:Refresh()
	
Return()
                                                                                   
