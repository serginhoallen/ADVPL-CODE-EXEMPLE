
#Include "PROTHEUS.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ fMascara	  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/11/17	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@godados.com								  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦Funcao que transforma a campo conta contabil conforme       ¦¦¦
¦¦¦mascara informada pela ANTT                                            ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
user function fMascara(cConta)
	local cRet := ""
	local cMascara :=  alltrim(GetMv("MV_XSMASC",,"1112233"))
    local nNivel := 1
    local nPosicao := 1
    
    cConta := alltrim(cConta)

	for nNivel:= 1 to len(cMascara)

        nMascara := val(substr(cMascara,nNivel,1))

        if len(substr(cConta,nPosicao,len(cConta))) > nMascara
            cRet += substr(cConta,nPosicao,nMascara) + '.'
            nPosicao += nMascara
        else
            cRet += substr(cConta,nPosicao,len(cConta))
            EXIT 
        endif

	next nNivel


return cRet
