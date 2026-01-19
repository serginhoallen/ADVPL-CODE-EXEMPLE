#INCLUDE "PROTHEUS.CH"   
#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CERTIF    ºAutor  ³Microsiga           º Data ³  06/22/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Certificado de Analise de Produtos                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function Certif()

Private _cCadastro := "Cadastro de Certificado de Analise"
_aCampos := {}
_aCores := {}
cCadastro := "SZ2"

Private aRotina := {{"Pesquisar" ,"AxPesqui",0,1} ,;
{"Visualizar","AxVisual",0,2} ,;
{"Resultados","u_CertEdi()",0,3} ,;
{"Reanalise","u_CertRea()",0,4} ,;
{"Revalidacao" ,"u_CertRev()",0,5} ,;
{"Legenda"   ,"u_ULegenda()",0,6} }

Private _aLegenda :={{"br_vermelho","Sem Analise"},;
{"br_amarelo" ,"Em Analise"},;
{"br_verde"   ,"Aprovado"},;
{"br_azul"    ,"Reavaliado"},;
{"br_pink"    ,"Revalidado"},;
{"br_preto"   ,"Reprovado"}}

Private _aCores := 	{{"SZ2->Z2_STATUS = '0'","br_vermelho"},;
{"SZ2->Z2_STATUS = '1'","br_amarelo"},;
{"SZ2->Z2_STATUS = '2'","br_verde"},;
{"SZ2->Z2_STATUS = '4'","br_azul"},;
{"SZ2->Z2_STATUS = '5'","br_pink"},;
{"SZ2->Z2_STATUS = '3'","br_preto"}}

Private cDelFunc := ".F."
Private cString := "SZ2"

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString,,,,,3,_aCores)

Return

user function certEdi()

if SZ2->Z2_STATUS $ ' 01'
	
	SB1->(dbSetOrder(1))
	SB1->(DBSEEK(XFILIAL("SB1")+SZ2->Z2_PRODUTO))
	
	_aCamposV:={}
	_aCamposA:={}
	
	Aadd(_aCamposV, "Z2_LOTE")
	Aadd(_aCamposV, "Z2_PRODUTO")
	Aadd(_aCamposV, "Z2_QUANT")
	//	Aadd(_aCamposV, "Z2_STATUS")
	
	dbselectarea("SZ1")
	if dbseek(xfilial("SZ1")+sz2->z2_produto)
		while sz1->z1_codpro == sz2->z2_produto
			Aadd(_aCamposA, "Z2_"+ALLTRIM(Z1_CODMET))
			dbskip()
		end
		
		IF SM0->M0_CODIGO = "05"      // PARA A YAN  - liberar digitaçao
			Aadd(_aCamposA, "Z2_VISCO")
			Aadd(_aCamposA, "Z2_FORCA")
			Aadd(_aCamposA, "Z2_APROV")
			Aadd(_aCamposA, "Z2_OBS")
			Aadd(_aCamposA, "Z2_CORRE")
			Aadd(_aCamposA, "Z2_MR007") //FELIPE
			Aadd(_aCamposA, "Z2_MR016")
			Aadd(_aCamposA, "Z2_MR010")
		ENDIF
		
		IF SM0->M0_CODIGO <> "04" .and. SM0->M0_CODIGO <> "05"          // GEORGE  30/05/12  - GEORGE 12/01/17
			Aadd(_aCamposA, "Z2_EMBALAG")
		ENDIF
		
		dbselectarea("SZ2")
		msunlock()
		anatual := sz2->z2_status
		_nOpc := AxAltera("SZ2",Recno(),4,_aCamposV,_aCamposA)
		if _nOpc = 3
			return
		else
			//		if sz2->z2_status <> '0'
			// gravar o status
			result := alltrim(str(u_uanalise(),0))
			U_UHIST() // ROGERIO - EXECUTAR PARA CRIAR HISTORICO
			montdata := substr(sz2->z2_lote,13,1)
			montdata += substr(sz2->z2_lote,12,1)
			montdata += "/"
			montdata += substr(sz2->z2_lote,11,1)
			montdata += substr(sz2->z2_lote,10,1)
			montdata += "/"
			montdata += substr(sz2->z2_lote,02,1)
			montdata += substr(sz2->z2_lote,01,1)
			validade := Ctod(montdata)+SB1->B1_PRVALID
			
			reclock("SZ2",.f.)
			z2_status := iif(result='1','3',result)
			z2_validad := validade
			
			msunlock()
			dbcommit()
			//		endif
		endif
	endif
else
	msgalert("Nao ha Resultado Inicial para produto Reprovado, Aprovado, Reanalisado ou Revalidado. Use a opcao REANALISE ou REVALIDACAO")
endif

return

user function certRea()

if SZ2->Z2_STATUS $ '234'
	
	_aCamposV:={}
	_aCamposA:={}
	
	Aadd(_aCamposV, "Z2_LOTE")
	Aadd(_aCamposV, "Z2_PRODUTO")
	Aadd(_aCamposV, "Z2_QUANT")
	//
	IF SM0->M0_CODIGO = "05"      									// George 12/01/17 - PARA A YAN  - liberar digitaçao
		Aadd(_aCamposA, "Z2_VISCO")
		Aadd(_aCamposA, "Z2_FORCA")
		Aadd(_aCamposA, "Z2_APROV")
		Aadd(_aCamposA, "Z2_OBS")
		Aadd(_aCamposA, "Z2_CORRE")
	ENDIF
	//	Aadd(_aCamposV, "Z2_STATUS")
	IF SM0->M0_CODIGO <> "04" .and. SM0->M0_CODIGO <> "05"         // GEORGE  30/05/12
		Aadd(_aCamposV, "Z2_EMBALAG")
	ENDIF
	
	dbselectarea("SZ1")
	if dbseek(xfilial("SZ1")+sz2->z2_produto)
		while sz1->z1_codpro == sz2->z2_produto
			Aadd(_aCamposA, "Z2_"+ALLTRIM(Z1_CODMET))
			dbskip()
		end
		dbselectarea("SZ2")
		msunlock()
		anatual := sz2->z2_status
		_nOpc := AxAltera("SZ2",Recno(),4,_aCamposV,_aCamposA)
		//		if sz2->z2_status <> '0'
		// gravar o status
		result := alltrim(str(u_uanalise(),0))
		U_UHIST() // ROGERIO - EXECUTAR PARA CRIAR HISTORICO
		reclock("SZ2",.f.)
		if result == '2'
			z2_status := '4'
		else
			z2_status := '3'
		endif
		msunlock()
		dbcommit()
		//		endif
	endif
else
	msgalert("Nao ha Reanalise para produto Revalidado, Sem Analise e Em Analise. Use a opcao RESULTADOS ou REVALIDACAO")
endif

return

user function certRev()

if SZ2->Z2_STATUS $ '245'
	
	_aCamposV:={}
	_aCamposA:={}
	
	Aadd(_aCamposV, "Z2_LOTE")
	Aadd(_aCamposV, "Z2_PRODUTO")
	Aadd(_aCamposV, "Z2_QUANT")
	//
	IF SM0->M0_CODIGO = "05"      									// George 12/01/17 - PARA A YAN  - liberar digitaçao
		Aadd(_aCamposA, "Z2_VISCO")
		Aadd(_aCamposA, "Z2_FORCA")
		Aadd(_aCamposA, "Z2_APROV")
		Aadd(_aCamposA, "Z2_OBS")
		Aadd(_aCamposA, "Z2_CORRE")
	ENDIF
	//	Aadd(_aCamposV, "Z2_STATUS")                                                    
	IF SM0->M0_CODIGO <> "04" //.and. SM0->M0_CODIGO <> "05"         // GEORGE  30/05/12
	//IF SM0->M0_CODIGO <> "04" .and. SM0->M0_CODIGO <> "05"         // GEORGE  30/05/12
		Aadd(_aCamposV, "Z2_EMBALAG")
		Aadd(_aCamposA, "Z2_XVALID")  //Felipe 25/05/2017 - Ajuste para colocar data de revalidação CHAMADO 0018
	ENDIF
	//
	dbselectarea("SZ1")
	if dbseek(xfilial("SZ1")+sz2->z2_produto)
		while sz1->z1_codpro == sz2->z2_produto
			Aadd(_aCamposA, "Z2_"+ALLTRIM(Z1_CODMET))
			dbskip()
		end
		dbselectarea("SZ2")
		msunlock()
		if msgyesno("Voce Confirma a Revalidacao deste Lote? ")
			anatual := sz2->z2_status
			_nOpc := AxAltera("SZ2",Recno(),4,_aCamposV,_aCamposA)
			//		if sz2->z2_status <> '0'
			// gravar o status
			result := alltrim(str(u_uanalise(),0))
			U_UHIST() // ROGERIO - EXECUTAR PARA CRIAR HISTORICO
			reclock("SZ2",.f.)
			if result == '2'
				z2_status := '5'
				//
				SB1->(dbSetOrder(1))
				SB1->(DBSEEK(XFILIAL("SB1")+SZ2->Z2_PRODUTO))
				U_UHIST() // ROGERIO - EXECUTAR PARA CRIAR HISTORICO
				SZ2->(RecLock("SZ2", .F.))
				DATADOLOTE := CTOD(SUBSTR(SZ2->Z2_LOTE,13,1)+SUBSTR(SZ2->Z2_LOTE,12,1)+"/"+SUBSTR(SZ2->Z2_LOTE,11,1)+SUBSTR(SZ2->Z2_LOTE,10,1)+"/"+SUBSTR(SZ2->Z2_LOTE,2,1)+SUBSTR(SZ2->Z2_LOTE,1,1))
		//		SZ2->Z2_VALIDAD := DDATABASE + (SB1->B1_PRVALID * 30 / 2)
				SZ2->Z2_VALIDAD := DDATABASE + 180 // Rafael
				SZ2->(MsUnLock())
				//
			endif
			msunlock()
			dbcommit()
			//		endif
		else
			msgalert("Lote nao Revalidado !!!")
		endif
	endif
else
	msgalert("Nao ha Revalidacao para produto Reprovado, Sem Analise e Em Analise. Use a Opcao RESULTADO ou REANALISE")
endif

return

user Function ULegenda()
brwlegenda("Status da Analise ","Legenda",_aLegenda)
return

// usar esta rotina para atualizar o campo de status, nao deixar on line pois fica lento // rogerio 03/10/07
user function Uanalise()
Local lAprov	:= GetNewPar("RT_CERTAPR",.F.)

resultadoparc := 0
resultado := 3
dbselectarea("SZ1")
if dbseek(xfilial("SZ1")+sz2->z2_produto)
	while sz1->z1_codpro == sz2->z2_produto
		CpoAtual := "Z2_"+ALLTRIM(Z1_CODMET)
		dbselectarea("SZ2")
		// Z1_MI E MF ESTAO COMO CARACTER
		IF SM0->M0_CODIGO <> "04" .and. SM0->M0_CODIGO <> "05"      // GSR 29/05/12
			if (ALLTRIM(sz1->Z1_CODMET) == 'MR007'); 
				.or. ( Iif(ValType(&(CpoAtual)) == "C", Val(&(CpoAtual)),&(CpoAtual) ) >= val(StrTran( sz1->z1_MI, ",", "." )) ; //rafael 
				.AND.  Iif(ValType(&(CpoAtual)) == "C", Val(&(CpoAtual)),&(CpoAtual) ) <= val(StrTran( sz1->z1_MF, ",", "." )))	//rafael
	//				.or. ( Iif(ValType(&(CpoAtual)) == "C", Val(&(CpoAtual)),&(CpoAtual) ) >= VAL(sz1->z1_MI) ;
	//						.AND.  Iif(ValType(&(CpoAtual)) == "C", Val(&(CpoAtual)),&(CpoAtual) ) <= VAL(sz1->z1_MF))
							
				resultado := 2
				dbselectarea("SZ1")
				dbskip()
				loop
			else
				//			resultadoparc += &CpoAtual
				resultado := 3
				exit
				loop
			endif
		Else
			if (ALLTRIM(sz1->Z1_CODMET) $ 'MR007|MR010|MR002|MH002|MH003|MH007|MH009|MH011|MH012'); 
						.or. ( Iif(ValType(&(CpoAtual)) == "C", Val(&(CpoAtual)),&(CpoAtual) )  >=val(StrTran( sz1->z1_MI, ",", "." ));  //alterado Rafael
						.AND.  Iif(ValType(&(CpoAtual)) == "C", Val(&(CpoAtual)),&(CpoAtual) ) <= val(StrTran( sz1->z1_MF, ",", "." ))) ;//alterado RAfael
						.Or. lAprov

				resultado := 2
				dbselectarea("SZ1")
				dbskip()
				loop
			else
				//			resultadoparc += &CpoAtual
				resultado := 3
				exit
				loop
			endif
		ENDIF
	ENDDO
endif
return(resultado)

user function Uhist()
/*
Toda vez que se criar um método o campo deve ser incluido neste ponto.
Sequência da criação do método.
1-Primeiro: Na tabela ZM via configurador
2-Segundo: Na tabela de dados SZ2 via configurador
3-Terceiro: Neste ponto do programa incluir o campo criado conforme segue abaixo.
*/
IF SM0->M0_CODIGO <> "04" .and. SM0->M0_CODIGO <> "05"		 // PARA GRAVAR O HISTORICO
	DBSELECTAREA("SZ3")
	reclock("SZ3",.t.)
	Z3_FILIAL   := sz2->z2_filial
	Z3_NUM		:= SZ2->Z2_NUM
	Z3_ITEM		:= SZ2->Z2_ITEM
	Z3_SEQUEN	:= SZ2->Z2_SEQUEN
	Z3_PRODUTO  := SZ2->Z2_PRODUTO
	Z3_LOTE     := SZ2->Z2_LOTE
	Z3_QUANT    := SZ2->Z2_QUANT
	Z3_MR001    := SZ2->Z2_MR001
	Z3_MR002    := SZ2->Z2_MR002
	Z3_MR003	:= SZ2->Z2_MR003
	Z3_MR004	:= SZ2->Z2_MR004
	Z3_MR005	:= SZ2->Z2_MR005
	Z3_MR006	:= SZ2->Z2_MR006
	Z3_MR008	:= SZ2->Z2_MR008
	Z3_MR009	:= SZ2->Z2_MR009
	Z3_MR010    := SZ2->Z2_MR010
	Z3_MR011    := SZ2->Z2_MR011
	Z3_MR012    := SZ2->Z2_MR012
	Z3_MR013A    := SZ2->Z2_MR013A
	Z3_MR013B    := SZ2->Z2_MR013B
	Z3_MR013C    := SZ2->Z2_MR013C
	Z3_MR013D    := SZ2->Z2_MR013D
	Z3_MR013E    := SZ2->Z2_MR013E
	Z3_MR013F    := SZ2->Z2_MR013F
	Z3_MR013I    := SZ2->Z2_MR013I                           	// 11/02/15 GEORGE
	Z3_MR013H    := SZ2->Z2_MR013H
	Z3_MR013J    := SZ2->Z2_MR013J								// 13/02/15 GEORGE
	Z3_MR013L    := SZ2->Z2_MR013L							    // 13/02/15 GEORGE
	Z3_MR014    := SZ2->Z2_MR014
	Z3_MR015    := SZ2->Z2_MR015
	Z3_MR016    := SZ2->Z2_MR016
	Z3_MR017    := SZ2->Z2_MR017
	Z3_MR020    := SZ2->Z2_MR020
	Z3_MR021    := SZ2->Z2_MR021
	Z3_STATUS   := SZ2->Z2_STATUS
	Z3_VALIDAD  := SZ2->Z2_VALIDAD
	Z3_MR007    := SZ2->Z2_MR007
	Z3_CONTROL  := sz2->z2_lote+"#"+DTOS(DDATABASE)+"#"+TIME()
	Z3_MR022    := SZ2->Z2_MR022
	Z3_MR023    := SZ2->Z2_MR023
	Z3_MR024    := SZ2->Z2_MR024
	Z3_MR025    := SZ2->Z2_MR025
	Z3_MR026    := SZ2->Z2_MR026
	Z3_MR027    := SZ2->Z2_MR027
	Z3_MR028    := SZ2->Z2_MR028
	Z3_RPM1     := SZ2->Z2_RPM1

	msunlock()
	dbcommit()
	DBSELECTAREA("SZ2")
endif
return

User Function HCertif()

Private _cCadastro := "Historico do Cadastro de Certificado de Analise"
_aCampos := {}
_aCores := {}
cCadastro := "SZ3"

Private aRotina := {{"Pesquisar" ,"AxPesqui",0,1} ,;
{"Visualizar","AxVisual",0,2} ,;
{"Legenda"   ,"u_ULegenda()",0,3} }

Private _aLegenda :={{"br_vermelho","Sem Analise"},;
{"br_amarelo" ,"Em Analise"},;
{"br_verde"   ,"Aprovado"},;
{"br_azul"    ,"Reavaliado"},;
{"br_pink"    ,"Revalidado"},;
{"br_preto"   ,"Reprovado"}}

Private _aCores := 	{{"SZ3->Z3_STATUS = '0'","br_vermelho"},;
{"SZ3->Z3_STATUS = '1'","br_amarelo"},;
{"SZ3->Z3_STATUS = '2'","br_verde"},;
{"SZ3->Z3_STATUS = '4'","br_azul"},;
{"SZ3->Z3_STATUS = '5'","br_pink"},;
{"SZ3->Z3_STATUS = '3'","br_preto"}}

Private cDelFunc := ".F."
Private cString := "SZ3"

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString,,,,,3,_aCores)

Return

