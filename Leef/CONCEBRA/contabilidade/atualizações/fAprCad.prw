#INCLUDE "rwmake.ch"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fAprCad  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/12/18	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Rotina de cadastro dos Aprovadores x Usuario de Inclusao    ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function fAprCad


	Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
	Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
	local gwUsrCAp := alltrim(GetMv("MV_XUSCAP",,"")) 
	
	Private cString := "ZZ9"

	if alltrim(RetCodUsr()) <> (gwUsrCAp)
		Aviso("Sem Permissao","Usuario sem permissao para acessar a rotina",{"Fechar"},1)
		return
	endif


	dbSelectArea("ZZ9")
	dbSetOrder(1)

	AxCadastro(cString,"Aprovadores Lançamento Manual",cVldExc,cVldAlt)

Return
