#INCLUDE "TOTVS.CH"
#INCLUDE 'FWMVCDEF.CH'

/*/{Protheus.doc} MATA010
Ponto de Entrada do Cadastro de Produto.



@type		function
@author		Eurai Rapelli
@since 		2020.08.09

@obs		http://tdn.totvs.com/display/public/PROT/ADV0041_PE_MVC_MATA010_P12
@obs		Atualização 2020.08.09. Eurai Rapelli - #58214 - #58161 - Bloqueio cadastro de produto (No 20200707487252)
/*/
User Function ITEM()
Local aParam		:= PARAMIXB
Local xRet			:= .T.

Private oUAObj     	:= Nil
Private cIdPonto   	:= ''
Private cIdModel   	:= ''
Private cClasse    	:= ''
Private cCRLF 		:= CRLF


Begin Sequence



If aParam <> NIL

	oUAObj      := aParam[1]
	cIdPonto   	:= aParam[2]
	cIdModel   	:= IIf( oUAObj <> NIL, oUAObj:GetId(), aParam[3] )
	cClasse    	:= IIf( oUAObj <> NIL, oUAObj:ClassName(), '' )

	
	
	If cIdPonto == 'MODELVLDACTIVE'


	ElseIf cIdPonto == 'MODELPOS'

		If !(xRet := fModelPos())
			Break
		Endif

	
	ElseIf cIdPonto == 'MODELCOMMITTTS'

		
	Endif




Endif



End Sequence


Return( xRet )


/*/{Protheus.doc} fModelPos
Validacao do Modelo

@type		function
@author		Eurai Rapelli
@since 		2020.08.09

@obs		http://tdn.totvs.com/display/public/PROT/ADV0041_PE_MVC_MATA010_P12
@obs		Atualização 2020.08.09. Eurai Rapelli - #58214 - #58161 - Bloqueio cadastro de produto (No 20200707487252)
/*/
Static Function fModelPos()
Local cQuery	:= ''
Local lRet 	



Begin Sequence



If oUAObj:GetOperation() == MODEL_OPERATION_INSERT

	
	
	If Select('QrySB1') > 0
		QrySB1->( dbCloseArea() )
	Endif
	
	cQuery := cCRLF + "	SELECT  "
	cQuery += cCRLF + "		SB1.R_E_C_N_O_ AS SB1RECNO "
	cQuery += cCRLF + "	FROM "
	cQuery += cCRLF + RetSqlName('SB1') + " SB1 "
	cQuery += cCRLF + "	WHERE "
	cQuery += cCRLF + "		B1_FILIAL 		= '" + xFilial('SB1') + "' "
	cQuery += cCRLF + "		AND B1_DESC 	= '" + M->B1_DESC + "' "
	cQuery += cCRLF + "		AND B1_TIPO 	= '" + M->B1_TIPO + "' "
	cQuery += cCRLF + "		AND B1_POSIPI 	= '" + M->B1_POSIPI + "' "
	cQuery += cCRLF + "		AND B1_CONTA 	= '" + M->B1_CONTA + "' "
	cQuery += cCRLF + "		AND B1_CODISS 	= '" + M->B1_CODISS + "' "
	cQuery += cCRLF + "		AND B1_ZZGRUCT 	= '" + M->B1_ZZGRUCT + "' "
	cQuery += cCRLF + "		AND SB1.D_E_L_E_T_ = ' ' "


	DbUseArea(.T.,'TOPCONN',TcGenQry(,,ChangeQuery(cQuery)),'QrySB1',.T.,.T.)
	

	If QrySB1->( !EOF() )
		Help(NIL, NIL, 'xMATA010/fModelPos', NIL, 'Já existe produto com esse cadastro. [FILIAL/DESCRICAO/TIPO/NCM/CONTA/COD ISS/GRUPO CONTABIL]', 1, 0, NIL, NIL, NIL, NIL, NIL, {'Linha{'+cValtoChar(ProcLine(0))+'}'})
		QrySB1->( dbCloseArea() )
		lRet			:= .F.; Break
	Endif
	QrySB1->( dbCloseArea() )
	

Endif



End Sequence



Return( lRet )





