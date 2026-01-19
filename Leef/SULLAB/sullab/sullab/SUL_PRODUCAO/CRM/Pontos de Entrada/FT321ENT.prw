
// PE. NAO TESTADO AINDA - CRM

User Function FT321ENT()
Local cCodVend := PARAMIXB[1]
Local aEntidades := {}

DbSelectArea("SA1")
DbSetOrder(1)

If SA1->(DbSeek(xFilial("SA1")))

While SA1->(!Eof()) .AND. SA1->A1_FILIAL == xFilial("SA1")
 If SA1->A1_VEND == cCodVend 
 aAdd(aEntidades,{ "SA1" ,; // Entidade
 SA1->A1_COD ,; // Cód.Entidade
 SA1->A1_LOJA ,; // Loja da Entidade 
 SA1->A1_NOME}) // Nome 
 EndIf
 SA1->(DbSkip())
 End

EndIf

Return(aEntidades)
