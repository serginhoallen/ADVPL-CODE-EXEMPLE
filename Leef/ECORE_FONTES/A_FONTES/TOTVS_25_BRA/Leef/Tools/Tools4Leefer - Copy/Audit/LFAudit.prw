#Include "TOTVS.ch"
#Include 'FWMVCDef.ch'
#INCLUDE 'DBTREE.CH'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#Include "FWBROWSE.CH"
#include 'topconn.ch'





User Function LFAudit
Local oBrowse    := Nil
Local oColumn    := Nil
Local aTabela    := { 'NSZ', 'NSZ' }
Local aCpoLog    := {}
Local cFilterLog := ""
Local cAliasLog  := ""
Local nX         := 0
Local lOperacao  := .F.

	oBrowse := FWMBrowse():New()
	oBrowse:SetDescription( STR0001 ) //-- "Histórico de Alterações de Assunto Jurídico / Processos"
	oBrowse:SetLocate()	
	
	//-- Embedded Audit Trail - API de consulta
	If "_TTAT_LOG" $ cTabela

		cFilterLog := " TRIM(TMP_UNQ) = TRIM('" + AllTrim(xFilial("NSZ") + cProcesso) + "')"
		cAliasLog := FwATTViewLog( aTabela, cFilterLog )
		
		If !Empty( cAliasLog )		
		
			( cAliasLog )->( DbGotop() )			
				
			/* Colunas do Browse */ 	
			//-- Campos que serão apresentados na tela
			aAdd( aCpoLog, { "TMP_USER",    STR0003, 35  } )	//-- "Usuario"
			aAdd( aCpoLog, { "TMP_DTIME",   STR0004, 22  } )	//-- "Data / Horario"
			aAdd( aCpoLog, { "TMP_FIELD",   STR0005, 10  } )	//-- "Campo"
			aAdd( aCpoLog, { "TMP_COLD",    STR0006, 100 } )	//-- "Dado Antigo"
			aAdd( aCpoLog, { "TMP_CNEW" ,   STR0007, 100 } )	//-- "Dado Novo"
			aAdd( aCpoLog, { "TMP_OPERATI", STR0011, 100 } )	//-- "Operação"
			
			For nX := 1 To Len( aCpoLog )
				oColumn := FWBrwColumn():New()
				lOperacao := aCpoLog[nX][1] == "TMP_OPERATI"

				If !(lOperacao)
					oColumn:SetData( &( "{|| " + aCpoLog[nX][1] + " }" ) )
				Else
					oColumn:SetData( &( '{|| J271SetOpe(TMP_OPERATI) }' ))
				EndIf

				oColumn:SetTitle( aCpoLog[nX][2] )
				oColumn:SetSize( aCpoLog[nX][3] )
				oBrowse:SetColumns( { oColumn } )				
			Next nX
			
			oBrowse:SetAlias( cAliasLog )			
			oBrowse:SetUseFilter( .F. )
		    oBrowse:AddButton( STR0008 ,,, 2 )	//-- Visualizar
			oBrowse:ForceQuitButton( .T. ) 
		EndIf
	
	//-- Tabela O0X
	Else
		oBrowse:SetAlias( cTabela )
		oBrowse:SetFilterDefault( " O0X_KEY == '" + cFilProc + cProcesso + "' " )
		oBrowse:SetMenuDef( 'LFAudit' )
	EndIf

	oBrowse:SetDataTable()	
	oBrowse:Activate()

	 //-- Fechando alias da API de consulta ao Embedded Audit Trail
	FwATTDropLog(cAliasLog)	




/*/{Protheus.doc} LFRETAUD
Rotina para executar a leitura do Audit log do Protheus, 
@type function
@version 1.0
@author Daniel Assis
@since 11/22/2023
@param cTab, character, Alias da Tabela a ser analisada
@param cBaseExt, character, Base de DAdos no mesmo server em caso do audittral estar instalado em outra base.
@param nOper, numeric, Codigo da Operação onde 1=Inclusão , 2-Alteração 3-Exclusão 
@return variant, Array contendo o movimento da tabela 
/*/
User function LFRETAUD(cTab,cBaseExt,nOper,cWhere,cCampo)
	Local cExtAud	:= "_TTAT_LOG"
	Local cDBTAB	:= ''
	Local cTabEmp := ''
	Local aTabelas  := {}
	Local aOrdem    := {}
	Local cFilter   := ""
	Local cOrdem    := ""
	Local cOpIn     := ""
	Local cAftFilter:= ""
	Local nOrder    := 0
	Local oSection
	Local aSays     	:= {}, aButtons := {}, nOpca := 0
	Default cTab 	:= "SA1"
	Default BaseExt	:= ""
	Default nOper	:= 2
	DEfault cWhere  := ''
	Default cCampo  := ''
	Private cPerg 	 := PadR ("CFG700", Len (SX1->X1_GRUPO))
	AAdd( aOrdem, "TMP_DTIME, TMP_FIELD, TMP_USER" )
	AAdd( aOrdem, "TMP_FIELD, TMP_USER, TMP_DTIME" )
	AAdd( aOrdem, "TMP_FIELD, TMP_DTIME, TMP_USER" )
	AAdd( aOrdem, "TMP_DTIME, TMP_USER, TMP_FIELD" )
	AAdd( aOrdem, "TMP_USER, TMP_DTIME, TMP_FIELD" )
	AAdd( aOrdem, "TMP_USER, TMP_FIELD, TMP_DTIME" )
	AAdd( aOrdem, "TMP_PROGRAM, TMP_FIELD, TMP_USER" )
	AAdd( aOrdem, "TMP_HOSTNAM, TMP_USER, TMP_DTIME" )
//Para criar a ordem por Operação ou Deleção, deve ser usado os campo OPERATI ou DELETE
//AAdd( aOrdem, "OPERATI, DELETE" )
	Pergunte(cPerg,.F.)
	AADD(aSays,"Leef Audit - Protheus")
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
	FormBatch("Audit", aSays, aButtons,, 160 )
	If nOpca == 0
		Return
	EndIf
// Filtro de tabelas
	aTabelas := { Upper( MV_PAR01 ), Upper( MV_PAR02 ) }
	If !Empty(MV_PAR03)
		cFilter += MV_PAR03 // String de filtro em sintaxe SQL
	End
	If !Empty(MV_PAR04)
		if !Empty(cFilter)
			cFilter += " AND "
		end
		cFilter += MV_PAR04 // String de filtro em sintaxe SQL
	End
	If !Empty(MV_PAR05)
		if !Empty(cFilter)
			cFilter += " AND "
		end
		cFilter += Upper( MV_PAR05 ) // String de filtro em sintaxe SQL
	End
	// Filtro de operação (inclusão, alteração e exclusão)
	cOpIn := ""
	if !Empty(cFilter)
		cFilter += " AND "
	end
	If MV_PAR08 == 1 .Or. MV_PAR09 == 1 .Or. MV_PAR10 == 1
		cOpIn := "( "
	Else
		cOpIn := "( OPERATI=' ' "
	EndIf
	If MV_PAR08 == 1   // inclusao
		If "OPERATI" $ cOpIn
			cOpIn += " OR "
		EndIf
		cOpIn += " OPERATI='I' "
	EndIf

	If MV_PAR09 == 1    // ALTERACAO
		If "OPERATI" $ cOpIn
			cOpIn += " OR "
		EndIf
		cOpIn += " OPERATI='U' "
	EndIf
	If MV_PAR10 == 1    // EXCLUSAO
		If "OPERATI" $ cOpIn
			cOpIn += " OR "
		EndIf
		cOpIn += " OPERATI='X' OR OPERATI='D' "
	EndIf
	If !Empty( cOpIn )
		cOpIn += " ) "
	EndIf
	cFilter += cOpIn

	If !Empty( MV_PAR11 )
		if !Empty(cFilter)
			cFilter += " AND "
		end
		cFilter += MV_PAR11
	EndIf

	If MV_PAR12 == 2
		cAftFilter += "TMP_OK<>'2' "
	ElseIf MV_PAR12 == 3
		cAftFilter += "TMP_OK='2' "
	EndIf
	cOrdem := aOrdem[ 1 ]
	cTabEmp :=  RetSQLName(cTab)
	cDBTAB	:= iif(empty(BaseExt),cTabEmp+cExtAud,BaseExt+'.dbo.'+cTabEmp+cExtAud)
	cQRYTMP:=" SELECT  "
	cQRYTMP+=" CASE WHEN TTAT_OPERATI = 'I' THEN 'INCLUSAO' "
	cQRYTMP+="        WHEN TTAT_OPERATI = 'U' THEN 'ALTERACAO' "
	cQRYTMP+="        WHEN TTAT_OPERATI IN ('X','D') THEN 'EXCLUSAO' "
	cQRYTMP+="        ELSE 'UNDEFINED' "
	cQRYTMP+=" END AS  OPER, "
	cQRYTMP+=" TMPALIA.TTAT_OPERATI AS TMP_OPERATI,  "
	cQRYTMP+=" TMPALIA.TTAT_RECNO AS TMP_RECNO,  "
	cQRYTMP+=" TMPALIA.TTAT_FIELD AS TMP_FIELD,  "
	cQRYTMP+=" TMPALIA.TTAT_COLD AS TMP_COLD,  "
	cQRYTMP+=" TMPALIA.TTAT_CNEW AS TMP_CNEW,  "
	cQRYTMP+=" TMPALIA.TTAT_USER AS TMP_USER,  "
	cQRYTMP+=" TMPALIA.TTAT_PROGRAM AS TMP_PROGRAM,  "
	cQRYTMP+=" TMPALIA.TTAT_DELET AS TMP_DELET,  "
	cQRYTMP+=" TMPALIA.TTAT_HOSTNAM AS TMP_HOSTNAM,"
	cQRYTMP+=" TO_CHAR(TMPALIA.TTAT_DTIME, 'DD-MON-YYYY HH24:MI:SSxFF') TTAT_DTIME  "
	cQRYTMP+=" FROM "+cDBTAB+" TMPALIA  "
	cQRYTMP+=" WHERE "
	if nOper == 2
		cQRYTMP+=" TMPALIA.TTAT_COLD is not null  "
		cQRYTMP+=" AND TMPALIA.TTAT_CNEW is not null  "
		cQRYTMP+=" AND TMPALIA.TTAT_COLD <> TMPALIA.TTAT_CNEW  "
	elseif nOper == 1
		cQRYTMP+=" TMPALIA.TTAT_COLD is null  "
		cQRYTMP+=" AND TMPALIA.TTAT_CNEW is not null  "
	endif
	if !(Empty(cCampo))
		cQRYTMP+=" AND TMPALIA.TTAT_FIELD = '"+cCAMPO+"'  "
	endif
	if !(Empty(cWhere))
		cQRYTMP+=" AND TMPALIA.TTAT_CNEW = 'L'  "
		cQRYTMP+=" AND TMPALIA.TTAT_FIELD NOT IN ('CP_OK')  "
	endif
	cQRYTMP+=" AND TMPALIA.TTAT_DTIME >= '"+dtos(dDataIni)+"'  "
	TCQUERY cQRYTMP NEW ALIAS 'TMPTRB'
	(TMPTRB)->(dbgotop())
	if !((TMPTRB)->(eof()))
		do while !((TMPTRB)->(eof()))
			aadd(aRetorno,{;
				(TMPTRB)->(OPER),;
				(TMPTRB)->(TTAT_OPERATI),;
				(TMPTRB)->(TTAT_RECNO),;
				(TMPTRB)->(TTAT_FIELD),;
				(TMPTRB)->(TTAT_COLD),;
				(TMPTRB)->(TTAT_CNEW),;
				(TMPTRB)->(TTAT_USER),;
				(TMPTRB)->(TTAT_PROGRAM),;
				(TMPTRB)->(TTAT_DELET),;
				(TMPTRB)->(TTAT_DTIME)})
			(TMPTRB)->(DbSkip)
		enddo
	endif
	(TMPTRB)->(dbclosearea())
return(aRetorno)



static function valdaud
	Local aTabelas  := {}
	Local aOrdem    := {}
	Local cFilter   := ""
	Local cOrdem    := ""
	Local cOpIn     := ""
	Local cAftFilter:= ""
	Local nOrder    := 0
	Local oSection
	Local aSays     	:= {}, aButtons := {}, nOpca := 0
	Private cPerg 	 := PadR ("CFG700", Len (SX1->X1_GRUPO))
	AAdd( aOrdem, "TMP_DTIME, TMP_FIELD, TMP_USER" )
	AAdd( aOrdem, "TMP_FIELD, TMP_USER, TMP_DTIME" )
	AAdd( aOrdem, "TMP_FIELD, TMP_DTIME, TMP_USER" )
	AAdd( aOrdem, "TMP_DTIME, TMP_USER, TMP_FIELD" )
	AAdd( aOrdem, "TMP_USER, TMP_DTIME, TMP_FIELD" )
	AAdd( aOrdem, "TMP_USER, TMP_FIELD, TMP_DTIME" )
	AAdd( aOrdem, "TMP_PROGRAM, TMP_FIELD, TMP_USER" )
	AAdd( aOrdem, "TMP_HOSTNAM, TMP_USER, TMP_DTIME" )
//Para criar a ordem por Operação ou Deleção, deve ser usado os campo OPERATI ou DELETE
//AAdd( aOrdem, "OPERATI, DELETE" )
	Pergunte(cPerg,.F.)
	AADD(aSays,"Leef Audit - Protheus")
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )
	FormBatch("Audit", aSays, aButtons,, 160 )
	If nOpca == 0
		Return
	EndIf
// Filtro de tabelas
	aTabelas := { Upper( MV_PAR01 ), Upper( MV_PAR02 ) }
	If !Empty(MV_PAR03)
		cFilter += MV_PAR03 // String de filtro em sintaxe SQL
	End
	If !Empty(MV_PAR04)
		if !Empty(cFilter)
			cFilter += " AND "
		end
		cFilter += MV_PAR04 // String de filtro em sintaxe SQL
	End
	If !Empty(MV_PAR05)
		if !Empty(cFilter)
			cFilter += " AND "
		end
		cFilter += Upper( MV_PAR05 ) // String de filtro em sintaxe SQL
	End


// Filtro de operação (inclusão, alteração e exclusão)
	cOpIn := ""
	if !Empty(cFilter)
		cFilter += " AND "
	end
	If MV_PAR08 == 1 .Or. MV_PAR09 == 1 .Or. MV_PAR10 == 1
		cOpIn := "( "
	Else
		cOpIn := "( OPERATI=' ' "
	EndIf
	If MV_PAR08 == 1   // inclusao
		If "OPERATI" $ cOpIn
			cOpIn += " OR "
		EndIf
		cOpIn += " OPERATI='I' "
	EndIf

	If MV_PAR09 == 1    // ALTERACAO
		If "OPERATI" $ cOpIn
			cOpIn += " OR "
		EndIf
		cOpIn += " OPERATI='U' "
	EndIf
	If MV_PAR10 == 1    // EXCLUSAO
		If "OPERATI" $ cOpIn
			cOpIn += " OR "
		EndIf
		cOpIn += " OPERATI='X' OR OPERATI='D' "
	EndIf
	If !Empty( cOpIn )
		cOpIn += " ) "
	EndIf
	cFilter += cOpIn

	If !Empty( MV_PAR11 )
		if !Empty(cFilter)
			cFilter += " AND "
		end
		cFilter += MV_PAR11
	EndIf

	If MV_PAR12 == 2
		cAftFilter += "TMP_OK<>'2' "
	ElseIf MV_PAR12 == 3
		cAftFilter += "TMP_OK='2' "
	EndIf
	cOrdem := aOrdem[ 1 ]
	FWMsgRun(,{|| cAlias := FwATTViewLog(aTabelas,cFilter,cOrdem,cAftFilter,MV_PAR06,MV_PAR07) } ,  , "Consultando banco de dados..." ) // "Consultando banco de dados..."
Return





Static Function CmpAudit()
	Local aCmpAudit:={}
	aadd(aCmpAudit,{"TMP_OK","indica se o registro do log é confiável ou foi adulterado   "})
	aadd(aCmpAudit,{"TMP_USER","Usuário no Protheus"})
	aadd(aCmpAudit,{"TMP_UDB","Usuário do banco de dados "})
	aadd(aCmpAudit,{"TMP_TYPE","Tipo de dado    "})
	aadd(aCmpAudit,{"TMP_FIELD","Nome do campo"})
	aadd(aCmpAudit,{"TMP_PROGRAM","Nome da rotina principal a partir do menu do Protheus   "})
	aadd(aCmpAudit,{"TMP_OPERATI","Operação no banco de dados (inclusão, alteração, exclusão)"})
	aadd(aCmpAudit,{"TMP_COLD","Conteúdo antes da atualização"})
	aadd(aCmpAudit,{"TMP_CNEW","Conteúdo depois da atualização"})
	aadd(aCmpAudit,{"TMP_UNQ","Chave única do registro                 "})
	aadd(aCmpAudit,{"TMP_RECNO","Número de registro"})
	aadd(aCmpAudit,{"TMP_HOSTNAM","IP do Servidor do Protheus"})
	aadd(aCmpAudit,{"TMP_DTIME","Campo composto de data e hora"})
return(aCmpAudit)






// |CFG700|,|01|,|Tabela início ?					|,|¿Tabla Inicio ?|,|Start table ?							|,|MV_CH1|,|C|,3,0,0,	|G|,||,|		|,|					|,||,||,|SC5|,||,||,||,||
// |CFG700|,|02|,|Tabela fim ?						|,|¿Tabla Final ?|,|End table ? 							|,|MV_CH2|,|C|,3,0,0,	|G|,||,|		|,|					|,||,||,|SC5|,||,||,||,||
// |CFG700|,|03|,|Campo ?							|,|¿Campo ?|,|Field ?										|,|MV_CH3|,|C|,99,0,0,	|R|,||,|		|,|					|,||,||,|TMP_FIELD|,||,||
// |CFG700|,|04|,|Usuário ?							|,|¿Usuario ?|,|User ?										|,|MV_CH4|,|C|,99,0,0,	|R|,||,|		|,|					|,||,||,|TMP_USER|,||,||,
// |CFG700|,|05|,|Rotina ?							|,|¿Rutina ?|,|Routine ?									|,|MV_CH5|,|C|,99,0,0,	|R|,||,|		|,|					|,||,||,|TMP_PROGRAM|,||,
// |CFG700|,|06|,|Data inicial ?					|,|¿Fecha inicial ?|,|Start date ?							|,|MV_CH6|,|D|,8,0,0,	|G|,||,|		|,|					|,||,||,|20241129|,||,||,
// |CFG700|,|07|,|Data final ?						|,|¿Fecha final ?|,|End date ?								|,|MV_CH7|,|D|,8,0,0,	|G|,||,|		|,|					|,||,||,|20241129|,||,||,
// |CFG700|,|08|,|Operação de inclusão ?			|,|¿Operación de inclusión ?|,|Inclusion operation ?		|,|MV_CH8|,|N|,1,0,1,	|C|,||,|		|,|Sim				|,|Sí|,|Yes|,||,||,|Não|,
// |CFG700|,|09|,|Operação de alteração ?			|,|¿Operación de modificación ?	|,|Edition operation ?		|,|MV_CH9|,|N|,1,0,1,	|C|,||,|		|,|Sim				|,|Sí|,|Yes|,||,||,|Não|,
// |CFG700|,|10|,|Operação de exclusão ?			|,|¿Operación de borrado ?|,|Deletion operation ?			|,|MV_CHA|,|N|,1,0,1,	|C|,||,|		|,|Sim				|,|Sí|,|Yes|,||,||,|Não|,
// |CFG700|,|11|,|Registro ?						|,|¿Registro ?|,|Record ?									|,|MV_CHB|,|N|,99,0,0,	|R|,||,|MV_PAR11|,|	  				|,||,||,|TMP_RECNO|,||,||
// |CFG700|,|12|,|Situação ?						|,|¿Situación ?|,|Status ?									|,|MV_CHC|,|N|,1,0,1,	|C|,||,|		|,|Todos			|,|Normais|,|Adulterados|
// |CFG700|,|13|,|Operação de Recuperação ?			|,|¿Operación de recuperación ?|,|Recovery Operation ?		|,|MV_CHD|,|N|,1,0,1,	|C|,||,|		|,|Sim				|,|Si|,|Yes|,||,||,|Não|,
// |CFG700|,|14|,|Exclui campos não alterados ?		|,|¿Elimina campos no modificado|,|Delete unedited fields ?	|,|MV_CHE|,|N|,1,0,1,	|C|,||,|		|,|Sim				|,|Sí|,|Yes|,||,||,|Não|,
// |CFG700|,|15|,|Dados Protegidos ?				|,|¿Datos protegidos ?|,|Protected Data ?					|,|MV_CHF|,|C|,1,0,1,	|C|,||,|		|,|Não Diferencia	|,|No diferencia|,|Do not
// |CFG700|,|16|,|Destacar Dados Protegidos ?		|,|¿Destacar datos protegidos ?|,|Highlight Protected Data ?|,|MV_CHG|,|C|,1,0,1,	|C|,||,|		|,|Não				|,|No|,|No|,||,||,|Sim|,|
