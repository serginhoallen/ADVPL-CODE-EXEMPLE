#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} TMSAZ005
Função para retornar o valor de impostos de um Documento do TMS
@author Fabio S. Assarice	
@since 17/05/2019
@version P12.1.17
@return nRet - Numerico - Valor total de impostos
@description - Desenvolvido para a BASF
/*/


user function TMSAZ005(cFilTMS,cFilDoc,cDoc,cSerie)
	Local	cAliasIMP 	:= 	GetNextAlias()
	Local	nRet		:=	0
	
	BeginSQL Alias cAliasIMP
		SELECT 
			SUM(FT_VALICM + FT_VALPIS + FT_VALCOF + FT_VALCSL + FT_ICMSRET) AS IMPOSTO
		FROM 
			%TABLE:DT6% AS DT6
			INNER JOIN %TABLE:SFT% AS SFT ON SFT.%NOTDEL% AND FT_FILIAL=DT6_FILDOC AND FT_NFISCAL=DT6_DOC AND FT_SERIE=DT6_SERIE AND FT_CLIEFOR=DT6_CLIDEV AND FT_LOJA=DT6_LOJDEV
		WHERE 
			DT6.%NOTDEL% AND 
			DT6_FILIAL = %EXP:cFilTMS% AND
			DT6_FILDOC = %EXP:cFilDoc% AND 
			DT6_DOC = %EXP:cDoc% AND
			DT6_SERIE = %EXP:cSerie%
	EndSQL
	
	nRet :=	(cAliasIMP)->IMPOSTO
return(nRet)
