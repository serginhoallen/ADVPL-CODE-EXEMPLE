#INCLUDE "PROTHEUS.CH"                                          

/*
----------Leef - Douglas - CH62838 | MV_DBLQMOV | 18/10/2022
*/

User Function UDBLQMOV()                                      

	Local oDlgDtFin
	Local oTBut1
	Local oTBut2
	Local oGet1
	Local cGet1    := GetMv("MV_DBLQMOV")
	Local cOpt     := 0
//	Local cUserLog := RetCodUsr()
//	Local cUserAlt := SuperGetMv("MV_USRDFIN",.F.,"000000/000303/000304/000464") // Usuários que podem acessar a rotina
	Local oFont    := TFont():New('Courier new',,22,,.T.)

//	If cUserLog $ cUserAlt

		DEFINE MSDIALOG oDlgDtFin TITLE "Alterar MV_DBLQMOV" FROM 000, 000  TO 180, 200 COLORS 0, 16777215 PIXEL
	
			oGet1 := TGet():New( 015, 010, {|u| If( Pcount() > 0, cGet1 := u, cGet1 )}, oDlgDtFin, 070, 018, "@!",{|| !Empty(cGet1) }, 5,, oFont,.F.,,.T.,,.F.,{||.T.},.F.,.F.,{||},.F.,.F.,,"cGet1",,,,,.T.,.F., "Data Financeiro" ,1,,2,)
	
			oTBut1 := TButton():Create( oDlgDtFin,066,010, "  OK  ", {|| cOpt:=1, oDlgDtFin:End() },30,12,,,,.T.,,,,,,)
			oTBut2 := TButton():Create( oDlgDtFin,066,050,"Cancela", {|| oDlgDtFin:End() },30,12,,,,.T.,,,,,,)
	
		ACTIVATE MSDIALOG oDlgDtFin CENTERED
	
		If cOpt == 1
			PutMv("MV_DBLQMOV",cGet1)
		EndIf

//	Else
//		MsgAlert("Usuário não habilitado para alterar o parâmetro MV_ULMES !!")
//	EndIf
	
Return
