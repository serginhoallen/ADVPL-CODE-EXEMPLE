#Include 'Totvs.ch'
#Include 'rwmake.ch'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ECOA040  ³ Autor ³ Gregory Araujo        ³ Data ³15/04/2016³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Browse da tabela de "Accound ID x Entidade Contábil.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_ECOA040()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Especifico E-CORE                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±                                               
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/






Static cOpcMnu		:= ''
Static cDtView0 := "Em Branco"
Static cDtView1 := "Licenças BR"
Static cDtView2 := "Licenças US"
Static cDtView3 := "Serviços"

 
 
 
 

User Function ECOA040()
    
   	Local aArea		:= GetArea()
	Local cTitulo := OemToAnsi("Account ID")
	Private cCRLF:=chr(13)+chr(10)
	Private oBrowse    
	Private aRotina := MenuDef()
   	Private cCadastro := "Account ID"       
    cOpcMnu	:= "ECOA040"	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias( "SZ3" )
	
   	//Setando Filtro         
	oBrowse:SetDescription( cTitulo)
	oBrowse:DisableReport()   
	
	//Ativa objeto browse
	oBrowse:Activate()

	RestArea(aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MenuDef  ³ Autor ³Gregory Araujo         ³ Data ³13/04/2016³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Criação do menu MVC                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³aRotina                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Utilizado pelo FWMBrowse()                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MenuDef()
	Local aRotInc 	:= {}
	Local aRotina := {}
	ADD OPTION aRotInc TITLE cDtView0	ACTION "U_DatView(0)"	OPERATION MODEL_OPERATION_INSERT	ACCESS 0		//-- Compra
	ADD OPTION aRotInc TITLE cDtView1   ACTION "U_DatView(1)"	OPERATION MODEL_OPERATION_INSERT	ACCESS 0		//-- Venda
	ADD OPTION aRotInc TITLE cDtView2	ACTION "U_DatView(2)"	OPERATION MODEL_OPERATION_INSERT	ACCESS 0		//-- Venda
	ADD OPTION aRotInc TITLE cDtView3	ACTION "U_DatView(3)"	OPERATION MODEL_OPERATION_INSERT	ACCESS 0		//-- Venda

	//Adicionando opções
	ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.ECOA040' OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //OPERATION 1
//	ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.ECOA040' OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
	ADD OPTION aRotina TITLE 'Incluir'    ACTION aRotInc           OPERATION MODEL_OPERATION_INSERT ACCESS 0 //OPERATION 3
	ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.ECOA040' OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //OPERATION 4
	ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.ECOA040' OPERATION MODEL_OPERATION_DELETE ACCESS 0 //OPERATION 5
    ADD OPTION aRotina TITLE 'Copiar'     ACTION 'VIEWDEF.ECOA040' OPERATION 9 ACCESS 0  // Assis em 080222 18:15
	ADD OPTION aRotina TITLE 'Comissionee' ACTION 'u_ECOA40A' OPERATION 1 ACCESS 0 //OPERATION 5

Return aRotina

user Function DatView(nModInc)
Local cTextA := "cDtView"+alltrim(cvaltochar(nModInc))
Local cTextB := "Em processamento, abrindo inclusão de Account ID"
cOpcMnu	:= iif(nModinc>0,alltrim(cvaltochar(nModInc))+"ECOA040","ECOA040")
Return FwMsgRun(Nil,{||FwExecView(&cTextA,"ECOA040",MODEL_OPERATION_INSERT,,{|| .T.}) },Nil,cTextB) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ModelDef ³ Autor ³Gregory Araujo         ³ Data ³13/04/2016³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Criação do Modelo MVC                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³oModel - objeto modelo de dados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Utilizado pelo FWMBrowse()                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
 Static Function ModelDef()

	Local oModel	:= Nil
	Local oStSZ3	:= FWFormStruct(1, 'SZ3')                 
 
	//Criando o modelo e os relacionamentos
	oModel := MPFormModel():New('ECOA040m')
	
	oModel:AddFields('SZ3MASTER',,oStSZ3)
	
	oModel:SetPrimaryKey({"Z3_FILIAL", "Z3_CODIGO"/*, "Z3_CC", "Z3_CLVL", "Z3_ITEMCT"*/})
//	oModel:SetPrimaryKey({"Z3_FILIAL", "Z3_CODIGO", "Z3_CC", "Z3_CLVL", "Z3_ITEMCT"})
                                                                                                           
	//Setando as descrições
	oModel:SetDescription("Account ID")
	oModel:GetModel('SZ3MASTER'):SetDescription('Pre-nota')
	/* copiado do CNTA300 */
	oModel:SetActivate({|oModel| EC040Activ(oModel)})


Return oModel

 /*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ViewDef  ³ Autor ³Gregory Araujo         ³ Data ³13/04/2016³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Criacao da visao MVC                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³oView - Objeto view                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Utilizado pelo FWMBrowse()                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ViewDef()

	Local oView		:= Nil
	Local oModel	:= FWLoadModel('ECOA040')
	Local oStSZ3	:= FWFormStruct(2, "SZ3")
    
    //Criando a View
    oView := FWFormView():New()
    oView:SetModel(oModel)               
    
    //Adicionando os campos do cabeçalho e o grid dos filhos
    oView:AddField('VIEW_SZ3',oStSZ3,'SZ3MASTER')
   
    //Setando o dimensionamento de tamanho
    oView:CreateHorizontalBox('TELA',100)
    
    //Força o fechamento da janela na confirmação
    //oView:SetCloseOnOk({||.T.})
    
    //Amarrando a view com as box
    oView:SetOwnerView('VIEW_SZ3','TELA')
   
Return oView   

//-------------------------------------------------------------------------
User Function ECOA40A
//-------------------------------------------------------------------------
    Local aBotoes	:= {}   //Variável onde será incluido o botão para a legenda
    Private oLista                    //Declarando o objeto do browser
    Private aCabecalho  := {}         //Variavel que montará o aHeader do grid
    Private aColsEx 	:= {}         //Variável que receberá os dados
    Private aACampos  := {} 	//Variável contendo o campo editável no Grid
    Private aNoField:={'Z5_EC10','Z5_DSEC10','Z5_FILIAL'}
    auxINCLUI:=INCLUI
    INCLUI:=.t.
 
    //Declarando os objetos de cores para usar na coluna de status do grid
    //Private oVerde  	:= LoadBitmap( GetResources(), "BR_VERDE")
    //Private oAzul  	    := LoadBitmap( GetResources(), "BR_AZUL")
    //Private oVermelho	:= LoadBitmap( GetResources(), "BR_VERMELHO")
    //Private oAmarelo	:= LoadBitmap( GetResources(), "BR_AMARELO")
 
    DEFINE MSDIALOG oDlg TITLE "List of Comissionee" FROM 000, 000  TO 400, 1100  PIXEL

        //chamar a função que cria a estrutura do aHeader
        LoadSx3("SZ5")
 
        //Monta o browser com inclusão, remoção e atualização
        oLista := MsNewGetDados():New( 010, 010, 600, 800, GD_INSERT+GD_DELETE+GD_UPDATE, "AllwaysTrue", "AllwaysTrue", "AllwaysTrue", aACampos,0, 999, "AllwaysTrue", "", "AllwaysTrue", oDlg, aCabecalho, @aColsEx)
 
        //Carregar os itens que irão compor o conteudo do grid
        Carregar()
 
        //Alinho o grid para ocupar todo o meu formulário
        oLista:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
 
        //Ao abrir a janela o cursor está posicionado no meu objeto
        oLista:oBrowse:SetFocus()
 
        //Crio o menu que irá aparece no botão Ações relacionadas
        aadd(aBotoes,{"NG_ICO_LEGENDA", {||Legenda()},"Legenda","Legenda"})
 
        EnchoiceBar(oDlg, {|| ECOA040GR(), oDlg:End() }, {|| oDlg:End() },,aBotoes)
 
    ACTIVATE MSDIALOG oDlg CENTERED
    INCLUI:=auxINCLUI
Return

//---------------------------------------------------------------------------------
Static Function ECOA040GR
//---------------------------------------------------------------------------------
//cQuery:="BEGIN TRAN"
Local nK
Local nC
cQuery:=" UPDATE "+RetSqlName("SZ5")
cQuery+=" SET D_E_L_E_T_='*'
cQuery+=" where D_E_L_E_T_=''"+cCRLF
cQuery+=" AND Z5_EC10 = '"+SZ3->Z3_CODIGO+"'"+cCRLF
//cQuery+=" COMMIT"

MemoWrite("\LOG\ECOA040_G.sql",cQuery)

nRet:=TcSqlExec(cQuery)

IF nret<>0
	Alert("Problema na Deleção dos Comissionados")
Else      
	aCols:=oLista:aCols

	For nC:=1 to Len(aCols)
		If aCols[nC,Len(aCabecalho)+1]
			loop
		end                    
		RecLock("SZ5",.t.)
		
		For nK:=1 to Len(aCabecalho)    
			If aCabecalho[nK,10]='V'
				loop
			end                    
			cCampo:="SZ5->"+Alltrim(aCabecalho[nk,2])
			&(cCampo) := aCols[nC,nK]
		Next         
		SZ5->Z5_FILIAL:=XfILIAL("SZ5")
		SZ5->Z5_EC10  :=SZ3->Z3_CODIGO
		msUnlock()
	Next
   MSGINFO('Done','Recording Completed')
End

Return
//------------------------------------------------
Static Function Carregar()
//------------------------------------------------
Local aArea:=getArea()
Local nK

cQuery:=" SELECT R_E_C_N_O_ REGSZ5 "+cCRLF
cQuery+=" from "+retsqlname("SZ5")+" SZ5 "+cCRLF
cQuery+=" where D_E_L_E_T_=''"+cCRLF
cQuery+=" AND Z5_EC10 = '"+SZ3->Z3_CODIGO+"'"+cCRLF

MemoWrite("ecoa040_A.sql",cQuery)

dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),"TMP",.F.,.T. )
dbSelectArea("TMP")
INCLUI:=.F.
While !Eof()

	dbSelectArea("SZ5")
	dbgoto(TMP->REGSZ5)
    
	aAuxCols:={}        
	//Aadd(aAuxCols,oVerde)  
	
	For nK:=1 to Len(aCabecalho)    
	
		If aCabecalho[nK,10]='V'
			aadd(aAuxCols,Criavar(aCabecalho[nk,2]) )
		Else
			aadd(aAuxCols,&("SZ5->"+aCabecalho[nk,2]))
		End
	Next         
	Aadd(aAuxCols,.F.)  
	
	aadd(aColsEx,aAuxCols)
	
	dbSelectArea("TMP")
	dbskip()
End
INCLUI:=.t.
If Len(aColsEx)==0

	aAuxCols:={}        
	//Aadd(aAuxCols,oVerde)  
	
	For nK:=1 to Len(aCabecalho)
		aadd(aAuxCols,Criavar(aCabecalho[nk,2]) )
	Next         
	Aadd(aAuxCols,.F.)  
	
	aadd(aColsEx,aAuxCols)

End
oLista:SetArray(aColsEx,.T.)
 
//Atualizo as informações no grid
oLista:Refresh()

dbSelectArea("TMP")
dbCloseArea()

RestArea(aArea)

Return
//------------------------------------------------------
Static Function LoadSX3(cArq)
//------------------------------------------------------
	//local aEstru:={}
	//Local aBrowse:={}
	//Local aTam
	
	dbSelecTArea("SX3")
	dbSetOrder(1)
	dbSeek(cArq)
	While X3_ARQUIVO=cArq .and. !eof()
		  
		IF aScan(aNoField,Alltrim(X3_CAMPO)) <> 0
			DBSKIP()
			Loop
		End
		

		  Aadd(aCabecalho, {X3Titulo(),;
		                  X3_CAMPO,;
		                  X3_PICTURE,;
		                  X3_TAMANHO,;
		                  X3_DECIMAL,;
		                  X3_VALID,;
		                  X3_USADO,;
		                  X3_TIPO,;
		                  X3_F3,;
		                  X3_CONTEXT,;
		                  X3_CBOX,;
		                  X3_RELACAO,;
		                  X3_WHEN,;
		                  X3_VISUAL})
		                  
		IF X3_VISUAL<>'V'
			aADD(aACampos,x3_campo)
		end
		dbSkip()
	End

Return .t. //{aEstru,aBrowse}






Static Function EC040Activ(oModel)
Local aSaveLines	:= FWSaveRows()
/*
"Em Branco"	    ACTION "DatView(0)"
"Licenças BR"	ACTION "DatView(1)"	
"Licenças US"	ACTION "DatView(2)"	
"Serviços"	    ACTION "DatView(3)"
*/
if cOpcMnu != "ECOA040"
	If oModel:GetOperation() == MODEL_OPERATION_INSERT
		if cOpcMnu == '1ECOA040' // BR
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_CC","4010001")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_CLVL","02000300")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_EC05DB","BR")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_EC07DB","0000000000")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_EC08DB","000000000")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_GRPADP","1")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_CLORCD","000003")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_CLORCC","000001")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_OPERD","2000000002")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_OPERC","1000000002")
		elseif cOpcMnu == '2ECOA040'  // US
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_CLVL","02000300")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_EC07DB","0000000000")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_EC08DB","000000000")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_GRPADP","1")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_CLORCD","000003")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_CLORCC","000001")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_OPERD","2000000002")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_OPERC","1000000002")
		elseif cOpcMnu == '3ECOA040'  // Serviços
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_CLORCD","000004")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_CLORCC","000001")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_OPERD","2000000007")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_OPERC","1000000001")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_GRPADP","1")
			oModel:GetModel("SZ3MASTER"):SetValue("Z3_ITEMCT","999999")
		EndIf
	elseIf oModel:GetOperation() == 9
		oModel:GetModel("SZ3MASTER"):SetValue("Z3_CC",SZ3->Z3_CC)
		oModel:GetModel("SZ3MASTER"):SetValue("Z3_CLVL",SZ3->Z3_CLVL)
		oModel:GetModel("SZ3MASTER"):SetValue("Z3_ITEMCT",SZ3->Z3_ITEMCT)
		// "Z3_CC", "Z3_CLVL", "Z3_ITEMCT"
	endif
endif
/*
Licenças BR:
Z3_CC - 4010001
Z3_CLVL - 02000300
Z3_EC05DB - BR
Z3_EC07DB - 0000000000
Z3_EC08DB - 000000000
Z3_GRPADP - 1
Z3_CLORCD - 000003
Z3_CLORCC - 000001
Z3_OPERD - 2000000002
Z3_OPERC - 1000000002

Z3_CC						4010001
Z3_CLVL						02000300
Z3_EC05DB					BR
Z3_EC07DB					0000000000
Z3_EC08DB					000000000
Z3_GRPADP					1
Z3_CLORCD					000003
Z3_CLORCC					000001
Z3_OPERD					2000000002
Z3_OPERC					1000000002




Licenças US:
Z3_CLVL - 02000300
Z3_EC07DB - 0000000000
Z3_EC08DB - 000000000
Z3_GRPADP - 1
Z3_CLORCD - 000003
Z3_CLORCC - 000001
Z3_OPERD - 2000000002
Z3_OPERC - 1000000002

Serviços:
Z3_CLORCD	- 000004
Z3_CLORCC	- 000001
Z3_OPERD	- 2000000007
Z3_OPERC	- 1000000001
Z3_GRPADP	- 1
Z3_ITEMCT	- 103001


*/
FWRestRows(aSaveLines)
Return
