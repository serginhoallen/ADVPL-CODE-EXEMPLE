#INCLUDE "PROTHEUS.CH"

//para executar U_CRIATB() para criação da tabela no banco
User Function CRIATB()
   Local aTabc  :={"SZ2"}  //Exemplo de como usar {"ZZQ","ZZR"}
   Local ll     := 1
   For ll:=1 to len(aTabc)
      CHKFILE (aTabc[ll])
      DbSelectArea(aTabc[ll])
      DbGotop()
      Alert("Tabela " + aTabc[ll]+ "ok!")
   Next Local
Return
