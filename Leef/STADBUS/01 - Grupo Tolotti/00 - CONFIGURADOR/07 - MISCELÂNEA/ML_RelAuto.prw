// Programa...: ML_RelAuto
// Autor......: Robert Koch
// Data.......: 19/04/2007
// Cliente....: Generico
// Descricao..: Execucao de processos em batch

#include "rwmake.ch"
#include "tbiconn.ch"

// --------------------------------------------------------------------------

/*/{Protheus.doc} ML_RelAuto
Execucao de processos em batch
@author Stadtbus
@since  19/04/2007
@version 1.0
@param _sQual, String, -
@param _xPar02, Variavel, -
/*/User Function ML_RelAuto (_sQual, _xPar02)
	local _aBakSX1  := {}   // Para backup dos param. do SX1
	local _nBakSX1  := 0    // Indice para _aBakSX1
	local _sArq     := ""   // Nome do arquivo a ser gerado (sem extensao)
	
	// Prepara ambiente. Abre arquivos, cria variaveis, etc.
	prepare environment empresa "01" filial "01"
	private __cUserId := "000000"
	private cUserName := "ADMINISTRADOR"
	_sQual = upper (_sQual)

	do case
		case _sQual == "U_ESTPEND"
			u_estpend ()
		case _sQual == "U_IMPZZH"
			u_impzzh (.t.)
		case _sQual == "U_ML_ANPRE"
			cPerg := PADR("ML_ANP", LEN(SX1->X1_GRUPO)," ")
			U_GravaSX1 (cPerg, "01", "      ")
 			U_GravaSX1 (cPerg, "02", "zzzzzz")
			U_GravaSX1 (cPerg, "03", 2)
			U_GravaSX1 (cPerg, "06", stod ("20070901"))
			U_GravaSX1 (cPerg, "07", stod ("20071130"))
			u_ml_anpre (.t.)
		case _sQual == PADR("U_FB_EMARC", LEN(SX1->X1_GRUPO)," ")
			cPerg := PADR("FBEMAR", LEN(SX1->X1_GRUPO)," ")
			U_GravaSX1 (cPerg, "02", stod ("20080116"))
			U_GravaSX1 (cPerg, "03", stod ("20070116"))
			u_fb_emarc (.t.)
		otherwise
			alert ("Programa nao reconhecido")
	endcase
	alert ("Rotina " + _sQual + " executada.")
return
