User Function MT103SE2()
Local aRet := {}
// Adicinando o campo E2_HIST ao aCols.
If MsSeek("E2_LINDIG")
aadd(aRet,{Trim(X3Titulo()), SX3->X3_CAMPO, SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, "", SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_F3, SX3->X3_CONTEXT, SX3->X3_CBOX, SX3->X3_RELACAO, ".T."})
EndIf
Return (aRet)
