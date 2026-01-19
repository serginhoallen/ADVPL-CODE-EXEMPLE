/*/{Protheus.doc} FA050DEL
Chamada principal da função
@type function
@version  1.0
@author william.campana
@since 13/07/2023
/*/
user function FA050DEL()
   local   aArea      as array

   private _cFindZ05  as character

   aArea     := fwGetArea()
   _cFindZ05 := SE2->E2_FILIAL + SE2->E2_NUM + SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE + SE2->E2_LOJA

   if ((LEFT(SE2->E2_ORIGEM, 4) == "CNTA") .and. (allTrim(SE2->E2_TIPO) == "PR"))
      processZ05()

      dbSelectArea("Z05")
      Z05->(dbOrderNickName("IDXZ050001"))
      if (Z05->(msSeek(_cFindZ05)))
         begin transaction

            pcoIniLan(__PROCESS, .t.)

            while (!Z03->(eof()) .and. Z03->Z03_FILIAL + Z03->Z03_NUMDOC + Z03->Z03_SERIE + Z03->Z03_FORNECE + Z03->Z03_LOJA == cFindZ03) 
               lReturn := pcoVldLan(__PROCESS, __ITEM, __PROGRAM)
  
               pcoDetLan(__PROCESS, __ITEM, __PROGRAM, .f., (__PROCESS + __ITEM))

               Z03->(dbSkip())
            endDo

            pcoFinLan(__PROCESS, .f., .f., .t.)
            pcoFreeBlq(__PROCESS)
         end transaction
      endIf
   endIf

   fwRestArea(aArea)
return (.t.)


/*/{Protheus.doc} processZ05
Gravação na tabela Z05 o parcelamento
@type function
@version  1.0
@author william.campana
@since 13/07/2023
/*/
static function processZ05()

   // valida se existe na tabela Z05 e exclui
   dbSelectArea("Z05")
   Z05->(dbSetOrder(1))
   if (Z05->(msSeek(_cFindZ05)))
      recLock("Z05", .f.)
         Z05->(dbDelete())
      Z05->(msUnlock())
   endIf

   // faz a inclusão na Z05
   recLock("Z05", .t.)
      Z05->Z05_FILIAL  := SE2->E2_FILIAL
      Z05->Z05_PREFIXO := SE2->E2_PREFIXO
      Z05->Z05_NUM     := SE2->E2_NUM
      Z05->Z05_NUMPAR  := SE2->E2_NUMPAR
      Z05->Z05_TIPO    := SE2->E2_TIPO
      Z05->Z05_FORNEC  := SE2->E2_FORNECE
      Z05->Z05_LOJA    := SE2->E2_LOJA
      Z05->Z05_DTVCTO  := SE2->E2_VENCREA
      Z05->Z05_VLPARC  := SE2->E2_VALOR
   Z05->(msUnlock())

return
