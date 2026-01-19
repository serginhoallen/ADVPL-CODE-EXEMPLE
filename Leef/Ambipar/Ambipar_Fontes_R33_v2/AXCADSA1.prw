#INCLUDE "rwmake.ch"
#include 'totvs.ch'
#include 'tbiconn.ch'
#include 'topconn.ch'
#INCLUDE "FWBROWSE.CH" 
#INCLUDE "FWMVCDEF.CH"      

/*
* Funcao			: AXCADSA1 
* Autor				: DANIEL TORNISIELO
* Data				: 26/06/2018
* Descrição			: Rotina facilitadora de cadastro de cliente pessoa física
* Observacoes		: 
*/       
   
User Function AXCADSA1()
	Local cFiltro := "A1_PESSOA = 'F'"
	Private cCadastro := "Cadastro de Clientes Pessoa Física"
	Private aRotina := MenuDef()
	Private cDelFunc := ".T."
	Private cString := "SA1"
	
	dbSelectArea(cString)
	dbSetOrder(1)
	
	dbSelectArea(cString)

	mBrowse(6,1,22,75,cString,,,,,,,,,,,,,,cFiltro)
Return

//*********************************************************
//* Função: MenuDef
//*********************************************************
Static Function MenuDef()
	Local aArea  := GetArea()
	Local aRetorno := { {"Pesquisar","AxPesqui",0,1} ,;
						{"Visualizar","AxVisual",0,2} ,;
			   			{"Incluir","U_fIncSA1F()",0,3} }
	
	RestArea(aArea)
Return aRetorno

//*********************************************************
//* Função: fIncSA1F
//*********************************************************
USER Function fIncSA1F()
	Local aFields  := {}
	Local aFieldsEd:= {}
	Local cTitulo  := 'Cadastro de Clientes Pessoa Física'
	Local cAlias   := 'SA1'
	Local nOpcE    := 3
	Local aButtons := {}
	Local lVirtual := .F.
	Local lDic	   := .F.
	Local lInitPad := .T.
	Local lRet 	   := .F.
	Local aCli	   := {} 
	
	Private lMsErroAuto := .F.
    
    AAdd(aFields, "A1_CGC")
	AAdd(aFields, "A1_NOME")
	AAdd(aFields, "A1_END")
	AAdd(aFields, "A1_EST")	
	AAdd(aFields, "A1_COD_MUN")	
	AAdd(aFields, "A1_MUN")
	AAdd(aFields, "A1_BAIRRO")	
	AAdd(aFields, "A1_CEP")
	AAdd(aFields, "A1_DDD")	
	AAdd(aFields, "A1_TEL")	
	AAdd(aFields, "A1_ENDCOB")
	AAdd(aFields, "A1_PFISICA")
	AAdd(aFields, "A1_RG")	
	AAdd(aFields, "A1_DTNASC")
	AAdd(aFields, "A1_EMAIL")
	AAdd(aFields, "A1_CODSIAF")
 
	aFieldsEd := aFields
	
	AAdd(aFields, "NOUSER")  
	                       
	DbSelectArea(cAlias)
	DbSetOrder(1)
	DbGotop()
	RegToMemory(cAlias,.T.,lDic,lInitPad)
    
    M->A1_PESSOA := "F" 
    
    lRet := U_B2MODEL3(cTitulo,cAlias,aFields,nOpcE,lVirtual,aFieldsEd,aButtons)
            
    If lRet
    	aAdd(aCli, {"A1_FILIAL"	, xFilial("SA1")          							, Nil}) 
		aAdd(aCli, {"A1_COD"    , SubStr(M->A1_CGC,1,TamSX3("A1_COD")[1])          	, Nil}) 
		aAdd(aCli, {"A1_LOJA"   , StrZero(val(SubStr(M->A1_CGC,TamSX3("A1_COD")[1]+1,TamSX3("A1_LOJA")[1])),TamSX3("A1_LOJA")[1])    , Nil}) 
		aAdd(aCli, {"A1_PESSOA" , 'F'               								, Nil}) 
		aAdd(aCli, {"A1_NOME"   , M->A1_NOME                 						, Nil}) 
		aAdd(aCli, {"A1_NREDUZ" , Substr(M->A1_NOME,1,TamSX3("A1_NREDUZ")[1])      	, Nil}) 
		aAdd(aCli, {"A1_END"    , M->A1_END                 						, Nil}) 
		aAdd(aCli, {"A1_TIPO"   , 'F'                        						, NIL}) 
		aAdd(aCli, {"A1_EST"    , M->A1_EST    						                , Nil}) 
		aAdd(aCli, {"A1_COD_MUN", M->A1_COD_MUN						  	            , Nil}) 
		aAdd(aCli, {"A1_MUN"    , M->A1_MUN						                    , Nil}) 
		aAdd(aCli, {"A1_BAIRRO" , M->A1_BAIRRO                 						, Nil}) 
		aAdd(aCli, {"A1_CEP"    , M->A1_CEP                 						, Nil}) 
		aAdd(aCli, {"A1_DDI"	, '55'												, Nil})
		aAdd(aCli, {"A1_DDD"	, M->A1_DDD											, Nil})
		aAdd(aCli, {"A1_TEL"    , M->A1_TEL	                 						, Nil}) 
		aAdd(aCli, {"A1_CGC"    , M->A1_CGC                 						, Nil}) 
		aAdd(aCli, {"A1_ENDCOB"	, M->A1_ENDCOB										, Nil})
		aAdd(aCli, {"A1_PAIS"   , '105'                  							, Nil})                   
		aAdd(aCli, {"A1_INSCR"  , 'ISENTO'                  						, Nil})                                  
		aAdd(aCli, {"A1_PFISICA", M->A1_PFISICA										, Nil})
		aAdd(aCli, {"A1_CONTA"	, '1120101'											, Nil})
		aAdd(aCli, {"A1_RG"		, M->A1_RG											, Nil})	
		aAdd(aCli, {"A1_DTNASC"	, M->A1_DTNASC										, Nil})
		aAdd(aCli, {"A1_CODPAIS", '01058'           								, Nil}) 
		aAdd(aCli, {"A1_TIPCLI"	, '1'           									, Nil})                                             		
		aAdd(aCli, {"A1_EMAIL"	, M->A1_EMAIL										, Nil})
		aAdd(aCli, {"A1_RECISS" , '2'												, Nil})
		aAdd(aCli, {"A1_RECINSS", 'N'												, Nil})
		aAdd(aCli, {"A1_RECCOFI", 'N'												, Nil})
		aAdd(aCli, {"A1_RECCSLL", 'N'												, Nil})
		aAdd(aCli, {"A1_RECPIS"	, 'N'												, Nil})
		aAdd(aCli, {"A1_MSBLQL"	, '2'		     									, Nil})
		aAdd(aCli, {"A1_CODSIAF", M->A1_CODSIAF										, Nil})
		aAdd(aCli, {"A1_ABATIMP", '1'													, Nil})
		aAdd(aCli, {"A1_MINIRF"	, '2'												, Nil})
		aAdd(aCli, {"A1_CONTRIB", '2'												, Nil})                                              
		aAdd(aCli, {"A1_RECIRRF", '2'												, Nil})
		aAdd(aCli, {"A1_PERFECP", 0													, Nil})
		aAdd(aCli, {"A1_TRIBFAV", '2'												, Nil})
		aAdd(aCli, {"A1_TPDP"	, '2'												, Nil})
		aAdd(aCli, {"A1_IRBAX"	, '2'												, Nil})
		aAdd(aCli, {"A1_HRCAD"	, time()											, Nil})
		aAdd(aCli, {"A1_DTCAD"	, date()											, Nil})
		                                     		
		lMsErroAuto := .F. 
		MsExecAuto({|x,y| MATA030(x,y)}, aCli, 3) 
		If lMsErroAuto
			DisarmTransaction() 
			MostraErro()     
		Else
			Aviso(cTitulo,'Cadastro de Cliente realizado com sucesso.',{"OK"},3)
		EndIf 

    EndIf
    
Return()                    