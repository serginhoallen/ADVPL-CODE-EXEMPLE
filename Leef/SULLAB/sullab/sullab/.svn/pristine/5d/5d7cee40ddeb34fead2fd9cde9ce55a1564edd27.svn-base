#include "PROTHEUS.CH"
#include "RWMAKE.CH"
#include "TOPCONN.CH"
#Include "AP5Mail.ch"
#INCLUDE "TBICONN.CH"

USER FUNCTION A410CONS() 
	Local _aBtns := {}    
	// ATIVANDO F8 para consulta do Contrato.
	// SetKey(VK_F8, {|| U_CSLCTR()})
	///////
	if INCLUI 
		Aadd(_aBtns,{"C8", {||U_LEGPV()} ,"Legenda Linha"}) 
	ENDIF 

	Aadd(_aBtns,{"C9", {||U_BUT001()} ,"CTR-Consulta Contrato/Edital"})         

RETURN( _aBtns )


User Function LEGPV()
	MsgInfo('LARANJA - Sem Saldo para Atender / Sem Xml/Itens a Classificar' + chr(13) + chr(10) + ' CIANO - Sem Saldo para Atender / Com Xml/Itens a Classificar' , "COR DE FUNDO DA LINHA")
return

User function BUT001()
	//   CONSUTLA DE CONTRATOS, 
	// cod. Edital  = CN9_CODED
	local oNewDialog
	Local aArea := GetArea()
	local nopcao:=0
	Local cDesc := ""
	Local lSaida := .F.
	Local _PrgChm := FunName()
	Local _cCliente := space(6)
	Local _cNome := ""
	Local aTrab :={}
	
	Private TSLB := GetNextAlias() //Alias Tabela Temporária
	
	aCampos := {}
	nopcao:=0
	if alltrim(_PrgChm)="MATA410" 
		if INCLUI
			IF TYPE ("M->C5_CLIENTE") <> "U"
				_cCliente := M->C5_CLIENTE
			endif
			if val(_cCliente)<=0
				nopcao:=0
				DEFINE MSDIALOG oNewDialog TITLE 'Procurar contrato de Cliente '  FROM 000, 000  TO 160, 600 COLORS 0, 16777215 PIXEL
				@ 010,010 SAY "Cod.Cliente :" OF oNewDialog PIXEL SIZE 100,009
				@ 010,070 MSGET ocCliente VAR _cCliente F3 "SA1" Picture "@!" SIZE 50, 10 of oNewDialog  PIXEL   
				@ 030,010 BUTTON '&Cancela' SIZE 55 ,15 ACTION  oNewDialog:End() Of oNewDialog PIXEL
				@ 030,070 BUTTON '&Ok' SIZE 35 ,15 ACTION  (nopcao := 1, oNewDialog:End()) Of oNewDialog PIXEL
				ACTIVATE MSDIALOG oNewDialog CENTERED
				if nopcao =0 .or. val(_cCliente)=0
					lSaida := .T.
				endif
			endif	
			_cNome:=POSICIONE("SA1",1,XFILIAL("SA1")+_cCliente,"A1_NREDUZ")
			if alltrim(_cNome) = ""
				lSaida := .T.
			endif
			////////////// INICIO DA ROTINA
			if !lSaida
				nopcao:=0
				cQuery := " SELECT CN9.CN9_NUMERO AS CONTRATO,"
				cQuery += " CN9.CN9_CODED AS EDITAL,CN9.CN9_NUMPR AS NPROCESSO,"
				cQuery += " CONVERT(varchar(10),CAST(CN9.CN9_DTINIC AS date), 103) AS DTINICIAL,"
				cQuery += " CONVERT(varchar(10),CAST(CN9.CN9_DTFIM AS date), 103) AS  DTFINAL,"
				cQuery += " CN9.CN9_TPCTO AS TPCTO,SA1.A1_NOME AS NOME,SA1.A1_NREDUZ AS REDUZIDO"
				cQuery += " FROM  dbo.CN9010 AS CN9 INNER JOIN "
				cQuery += " dbo.CNC010 AS CNC ON (CNC.CNC_NUMERO=CN9.CN9_NUMERO  AND CNC.CNC_REVISA=CN9.CN9_REVISA) INNER JOIN "
				cQuery += " dbo.SA1010 AS SA1 ON CNC.CNC_CLIENT=SA1.A1_COD "
				cQuery += " WHERE (CNC.CNC_CLIENT='"+_cCliente+"') AND (CN9.D_E_L_E_T_ <> '*') AND (CNC.D_E_L_E_T_ <> '*') AND (SA1.D_E_L_E_T_ <> '*')"
				dbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery),"TCLSC", .F., .T.)
				COUNT TO nRecCount
				If nRecCount > 0
					AADD(aTrab,{ "EDITAL" ,"C", 15, 0 })
					AADD(aTrab,{ "NPROCE" ,"C", 15, 0 })
					AADD(aTrab,{ "CONTRA" ,"C", 15, 0 })
					AADD(aTrab,{ "NOME"   ,"C", 20, 0 })
					AADD(aTrab,{ "DTINIC" ,"C", 10, 0 })
					AADD(aTrab,{ "DTFINA" ,"C", 10, 0 })
					AADD(aTrab,{ "TPCTO"  ,"C", 3, 0 })
					
					//cArqDBF0 := CriaTrab( aTrab, .T. )
					//cArqNTX0 := CriaTrab( NIL, .F. )
					//Use &cArqDBF0 Alias "TSLB" Exclusive New  
					
					//-------------------
					//Criação do objeto
					//-------------------
					If (Select(TSLB) > 0)
						oTSLB:Delete()
					EndIf
					oTSLB := FWTemporaryTable():New( TSLB, aTrab )
					oTSLB:AddIndex("01", { "NPROCE" } )	
					oTSLB:Create()
					
					dbSelectArea("TCLSC")
					dbGoTop()
					While !EOF()
						_zEdita    := TCLSC->EDITAL
						_zNproce  := TCLSC->NPROCESSO
						_zContra := TCLSC->CONTRATO
						_zNome   := TCLSC->REDUZIDO
						_zDTINIC  := TCLSC->DTINICIAL
						_zDTFINA   := TCLSC->DTFINAL
						_zTPCTO  := TCLSC->TPCTO
						
						DbSelectarea(TSLB)
						(TSLB)->(DBAppend()) //RECLOCK( "TSLB", .T. )
						(TSLB)->EDITAL  := _zEdita  
						(TSLB)->NPROCE  := _zNproce 
						(TSLB)->CONTRA  := _zContra 
						(TSLB)->NOME    := _zNome   
						(TSLB)->DTINIC  := _zDTINIC 
						(TSLB)->DTFINA  := _zDTFINA 
						(TSLB)->TPCTO   := _zTPCTO  
						
						(TSLB)->(DBCommit()) //MSUNLOCK()
						
						dbSelectArea("TCLSC")
						dbSkip()
					EndDo
					TCLSC->(dbCloseArea())
					AADD(aCampos,{"EDITAL"   ,"Edital" })
					AADD(aCampos,{"NPROCE","n.Processo"  })
					AADD(aCampos,{"CONTRA"  ,"Contrato"  })
					AADD(aCampos,{"NOME" ,"Cliente"})
					AADD(aCampos,{"DTINIC" ,"Dt.Inicial"})
					AADD(aCampos,{"DTFINA" ,"Dt.Final"  })
					AADD(aCampos,{"TPCTO" ,"Tipo Contr."})
					DbSelectarea(TSLB)
					(TSLB)->(DbGotop())
					DEFINE MSDIALOG oNewDialog TITLE 'Contratos do Cliente ' +  _cCliente + '/' + _cNome + " " FROM 000, 000  TO 500, 1024 COLORS 0, 16777215 PIXEL
					@ 10 , 010 SAY  cDesc OF oNewDialog PIXEL SIZE 250,010
					@ 20,010 TO 230,500 BROWSE (TSLB) FIELDS aCampos 
					@ 235,010 BUTTON '&Ok' SIZE 35 ,15 ACTION  (nopcao := 1, oNewDialog:End()) Of oNewDialog PIXEL
					ACTIVATE MSDIALOG oNewDialog CENTERED
				else
					msgAlert("Codigo "+ _cCliente + " -  Sem Contratos.")
				endif
				(TSLB)->(dbCloseArea())
			endif	
			//////////////   DENTRO DA INCLUSAO DO PEDIDO 	    
		endif
	endif
	RestArea( aArea )
return   
