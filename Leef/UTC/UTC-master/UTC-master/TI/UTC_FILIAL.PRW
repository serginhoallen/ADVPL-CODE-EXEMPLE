



/*DbSelectArea("SM0")
While SM0->(!Eof() .and. M0_CODFIL == "01")
     aadd(aempO,ALLTRIM(MO_CODIGO)+"="+MO_FILIAL+" "+MO_NOME)
     aadd(aempD,ALLTRIM(MO_CODIGO)+"="+MO_FILIAL+" "+MO_NOME)
     SMO->(DbSkip())
End Do
SM0->(dbCloseArea())*/