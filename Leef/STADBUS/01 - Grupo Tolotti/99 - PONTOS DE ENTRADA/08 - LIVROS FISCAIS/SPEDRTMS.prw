#include 'totvs.ch'
#include "protheus.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³SPEDRTMS     º Autor ³ Bruno Silva        º Data ³  19/05/16º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUnidade  TRS     	   º Contato ³ bruno.fernando@totvs.com.br        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³PE para geracao dos registros "Dxxx" do SPED Fiscal.        º±± 
±±?       	                                         	                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico para Stadtbus                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±º          ³18/06/18 ³Dario Jr - Alterado Alias em todos os casos,      º±±
±±º          ³de 'SFT->' para '(PARAMIXB[3])->', sob orientação Totvs     º±±
±±º          ³Chamado: '3045254' 										  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


/*/{Protheus.doc} SPEDRTMS
PE para geracao dos registros "Dxxx" do SPED Fiscal.
@author Bruno Silva - TRS
@since 19/05/2016
@version 1.0
@return aRet , Array com os registros do SPED Fiscal. 
@see http://tdn.totvs.com/display/public/PROT/SPEDRTMS+-+Retorna+array+CT
/*/User Function SPEDRTMS()
	
	Local _aArea	:= GetArea()	
	Local nPos		:= 0
	Local cReg		:= ""
	Local _cAlias	:= ""
	Local aDoc		:= {}
	Local aRet		:= {}
	Local aLinha	:= {}
	Local lEnt		:=	.F.
	Local lSai		:=	.F.
	Local cCodSit	:=	""
	Local cCdMunOr	:=	""
	Local cCdMunDe	:=	""
	
	nPos		:= ParamIXB[1]
	cReg		:= ParamIXB[2]
	_cAlias		:= ParamIXB[3]
	aDoc		:= ParamIXB[4]
	//Alert("cReg + (PARAMIXB[3])->FT_NFISCAL(1): " + cReg + "|" + (PARAMIXB[3])->FT_NFISCAL)
 		If cReg == "D100"	.And.	aDoc[09]	>	'5000'
			If	(PARAMIXB[3])->FT_NFISCAL	<>	aDoc[01]	.And.	(PARAMIXB[3])->FT_SERIE	<>	aDoc[02]
				dbSelectArea("SFT")
				dbSetOrder(6)
				If	dbSeek(xFilial("SFT") + "S" + aDoc[1] + aDoc[2],.T.)
					If		(	SFT->FT_ESPECIE	==	'CTE'	.Or.	SFT->FT_ESPECIE	==	'CTEOS');
						.And.	SFT->FT_CFOP	>=	'5000'
						AAdd( aLinha , cReg )     //01 - REG
						AAdd( aLinha , "1" )      //02 - IND_OPER // 0- Aquisição; 1- Prestação
						AAdd( aLinha , "0" )      //03 - IND_EMIT
						AAdd( aLinha , "SA1" + cFilAnt + Alltrim(SFT->FT_CLIEFOR) + Alltrim(SFT->FT_LOJA) )    //04 - COD_PART
						//Alert("D100_" + (PARAMIXB[3])->FT_ESPECIE + "_" + (PARAMIXB[3])->FT_SERIE + "_" + (PARAMIXB[3])->FT_NFISCAL )
						If	SFT->FT_ESPECIE	==	'CTE'
							AAdd( aLinha , "57" )    //05 - COD_MOD
						Else
							AAdd( aLinha , "67" )    //05 - COD_MOD
						EndIf
						cCodSit := "00"
						dbSelectArea("SF3")
						dbSetOrder(6)
						If	dbSeek(xFilial("SF3") + aDoc[1] + aDoc[2],.T.)
							If ! Empty(SFT->FT_DTCANC) // Cancelado								
								If SF3->F3_CODRSEF == '102'				
									cCodSit := "05"
								Else				
									cCodSit := "02"
								EndIf
							ElseIf Empty(SFT->FT_DTCANC) .and. SF3->F3_CODRSEF $ '110/204/205/301/302/303/304/305/306' // Uso Denegado			
								cCodSit := "04"    
							ElseIf Empty(SFT->FT_DTCANC)										
								If Empty(SF3->F3_EMINFE) .And. Empty(SF3->F3_CHVNFE)  .And. SF3->F3_ESPECIE <> "NFST"				
									cCodSit := "05"
								EndIf							
							EndIf
						EndIf
						AAdd( aLinha , cCodSit )	//06 - COD_SIT
						AAdd( aLinha , Alltrim(SFT->FT_SERIE)	)    //07 - SER
						AAdd( aLinha , " " )    //08 - SUB
						AAdd( aLinha , Alltrim(SFT->FT_NFISCAL)	)    //09 - NUM_DOC		
						AAdd( aLinha , SFT->FT_CHVNFE )	//10 - CHAVE
						AAdd( aLinha , SFT->FT_EMISSAO )//11 - DT_DOC
						AAdd( aLinha , SFT->FT_ENTRADA )    //12 - DT_A_P
						AAdd( aLinha , "0" )    //13 - TP_CTE ***
						AAdd( aLinha , "" )    //14 - CHV_CTE_REF
						AAdd( aLinha , LTrim(Transform(SFT->FT_VALCONT,"@E 99999999.99")) )      //15 - VL_DOC
						AAdd( aLinha , LTrim(Transform(SFT->FT_DESCONT,"@E 99999999.99")) )     //16 - VL_DESC
						AAdd( aLinha , "1" )    //17 - IND_FRT 0- Por conta de terceiros;1- Por conta do emitente;2- Por conta do destinatário;9- Sem cobrança de frete.
						AAdd( aLinha , LTrim(Transform(SFT->FT_VALCONT,"@E 99999999.99")) )    //18 - VL_SERV
						AAdd( aLinha , LTrim(Transform(SFT->FT_BASEICM,"@E 99999999.99")) )    //19 - VL_BC_ICMS
						AAdd( aLinha , LTrim(Transform(SFT->FT_VALICM,"@E 99999999.99")) )     //20 - VL_ICMS
						AAdd( aLinha , LTrim(Transform(SFT->FT_VALCONT - SFT->FT_BASEICM ,"@E 99999999.99")) )    //21 - VL_NT
						AAdd( aLinha , "" )    //22 - COD_INF
						AAdd( aLinha , SFT->FT_CONTA )    //23 - COD_CTA
						//dbSelectArea("SA1")
						//dbSetOrder(1)
						//dbGoTop()
						//cCdMunOr	:=	SA1->A1_COD_MUN
						//cCdMunOr	:=	Posicione("SA1",1,xFilial("SA1") + SFT->FT_CLIEFOR + SFT->FT_LOJA,"A1_COD_MUN")
						//AAdd(aLinha,SUBSTR(SFT->FT_CHVNFE,1,2) + cCdMunOr)			//24 - COD_MUN_ORIG
						//cCdMunDe	:=	SM0->M0_CODMUN
						//cCdMunDe	:=	Posicione("SM0",1,"01" + cFilAnt,"M0_CODMUN")
						//AAdd(aLinha,cCdMunDe)									//25 - COD_MUN_DEST
						AAdd( aRet , aLinha )
						//////////////////////////////////////////
					EndIf
				EndIf
			EndIf
		EndIf
 		If cReg == "D190"	.And.	aDoc[09]	>	'5000'
			//If	(PARAMIXB[3])->FT_NFISCAL	<>	aDoc[01]	.And.	(PARAMIXB[3])->FT_SERIE	<>	aDoc[02]
				dbSelectArea("SFT")
				dbSetOrder(6)
				dbGoTop()
				If	dbSeek(xFilial("SFT") + "S" + aDoc[1] + aDoc[2],.T.)
					If		(	SFT->FT_ESPECIE	==	'BPE  '	.Or.	SFT->FT_ESPECIE	==	'CTE  '	.Or.	SFT->FT_ESPECIE	==	'CTEOS');
						.And.	SFT->FT_CFOP	>=	'5000'
						AAdd( aLinha , cReg )				//01 - REG
						AAdd( aLinha ,SFT->FT_CLASFIS )		//02 - CLASFIS - CST
						AAdd( aLinha , SFT->FT_CFOP )		//03 - CFOP
						AAdd( aLinha , SFT->FT_ALIQICM )	//04 - ALIQICM
						AAdd( aLinha , SFT->FT_VALCONT )	//05 - VLR. OPERAC.
						AAdd( aLinha , SFT->FT_BASEICM )	//06 - VLR. BASE ICMS
						AAdd( aLinha , SFT->FT_VALICM )		//07 - VLR. ICMS
						AAdd( aLinha , SFT->FT_ISENICM )	//08 - VLR. RED. ICMS
						AAdd( aLinha , '' )					//09 - COD. OBS. ICMS

						AAdd( aRet , aLinha )
					EndIf
				EndIf
			//EndIf
		EndIf


	//Alert("cReg + (PARAMIXB[3])->FT_NFISCAL(2): " + cReg + "|" + (PARAMIXB[3])->FT_NFISCAL)
	RestArea(_aArea)
	//Alert("cReg + (PARAMIXB[3])->FT_NFISCAL(3): " + cReg + "|" + (PARAMIXB[3])->FT_NFISCAL)
Return aRet
