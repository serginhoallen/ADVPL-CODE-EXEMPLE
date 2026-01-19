#Include "Protheus.ch"

/**********************************************************************************************************
PE UsrIdBol - Rotina para retornar o nome do arquivo do boleto, onde, caso tenha NFSe autorizada, usa o 
campo F2_NFELETR para compor o nome do arquivo de boletos
EOB - Logithink - 02/02/2021
**********************************************************************************************************/
User Function UsrIdBol(cPrefixo,cNumero,cParcela,cTipo) 
local cIdTitulo := AllTrim(cNumero)+if(Empty(cParcela), "", "_"+AllTrim(cParcela))
local cIdPdf    := "boleto_"+cIdTitulo+"_"+DtoS(dDataBase)+StrTran(Time(), ":", "")+".pdf" 	
local lImpNFSE  := GetMV("GB_IMPNFSE",,.F.)  // EOB - Logithink - 22/09/2020 - tratamento para impressão de NFS-e
local cFilNFSE  := GetMV("GB_FILNFSE",,"")	// EOB - Logithink - 22/09/2020 - tratamento para impressão de NFS-e

If ALLTRIM(cPrefixo) == "RPS" .AND. ALLTRIM(cTipo) == "NF" .AND. lImpNFSE .AND. ALLTRIM(cFilAnt) $ cFilNFSE 
	// Checar se a NFS-e está autorizada
	SF2->(dbSeek(xFilial("SF2") + cNumero + cPrefixo))
	If SF2->F2_FIMP == "S" .AND. !EMPTY(SF2->F2_NFELETR)
		cIdPdf := "boleto_"+ALLTRIM(SF2->F2_NFELETR)+"_"+DtoS(dDataBase)+StrTran(Time(), ":", "")+".pdf" 
	EndIf
EndIf
Return cIdPdf 
