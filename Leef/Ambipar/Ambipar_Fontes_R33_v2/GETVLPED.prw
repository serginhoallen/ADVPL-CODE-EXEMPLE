#include "protheus.ch"
#include "topconn.ch"

/*
* Funcao				: GETVLPED 
* Autor				: DANIEL TORNISIELO
* Data				: 17/08/2016
* Observacoes		: Função que retorna o valor do pedágio
*/   
User Function GETVLPED(cFil,cViag) 
	Local cAlias 	:=  GetNextAlias()            
	Local nRet		:=  0   

	BeginSQL Alias cAlias
    	SELECT 
		   SUM(DT8_VALPAS) AS VALOR 
		FROM 
			%TABLE:DUD% DUD
			INNER JOIN %TABLE:DF1% DF1 ON DUD.%NOTDEL% AND DF1_FILDOC = DUD_FILDOC AND DF1_DOC = DUD_DOC AND DF1_SERIE = DUD_SERIE
			INNER JOIN %TABLE:DT8% DT8 ON DT8.%NOTDEL% AND DT8_FILORI = DF1_FILORI AND DT8_NUMCOT = DF1_NUMCOT AND DT8_CODPAS IN(SELECT DT3_CODPAS FROM %TABLE:DT3% DT3 WHERE DT3.%NOTDEL% AND DT3_TIPCMP = '4')
		WHERE
			DUD.%NOTDEL% AND
	  		DUD_FILORI = %Exp:cFil% AND
	  		DUD_VIAGEM = %Exp:cViag%
    EndSQL
    
   (cAlias)->(DbGoTop())
	While (cAlias)->(!Eof())
		
		nRet := (cAlias)->VALOR
		
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())  
Return(nRet)