#include 'protheus.ch' 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³NOVO2     ºAutor  ³Microsiga           º Data ³  01/13/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function MA651FIL()

Local cRet		:= ParamIXB[ 1 ]
Local cPerg		:= 'MA651FIL'
Local aDados	:= {{ "Da UGB:"				, "", "", "mv_ch1", "C", 1, 0, 0, "G", ""			, "mv_par01", ""				, "", "", "", "", ""				, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", ""	, "" }, ;
					{ "Até a UGB:"			, "", "", "mv_ch2", "C", 1, 0, 0, "G", ""			, "mv_par02", ""				, "", "", "", "", ""				, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", ""	, "" }, ;
					{ "Incluido Por:"		, "", "", "mv_ch3", "C",30, 0, 0, "G", ""			, "mv_par03", ""				, "", "", "", "", ""				, "", "", "", "", ""			, "", "", "", "", ""			, "", "", "", "", "", "", "", "", "USR"	, "" }}

//koliveira 27/01/2018 - comentada a função AjustaSx1 pois era desnecessário no protheus12
//AjustaSx1( cPerg, aDados ) 

If Pergunte(cPerg, .t.)
	If !Empty(MV_PAR03)
		cRet += ' .and. C2_UGB >= "' + mv_par01 + '" .and. C2_UGB <= "' + mv_par02 + '" .and. Alltrim(FWLeUserlg("C2_USERLGI"))= Alltrim(UsrRetName(MV_PAR03)) '
	Else
		cRet += ' .and. C2_UGB >= "' + mv_par01 + '" .and. C2_UGB <= "' + mv_par02 + '"
	EndIf
EndIf

Return( cRet )  
