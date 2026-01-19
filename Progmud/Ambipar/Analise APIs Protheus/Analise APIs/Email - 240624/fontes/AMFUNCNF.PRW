#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

#INCLUDE "FILEIO.CH"


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} AMFUNCNF

Biblioteca de funções para tratar informações de notas fiscais do Monitor

@author    Joaquim Novaes Jr
@version   12
@since     20/06/2024
/*/
//------------------------------------------------------------------------------------------


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} RETXML_AMFUNCNF

Salva XML em arquivo e retorna nome.

@author    Joaquim Novaes Jr
@version   12
@since     20/06/2024
/*/
//------------------------------------------------------------------------------------------

User Function RETXML_AMFUNCNF(cPath_File,cXML,cDoc,cSerie,cCNPJ)

	Local cFileXML := cDoc+"_"+cSerie+"_"+cCNPJ+".xml"
	Local nHandle := FCreate(cPath_File+cFileXML)

	FWrite(nHandle,AllTrim(cXML))

	FClose(nHandle)

Return(cPath_File+cFileXML)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PDFNFE_AMFUNCNF

Cria PDF de NFe e retorna nome.

@author    Joaquim Novaes Jr
@version   12
@since     20/06/2024
/*/
//------------------------------------------------------------------------------------------

User Function PDFNFE_AMFUNCNF(cPath_File,cChave,cXML)

	Local cError	 := ''
	Local cWarning	 := ''
	Local cFilePDF := cChave + "_danfe.pdf"
	Local lOpenFile  := .F.

	oNFXML := XmlParser(cXML,"_",@cError,@cWarning)

	U_AMGDASF1(oNFXML,cChave,cPath_File,lOpenFile)

Return(cPath_File+cFilePDF)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PDFNFE_AMFUNCNF

Cria PDF de NFe e retorna nome.

@author    Joaquim Novaes Jr
@version   12
@since     20/06/2024
/*/
//------------------------------------------------------------------------------------------

User Function PDFCTE_AMFUNCNF(cPath_File,cChave,cXML)
	Local cError	:= ''
	Local cWarning	:= ''
	Local cFilePDF := cChave + "_dacte.pdf"
	Local lOpenFile  := .F.
	
	oNFXML := XmlParser(cXML,"_",@cError,@cWarning)
	U_AMGDACTE(oNFXML,cChave,cPath_File,lOpenFile)

Return(cPath_File+cFilePDF)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} RETB64_AMFUNCNF

Retorna arquivo passado em parâmetro em formato base 64.

@author    Joaquim Novaes Jr
@version   12
@since     20/06/2024
/*/
//------------------------------------------------------------------------------------------

User Function RETB64_AMFUNCNF(cFile)
	Local fHdl		:= 00
	Local nLen		:= 00
	Local cBody		:= ''
	Local cEncode64	:= ''
	Local lFormat_Base64 := .F.

	Begin Sequence

		fHdl := fOpen(cFile,FO_READ,,.F.)
		If fHdl < 0
			Break
		Else
			nLen := fSeek(fHdl,0,FS_END)
			fSeek(fhdl, 0)
			fRead(fHdl, @cBody, nLen)
			fClose(fHdl)
			cEncode64 := Encode64(cBody,Nil,.F.,.F.)
			lFormat_Base64 := .T.
		EndIf

	End Sequence

	If !lFormat_Base64
		oUDLOGFONTE:Write( "Problema ao formatar o arquivo "+cFile+" em BASE64." )
	EndIf
Return( cEncode64 )
