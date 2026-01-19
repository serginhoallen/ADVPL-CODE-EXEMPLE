#Include "Protheus.ch"
#include "Totvs.ch"
#Include "Topconn.ch"
#Include "TBIconn.ch"

User Function MALTCLI()

	If FwCodEmp() == "01"

		If IsMemVar("A1_COD")
			If SA1->A1_COD != M->A1_COD .OR. ;
				SA1->A1_POSFREG != M->A1_POSFREG .OR. ;
				SA1->A1_CGC != M->A1_CGC .OR. ;
				SA1->A1_NREDUZ != M->A1_NREDUZ .OR. ;
				SA1->A1_NOME != M->A1_NOME .OR. ;
				SA1->A1_CODCAN != M->A1_CODCAN .OR. ;
				SA1->A1_WTIPNEG != M->A1_WTIPNEG .OR. ;
				SA1->A1_EST != M->A1_EST .OR. ;
				SA1->A1_COD_MUN != M->A1_COD_MUN .OR. ;
				SA1->A1_VEND != M->A1_VEND .OR. ;
				SA1->A1_END != M->A1_END .OR. ;
				SA1->A1_COMPLEM != M->A1_COMPLEM .OR. ;
				SA1->A1_CEP != M->A1_CEP .OR. ;
				SA1->A1_BAIRRO != M->A1_BAIRRO .OR. ;
				SA1->A1_PESSOA != M->A1_PESSOA .OR. ;
				SA1->A1_INSCR != M->A1_INSCR .OR. ;
				SA1->A1_DESCFRE != M->A1_DESCFRE .OR. ;
				SA1->A1_CODECO != M->A1_CODECO .OR. ;
				SA1->A1_VALATE != M->A1_VALATE .OR. ;
				SA1->A1_CANAL != M->A1_CANAL .OR. ;
				SA1->A1_PRAZO != M->A1_PRAZO .OR. ;
				SA1->A1_DMOTENC != M->A1_DMOTENC .OR. ;
				SA1->A1_CONTATO != M->A1_CONTATO .OR. ;
				SA1->A1_TEL != M->A1_TEL .OR. ;
				SA1->A1_DDD != M->A1_DDD .OR. ;
				SA1->A1_DTCAD != M->A1_DTCAD .OR. ;
				SA1->A1_DTCANC != M->A1_DTCANC .OR. ;
				SA1->A1_DLOCURB != M->A1_DLOCURB .OR. ;
				SA1->A1_WCLASVI != M->A1_WCLASVI .OR. ;
				SA1->A1_EXCLUSI != M->A1_EXCLUSI 

				RecLock("SA1", .F.)
				SA1->A1_DALTDMS:= "S"
				MsUnLock()
			EndIf
		EndIf

		//20210420 - Marchi - Módulo Pricing (B2B) - Enviar nova tabela de preço do cliente para o B2B
			U_DWPB2B10(Alltrim(M->A1_COD)) //Rotina que envia tabela de preço do cliente para o B2B
		/************ FIM B2B **********/	  	

	EndIf
Return
