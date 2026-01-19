#INCLUDE "TOTVS.CH"

User Function XMLENV02()
Local cString := PARAMIXB

	MemoWrite( "\Temp\XMLENV02.XML", cString )	

Return cString

