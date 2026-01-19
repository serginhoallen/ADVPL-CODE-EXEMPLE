#include "protheus.ch"
#include "totvs.ch"
#include "tbiconn.ch"
#include "topconn.ch"


User Function AjustaSFT()

	Local _sQuery := ""

	If !Used()
		RPCSetType(3)
		PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT"
	EndIf

	_sQuery := "SELECT FT_VALICM, (FT_VOPDIF - FT_ICMSDIF) NOVO_ICMS, R_E_C_N_O_ RECNO "
	_sQuery += "  FROM "+RetSqlName("SFT")+" SFT	"
	_sQuery += " WHERE " + RetSqlCond("SFT") +"  "
	_sQuery += "   AND FT_ICMSDIF > 0				"
	_sQuery += "	AND FT_EMISSAO = '20220128' "
	_sQuery += " ORDER BY FT_NFISCAL					"
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,_sQuery),"_QRYSFT",.F.,.T.)

	while _QRYSFT->(!EOF())
		DbSelectArea("SFT")
		DbGoTo( _QRYSFT->RECNO )
		If RecLock("SFT", .F.)
			SFT->FT_VALICM := _QRYSFT->NOVO_ICMS
			MsUnlock()
		Endif
		_QRYSFT->(DbSkip())
	end
	_QRYSFT->(DbCloseArea())

	_sQrySF3 := "SELECT F3_NFISCAL, R_E_C_N_O_ RECNO   "
	_sQrySF3 += "  FROM "+RetSqlName("SF3")+" SF3	"
	_sQrySF3 += "  WHERE "+RetSqlCond("SF3")+" "
	_sQrySF3 += "	 AND F3_ICMSDIF > 0			  "
	_sQrySF3 += "	 AND F3_EMISSAO  = '20220128' "	"
	DbUseArea(.T.,"TOPCONN",TCGenQry(,,_sQrySF3),"_QRYSF3",.F.,.T.)

	while _QRYSF3->(!EOF())

		_sQrySFT := "SELECT SUM(FT_VALICM) VLR_ICMS	 "
		_sQrySFT += "  FROM "+RetSqlName("SFT")+" SFT "
		_sQrySFT += " WHERE "+RetSqlCond("SFT")+"	"
		_sQrySFT += "   AND FT_ICMSDIF > 0			 "
		_sQrySFT += "	AND FT_NFISCAL = '"+_QRYSF3->F3_NFISCAL+"' "
		DbUseArea(.T.,"TOPCONN",TCGenQry(,,_sQrySFT),"_QRYSFT1",.F.,.T.)

		If _QRYSFT1->(!EOF())
			DbSelectArea("SF3")
			DbGoTo( _QRYSF3->RECNO )
			If RecLock("SF3", .F.)
				SF3->F3_VALICM := _QRYSFT1->VLR_ICMS
				SF3->F3_REPROC := "" //20230531 "N"
			EndIf
		EndIf
		
		_QRYSFT1->(DbCloseArea())
		_QRYSF3->(DbSkip())
	end
	_QRYSF3->(DbCloseArea())

	RESET ENVIRONMENT
Return
