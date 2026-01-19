//{IX} ================================================================================
//{IX} 000008 = User Function CN120CMP()
//{IX} ================================================================================
#Include 'Protheus.ch'
///*
//Inclui campos no F3 da pesquisa de contratos da Medição..
//*/
User Function CN120CMP()
   Local aArea  := GetArea()
   Local aCab  := PARAMIXB[1]
   Local aCpo  := PARAMIXB[2]
   Local aAddCpo := {}
   Local _xi
   //Validações do Usuário
   aADD(aAddCpo,"CN9_FILIAL" )
   aADD(aAddCpo,"CN9_MNOME" )
   DbSelectArea("SX3")
   DbSetOrder(2)
   For _xi := 1 to Len(aAddCpo)
      MsSeek(aAddCpo[_xi])
      aADD(aCab,x3Titulo())
      aADD(aCpo,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_CONTEXT,SX3->X3_PICTURE})
   next
   RestArea(aArea)
Return {aCab,aCpo}
