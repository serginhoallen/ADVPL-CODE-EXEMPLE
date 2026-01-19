// Ponto de entrada para validar alteracao da proposta comercial
User Function FT600TOK()
Local cAreaAnt := alias()
Local aAreaAB6 := AB6->(Getarea())
Local lRet

dbSelectArea("AB6")
dbOrderNickName("PROPOSTA")
If dbSeek(xFilial("AB6")+M->ADY_PROPOS,.F.)
	lRet := .F.
	Alert("Esta proposta está vinculada à ordem de servico "+AB6->AB6_NUMOS+". Portanto, nao pode ser alterada.")
Else
	lRet := .T.
Endif

// Restaura o ambiente
Restarea(aAreaAB6)
dbSelectArea(cAreaAnt)
Return lRet