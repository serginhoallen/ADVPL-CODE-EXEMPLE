//{HT} ================================================================================
//{HT} 000008 = User Function MA080MNU
//{HT} 000026 = User Function MA080VLD
//{HT} 000078 = User Function MMENS903
//{HT} ================================================================================
#INCLUDE "Protheus.ch"
//***************************************************************************
User Function MA080MNU
   //=====================================================//
   //NOMEAR: PE_MA0~1.PRW
   //NOMEFU: MA080MNU
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   // inclui opção no menu do cadastro de Tipos de Entrada e Saida
   // MATA080 - Machado - 01/12/10
   Local aRotina := ParamIxb[1]
   
   u_ponto("MA080MNU")
   aadd(aRotina,{'Copia TES','U_CopTes' , 0 , 3,0,NIL})
RETURN aRotina //.T.
//***************************************************************************
User Function MA080VLD
   Local lRetorno := .T.
   Local aInfo := {}
   Local aOpc := PARAMIXB
   local HTf4Area:=getarea()
   If Inclui
      aadd(aInfo , "903-TES incluido pelo usuário: "+Substr(cUsuario,7,15) )
      aadd(aInfo , " " )
      aadd(aInfo , "Código: "+M->F4_CODIGO )
      aadd(aInfo , "Texto Padrão: "+M->F4_TEXTO )
      aadd(aInfo , "Finalidade..: "+M->F4_FINALID )
   ElseIf Altera
      dbSelectArea("SF4")
      dbSetOrder(1)
      dbSeek(xFilial("SF4")+M->F4_CODIGO)
      For j:=1 to FCount()
         If FieldGet(FieldPos(FieldName(j))) <> &("M->"+(FieldName(j)))
            If Len(aInfo) == 0
               aadd(aInfo , "Evento 903 Filial "+SF4->F4_FILIAL)
               aadd(aInfo , "903-Campos alterados no cadastro de TES: " +M->F4_CODIGO )
               aadd(aInfo , "pelo usuário: "+Substr(cUsuario,7,15) )
               aadd(aInfo , " " )
            Endif
            If ValType(FieldGet(FieldPos(FieldName(j)))) == "N"
               cOld := Str(FieldGet(FieldPos(FieldName(j))))
               cNew := Str(&("M->"+(FieldName(j))))
            Elseif ValType(FieldGet(FieldPos(FieldName(j)))) == "D"
               cOld := DtoC(FieldGet(FieldPos(FieldName(j))))
               cNew := DtoC(&("M->"+(FieldName(j))))
            Elseif ValType(FieldGet(FieldPos(FieldName(j)))) == "C"
               cOld := FieldGet(FieldPos(FieldName(j)))
               cNew := &("M->"+(FieldName(j)))
            Else
               cOld := ""
               cNew := ""
            Endif
            aadd(aInfo , FieldName(j) )
            aadd(aInfo , "Conteúdo Anterior: "+cOld )
            aadd(aInfo , "Novo Conteúdo....: "+cNew )
         Endif
      Next
   Else
      aadd(aInfo , "903-TES excluido pelo usuário: "+Substr(cUsuario,7,15) )
      aadd(aInfo , " " )
      aadd(aInfo , "Código: "+SF4->F4_CODIGO )
      aadd(aInfo , "Texto Padrão: "+SF4->F4_TEXTO )
      aadd(aInfo , "Finalidade..: "+SF4->F4_FINALID )
   Endif
   MEnviaMail("903",aInfo)
   restarea(HTf4area)
Return(lRetorno)
User Function MMENS903
   Local cMens := ""
   Local aInfo := PARAMIXB
   For m:=1 to Len(aInfo[1])
      cMens += aInfo[1][m]+CHR(13)+CHR(10)
   Next
Return cMens
//***************************************************************************
