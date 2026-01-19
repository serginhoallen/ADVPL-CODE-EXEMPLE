#Include "Protheus.ch"
#Include "TopConn.ch"
#include "tbiconn.ch"
#include 'Totvs.ch'
#include "rwmake.ch"

User Function changecodalc()

	Local cQuery := " "
	Local nErro := 0

//	cQuery := " "
//	cQuery := " UPDATE SY1020 "
//	cQuery += " SET Y1_USER = CASE Y1_USER "
//	//cQuery += " WHEN '000000' THEN '000000' "
//	//cQuery += " WHEN '000001' THEN '000001' "
//	//cQuery += " WHEN '000011' THEN '000296' "
//	//cQuery += " WHEN '000015' THEN '000327' "
//	//cQuery += " WHEN '000026' THEN '000082' "
//	//cQuery += " WHEN '000057' THEN '000328' "
//	//cQuery += " WHEN '000071' THEN '000076' "
//	//cQuery += " WHEN '000140' THEN '000081' "
//	//cQuery += " WHEN '000175' THEN '000093' "
//	//cQuery += " WHEN '000244' THEN '000073' "
//	//cQuery += " WHEN '000271' THEN '000061' "
//	//cQuery += " WHEN '000280' THEN '000059' "
//	//cQuery += " WHEN '000312' THEN '000079' "
//	//cQuery += " WHEN '000409' THEN '000228' "
//	//cQuery += " WHEN '000410' THEN '000229' "
//	cQuery += " WHEN '000086' THEN '000332' "
//	cQuery += " WHEN '000088' THEN '000333' "
//	cQuery += " WHEN '000392' THEN '000207' "
//	cQuery += " WHEN '000406' THEN '000219' "
//	cQuery += " WHEN '000423' THEN '000265' "
//	cQuery += " WHEN '000428' THEN '000293' "
//	cQuery += " WHEN '000442' THEN '000325' "
//	cQuery += " 	    ELSE Y1_USER "
//	cQuery += "     END "
//	//cQuery += "     WHERE Y1_USER IN ('000000','000001','000011','000015','000026','000057','000071','000140','000175','000244','000271','000280','000312','000409','000410') "
//	cQuery += "     WHERE Y1_USER IN ('000086','000088','000392','000406','000423','000428','000442') "
//	nErro  := Tcsqlexec(cQuery)
//	if nErro <> 0
//		msginfo(TcSqlError())
//	endif
//	if nErro == 0
//		fwalertsuccess("Ajustado o codigo dos usuarios da SY1020","Sucesso")
//	EndIf
//	cQuery := " "
//	cQuery := " UPDATE SAL020 " + CRLF
//	cQuery += " SET AL_USER = CASE AL_USER " + CRLF
//	//cQuery += "     WHEN '000011' THEN '000296' " + CRLF
//	//cQuery += "     WHEN '000042' THEN '000186' " + CRLF
//	//cQuery += "     WHEN '000083' THEN '000308' " + CRLF
//	//cQuery += "     WHEN '000106' THEN '000084' " + CRLF
//	//cQuery += "     WHEN '000107' THEN '000232' " + CRLF
//	//cQuery += "     WHEN '000117' THEN '000087' " + CRLF
//	//cQuery += "     WHEN '000127' THEN '000309' " + CRLF
//	//cQuery += "     WHEN '000154' THEN '000310' " + CRLF
//	//cQuery += "     WHEN '000164' THEN '000305' " + CRLF
//	//cQuery += "     WHEN '000167' THEN '000208' " + CRLF
//	//cQuery += "     WHEN '000183' THEN '000063' " + CRLF
//	//cQuery += "     WHEN '000197' THEN '000196' " + CRLF
//	//cQuery += "     WHEN '000219' THEN '000131' " + CRLF
//	//cQuery += "     WHEN '000233' THEN '000175' " + CRLF
//	//cQuery += "     WHEN '000239' THEN '000314' " + CRLF
//	//cQuery += "     WHEN '000252' THEN '000126' " + CRLF
//	//cQuery += "     WHEN '000254' THEN '000075' " + CRLF
//	//cQuery += "     WHEN '000256' THEN '000142' " + CRLF
//	//cQuery += "     WHEN '000267' THEN '000153' " + CRLF
//	//cQuery += "     WHEN '000271' THEN '000061' " + CRLF
//	//cQuery += "     WHEN '000309' THEN '000202' " + CRLF
//	//cQuery += "     WHEN '000321' THEN '000108' " + CRLF
//	//cQuery += "     WHEN '000324' THEN '000122' " + CRLF
//	//cQuery += "     WHEN '000328' THEN '000304' " + CRLF
//	//cQuery += "     WHEN '000336' THEN '000203' " + CRLF
//	//cQuery += "     WHEN '000349' THEN '000160' " + CRLF
//	//cQuery += "     WHEN '000367' THEN '000198' " + CRLF
//	//cQuery += "     WHEN '000369' THEN '000197' " + CRLF
//	//cQuery += "     WHEN '000374' THEN '000221' " + CRLF
//	//cQuery += "     WHEN '000379' THEN '000178' " + CRLF
//	//cQuery += "     WHEN '000392' THEN '000207' " + CRLF
//	//cQuery += "     WHEN '000405' THEN '000220' " + CRLF
//	//cQuery += "     WHEN '000406' THEN '000219' " + CRLF
//	//cQuery += "     WHEN '000413' THEN '000239' " + CRLF
//	//cQuery += " 	WHEN '000016' THEN '000337' " + CRLF
//	//cQuery += "     WHEN '000037' THEN '000336' " + CRLF
//	//cQuery += "     WHEN '000079' THEN '000335' " + CRLF
//	//cQuery += "     WHEN '000086' THEN '000334' " + CRLF
//	//cQuery += "     WHEN '000088' THEN '000333' " + CRLF
//	//cQuery += "     WHEN '000128' THEN '000332' " + CRLF
//	//cQuery += "     WHEN '000139' THEN '000331' " + CRLF
//	//cQuery += "     WHEN '000196' THEN '000330' " + CRLF
//	//cQuery += "     WHEN '000333' THEN '000329' " + CRLF
//	cQuery += " WHEN '000086' THEN '000332' "
//	cQuery += " WHEN '000088' THEN '000333' "
//	cQuery += " WHEN '000392' THEN '000207' "
//	cQuery += " WHEN '000406' THEN '000219' "
//	cQuery += " WHEN '000423' THEN '000265' "
//	cQuery += " WHEN '000428' THEN '000293' "
//	cQuery += " WHEN '000442' THEN '000325' "
//	cQuery += "     ELSE AL_USER " + CRLF
//	cQuery += " END " + CRLF
//	cQuery += " WHERE AL_USER IN ( " + CRLF
//	//cQuery += "     '000011', '000042', '000083', '000106', '000107', '000117', '000127', '000154', '000164', '000167',  " + CRLF
//	//cQuery += "     '000183', '000197', '000219', '000233', '000239', '000252', '000254', '000256', '000267', '000271', " + CRLF
//	//cQuery += "     '000309', '000321', '000324', '000328', '000336', '000349', '000367', '000369', '000374', '000379', " + CRLF
//	//cQuery += "     '000392', '000405', '000406', '000413','000333 ','000196 ','000139 ','000128 ','000088 ','000086 ', " + CRLF
//	//cQuery += " 	'000079 ','000037 ','000016 ' " + CRLF
//	cQuery += " 	'000086','000088','000392','000406','000423','000428','000442' " + CRLF
//	cQuery += " ) " + CRLF
//	nErro := Tcsqlexec(cQuery)
//	if nErro <> 0
//		msginfo(TcSqlError())
//	endif
//	if nErro == 0
//		fwalertsuccess("Ajustado o codigo dos usuarios da SAL020","Sucesso")
//	EndIf
//	cQuery := " "
//	cQuery := " UPDATE SAK020 " + CRLF
//	cQuery += " SET AK_USER = CASE AK_USER " + CRLF
//	//cQuery += "     WHEN '000011' THEN '000296' " + CRLF
//	//cQuery += "     WHEN '000042' THEN '000186' " + CRLF
//	//cQuery += "     WHEN '000083' THEN '000308' " + CRLF
//	//cQuery += "     WHEN '000106' THEN '000084' " + CRLF
//	//cQuery += "     WHEN '000107' THEN '000232' " + CRLF
//	//cQuery += "     WHEN '000115' THEN '000307' " + CRLF
//	//cQuery += "     WHEN '000117' THEN '000087' " + CRLF
//	//cQuery += "     WHEN '000127' THEN '000309' " + CRLF
//	//cQuery += "     WHEN '000132' THEN '000300' " + CRLF
//	//cQuery += "     WHEN '000154' THEN '000310' " + CRLF
//	//cQuery += "     WHEN '000164' THEN '000305' " + CRLF
//	//cQuery += "     WHEN '000167' THEN '000208' " + CRLF
//	//cQuery += "     WHEN '000183' THEN '000063' " + CRLF
//	//cQuery += "     WHEN '000197' THEN '000196' " + CRLF
//	//cQuery += "     WHEN '000219' THEN '000131' " + CRLF
//	//cQuery += "     WHEN '000233' THEN '000175' " + CRLF
//	//cQuery += "     WHEN '000239' THEN '000314' " + CRLF
//	//cQuery += "     WHEN '000252' THEN '000126' " + CRLF
//	//cQuery += "     WHEN '000254' THEN '000075' " + CRLF
//	//cQuery += "     WHEN '000256' THEN '000142' " + CRLF
//	//cQuery += "     WHEN '000267' THEN '000153' " + CRLF
//	//cQuery += "     WHEN '000271' THEN '000061' " + CRLF
//	//cQuery += "     WHEN '000285' THEN '000039' " + CRLF
//	//cQuery += "     WHEN '000290' THEN '000024' " + CRLF
//	//cQuery += "     WHEN '000309' THEN '000202' " + CRLF
//	//cQuery += "     WHEN '000321' THEN '000108' " + CRLF
//	//cQuery += "     WHEN '000324' THEN '000122' " + CRLF
//	//cQuery += "     WHEN '000328' THEN '000304' " + CRLF
//	//cQuery += "     WHEN '000336' THEN '000203' " + CRLF
//	//cQuery += "     WHEN '000346' THEN '000306' " + CRLF
//	//cQuery += "     WHEN '000349' THEN '000160' " + CRLF
//	//cQuery += "     WHEN '000354' THEN '000301' " + CRLF
//	//cQuery += "     WHEN '000367' THEN '000198' " + CRLF
//	//cQuery += "     WHEN '000369' THEN '000197' " + CRLF
//	//cQuery += "     WHEN '000374' THEN '000221' " + CRLF
//	//cQuery += "     WHEN '000379' THEN '000178' " + CRLF
//	//cQuery += "     WHEN '000405' THEN '000220' " + CRLF
//	//cQuery += "     WHEN '000413' THEN '000239' " + CRLF
//	//cQuery += "   	WHEN '000005' THEN '000338' " + CRLF
//	//cQuery += "     WHEN '000116' THEN '000339' " + CRLF
//	//cQuery += "     WHEN '000063' THEN '000340' " + CRLF
//	//cQuery += "     WHEN '000068' THEN '000341' " + CRLF
//	//cQuery += "     WHEN '000079' THEN '000331' " + CRLF
//	//cQuery += "     WHEN '000081' THEN '000342' " + CRLF
//	//cQuery += "     WHEN '000118' THEN '000343' " + CRLF
//	//cQuery += "     WHEN '000123' THEN '000344' " + CRLF
//	//cQuery += "     WHEN '000128' THEN '000334' " + CRLF
//	//cQuery += "     WHEN '000130' THEN '000345' " + CRLF
//	//cQuery += "     WHEN '000139' THEN '000335' " + CRLF
//	//cQuery += "     WHEN '000147' THEN '000346' " + CRLF
//	//cQuery += "     WHEN '000148' THEN '000347' " + CRLF
//	//cQuery += "     WHEN '000149' THEN '000348' " + CRLF
//	//cQuery += "     WHEN '000156' THEN '000349' " + CRLF
//	//cQuery += "     WHEN '000184' THEN '000350' " + CRLF
//	//cQuery += "     WHEN '000196' THEN '000336' " + CRLF
//	//cQuery += "     WHEN '000217' THEN '000351' " + CRLF
//	//cQuery += "     WHEN '000016' THEN '000329' " + CRLF
//	//cQuery += "     WHEN '000017' THEN '000352' " + CRLF
//	//cQuery += "     WHEN '000037' THEN '000330' " + CRLF
//	//cQuery += "     WHEN '000038' THEN '000353' " + CRLF
//	//cQuery += "     WHEN '000039' THEN '000354' " + CRLF
//	//cQuery += "     WHEN '000040' THEN '000355' " + CRLF
//	//cQuery += "     WHEN '000041' THEN '000356' " + CRLF
//	//cQuery += "     WHEN '000089' THEN '000357' " + CRLF
//	//cQuery += "     WHEN '000090' THEN '000358' " + CRLF
//	//cQuery += "     WHEN '000091' THEN '000359' " + CRLF
//	//cQuery += "     WHEN '000333' THEN '000337' " + CRLF
//	//cQuery += "     WHEN '000397' THEN '000360' " + CRLF
//	cQuery += " WHEN '000086' THEN '000332' "
//	cQuery += " WHEN '000088' THEN '000333' "
//	cQuery += " WHEN '000392' THEN '000207' "
//	cQuery += " WHEN '000406' THEN '000219' "
//	cQuery += " WHEN '000423' THEN '000265' "
//	cQuery += " WHEN '000428' THEN '000293' "
//	cQuery += " WHEN '000442' THEN '000325' "
//	cQuery += " 	ELSE AK_USER " + CRLF
//	cQuery += " END " + CRLF
//	cQuery += " WHERE AK_USER IN ( " + CRLF
////	cQuery += "     '000011', '000042', '000083', '000106', '000107', '000115', '000117', '000127', '000132', " + CRLF
////	cQuery += "     '000154', '000164', '000167', '000183', '000197', '000219', '000233', '000239', '000252', " + CRLF
////	cQuery += "     '000254', '000256', '000267', '000271', '000285', '000290', '000309', '000321', '000324', " + CRLF
////	cQuery += "     '000328', '000336', '000346', '000349', '000354', '000367', '000369', '000374', '000379', " + CRLF
////	cQuery += "     '000405', '000413', '000005', '000116', '000063', '000068', '000079', '000081', '000118',  " + CRLF
////	cQuery += " 	'000123', '000128', '000130', '000139', '000147', '000148', '000149', '000156', '000184',  " + CRLF
////	cQuery += " 	'000196', '000217', '000016', '000017', '000037', '000038', '000039', '000040', '000041', " + CRLF
////	cQuery += " 	'000089', '000090', '000091', '000333', '000397' " + CRLF
//	cQuery += " 	'000086','000088','000392','000406','000423','000428','000442' " + CRLF
//	cQuery += " ) " + CRLF
//	nErro := Tcsqlexec(cQuery)
//	if nErro <> 0
//		msginfo(TcSqlError())
//	endif
//
//	if nErro == 0
//		fwalertsuccess("Ajustado o codigo dos usuarios da SAK020","Sucesso")
//	EndIf

	cQuery := "  " + CRLF
	cQuery := "    UPDATE SCR020 " + CRLF
	cQuery += "SET CR_USER = CASE CR_USER " + CRLF
	cQuery += "    WHEN '000011' THEN '000296' " + CRLF
	cQuery += "    WHEN '000042' THEN '000186' " + CRLF
	cQuery += "    WHEN '000083' THEN '000308' " + CRLF
	cQuery += "    WHEN '000106' THEN '000084' " + CRLF
	cQuery += "    WHEN '000107' THEN '000232' " + CRLF
	cQuery += "    WHEN '000115' THEN '000307' " + CRLF
	cQuery += "    WHEN '000117' THEN '000087' " + CRLF
	cQuery += "    WHEN '000127' THEN '000309' " + CRLF
	cQuery += "    WHEN '000132' THEN '000300' " + CRLF
	cQuery += "    WHEN '000154' THEN '000310' " + CRLF
	cQuery += "    WHEN '000164' THEN '000305' " + CRLF
	cQuery += "    WHEN '000167' THEN '000208' " + CRLF
	cQuery += "    WHEN '000183' THEN '000063' " + CRLF
	cQuery += "    WHEN '000197' THEN '000196' " + CRLF
	cQuery += "    WHEN '000219' THEN '000131' " + CRLF
	cQuery += "    WHEN '000233' THEN '000175' " + CRLF
	cQuery += "    WHEN '000239' THEN '000314' " + CRLF
	cQuery += "    WHEN '000252' THEN '000126' " + CRLF
	cQuery += "    WHEN '000254' THEN '000075' " + CRLF
	cQuery += "    WHEN '000256' THEN '000142' " + CRLF
	cQuery += "    WHEN '000267' THEN '000153' " + CRLF
	cQuery += "    WHEN '000271' THEN '000061' " + CRLF
	cQuery += "    WHEN '000285' THEN '000039' " + CRLF
	cQuery += "    WHEN '000290' THEN '000024' " + CRLF
	cQuery += "    WHEN '000309' THEN '000202' " + CRLF
	cQuery += "    WHEN '000321' THEN '000108' " + CRLF
	cQuery += "    WHEN '000324' THEN '000122' " + CRLF
	cQuery += "    WHEN '000336' THEN '000203' " + CRLF
	cQuery += "    WHEN '000349' THEN '000160' " + CRLF
	cQuery += "    WHEN '000354' THEN '000301' " + CRLF
	cQuery += "    WHEN '000367' THEN '000198' " + CRLF
	cQuery += "    WHEN '000369' THEN '000197' " + CRLF
	cQuery += "    WHEN '000374' THEN '000221' " + CRLF
	cQuery += "    WHEN '000379' THEN '000178' " + CRLF
	cQuery += "    WHEN '000392' THEN '000207' " + CRLF
	cQuery += "    WHEN '000405' THEN '000220' " + CRLF
	cQuery += "    WHEN '000406' THEN '000219' " + CRLF
	cQuery += "    WHEN '000413' THEN '000239' " + CRLF
	cQuery += "    WHEN '000005' THEN '000338' " + CRLF
	cQuery += "    WHEN '000016' THEN '000329' " + CRLF
	cQuery += "    WHEN '000017' THEN '000352' " + CRLF
	cQuery += "    WHEN '000037' THEN '000330' " + CRLF
	cQuery += "    WHEN '000038' THEN '000353' " + CRLF
	cQuery += "    WHEN '000039' THEN '000354' " + CRLF
	cQuery += "    WHEN '000040' THEN '000355' " + CRLF
	cQuery += "    WHEN '000041' THEN '000356' " + CRLF
	cQuery += "    WHEN '000063' THEN '000340' " + CRLF
	cQuery += "    WHEN '000079' THEN '000331' " + CRLF
	cQuery += "    WHEN '000081' THEN '000342' " + CRLF
	cQuery += "    WHEN '000086' THEN '000332' " + CRLF
	cQuery += "    WHEN '000088' THEN '000333' " + CRLF
	cQuery += "    WHEN '000089' THEN '000357' " + CRLF
	cQuery += "    WHEN '000090' THEN '000358' " + CRLF
	cQuery += "    WHEN '000091' THEN '000359' " + CRLF
	cQuery += "    WHEN '000116' THEN '000339' " + CRLF
	cQuery += "    WHEN '000118' THEN '000343' " + CRLF
	cQuery += "    WHEN '000123' THEN '000344' " + CRLF
	cQuery += "    WHEN '000139' THEN '000335' " + CRLF
	cQuery += "    WHEN '000148' THEN '000347' " + CRLF
	cQuery += "    WHEN '000149' THEN '000348' " + CRLF
	cQuery += "    WHEN '000128' THEN '000334' " + CRLF
	cQuery += "    WHEN '000130' THEN '000345' " + CRLF
	cQuery += "    WHEN '000184' THEN '000350' " + CRLF
	cQuery += "    WHEN '000196' THEN '000336' " + CRLF
	cQuery += "    WHEN '000217' THEN '000351' " + CRLF
	cQuery += "    WHEN '000397' THEN '000360' " + CRLF
	cQuery += "    WHEN '000333' THEN '000337' " + CRLF
	cQuery += " WHEN '000086' THEN '000332' "
	cQuery += " WHEN '000088' THEN '000333' "
	cQuery += " WHEN '000392' THEN '000207' "
	cQuery += " WHEN '000406' THEN '000219' "
	cQuery += " WHEN '000423' THEN '000265' "
	cQuery += " WHEN '000428' THEN '000293' "
	cQuery += " WHEN '000442' THEN '000325' "
	cQuery += "    ELSE CR_USER " + CRLF
	cQuery += "END " + CRLF
	cQuery += "WHERE CR_USER IN ( " + CRLF
	cQuery += "    '000011', '000042', '000083', '000106', '000107', '000115', '000117', '000127', '000132', " + CRLF
	cQuery += "    '000154', '000164', '000167', '000183', '000197', '000219', '000233', '000239', '000252', " + CRLF
	cQuery += "    '000254', '000256', '000267', '000271', '000285', '000290', '000309', '000321', '000324', " + CRLF
	cQuery += "    '000336', '000349', '000354', '000367', '000369', '000374', '000379', '000392', '000405', " + CRLF
	cQuery += "    '000406', '000413', '000005', '000016', '000017', '000037', '000038', '000039', '000040',  " + CRLF
	cQuery += "	   '000041', '000063', '000079', '000081', '000086', '000088', '000089', '000090', '000091',  " + CRLF
	cQuery += "	   '000116', '000118', '000123', '000139', '000148', '000149', '000128', '000130', '000184',  " + CRLF
	cQuery += "	   '000196', '000217', '000397', '000333','000086','000088','000392','000406','000423','000428','000442' " + CRLF
	cQuery += ") " + CRLF
	//cQuery += " AND CR_EMISSAO >= '20250101' " + CRLF
	//cQuery += " AND CR_EMISSAO >= '20220101' " + CRLF
	cQuery += " AND CR_EMISSAO <= '20221231' " + CRLF
	nErro := Tcsqlexec(cQuery)
	if nErro <> 0
		msginfo(TcSqlError())
	endif

	if nErro == 0
		fwalertsuccess("Ajustado o codigo dos usuarios da SCR020","Sucesso")
	EndIf


	//cQuery := " "
	//cQuery := "	UPDATE DBM020 " + CRLF
	//cQuery += "	SET DBM_USER = CASE DBM_USER " + CRLF
	//cQuery += "	WHEN '000011' THEN '000296' " + CRLF
	//cQuery += "	WHEN '000042' THEN '000186' " + CRLF
	//cQuery += "	WHEN '000083' THEN '000308' " + CRLF
	//cQuery += "	WHEN '000106' THEN '000084' " + CRLF
	//cQuery += "	WHEN '000107' THEN '000232' " + CRLF
	//cQuery += "	WHEN '000115' THEN '000307' " + CRLF
	//cQuery += "	WHEN '000117' THEN '000087' " + CRLF
	//cQuery += "	WHEN '000127' THEN '000309' " + CRLF
	//cQuery += "	WHEN '000132' THEN '000300' " + CRLF
	//cQuery += "	WHEN '000154' THEN '000310' " + CRLF
	//cQuery += "	WHEN '000164' THEN '000305' " + CRLF
	//cQuery += "	WHEN '000167' THEN '000208' " + CRLF
	//cQuery += "	WHEN '000183' THEN '000063' " + CRLF
	//cQuery += "	WHEN '000197' THEN '000196' " + CRLF
	//cQuery += "	WHEN '000219' THEN '000131' " + CRLF
	//cQuery += "	WHEN '000233' THEN '000175' " + CRLF
	//cQuery += "	WHEN '000239' THEN '000314' " + CRLF
	//cQuery += "	WHEN '000252' THEN '000126' " + CRLF
	//cQuery += "	WHEN '000254' THEN '000075' " + CRLF
	//cQuery += "	WHEN '000256' THEN '000142' " + CRLF
	//cQuery += "	WHEN '000267' THEN '000153' " + CRLF
	//cQuery += "	WHEN '000271' THEN '000061' " + CRLF
	//cQuery += "	WHEN '000285' THEN '000039' " + CRLF
	//cQuery += "	WHEN '000290' THEN '000024' " + CRLF
	//cQuery += "	WHEN '000309' THEN '000202' " + CRLF
	//cQuery += "	WHEN '000321' THEN '000108' " + CRLF
	//cQuery += "	WHEN '000324' THEN '000122' " + CRLF
	//cQuery += "	WHEN '000328' THEN '000304' " + CRLF
	//cQuery += "	WHEN '000336' THEN '000203' " + CRLF
	//cQuery += "	WHEN '000349' THEN '000160' " + CRLF
	//cQuery += "	WHEN '000354' THEN '000301' " + CRLF
	//cQuery += "	WHEN '000367' THEN '000198' " + CRLF
	//cQuery += "	WHEN '000369' THEN '000197' " + CRLF
	//cQuery += "	WHEN '000374' THEN '000221' " + CRLF
	//cQuery += "	WHEN '000379' THEN '000178' " + CRLF
	//cQuery += "	WHEN '000392' THEN '000207' " + CRLF
	//cQuery += "	WHEN '000405' THEN '000220' " + CRLF
	//cQuery += "	WHEN '000406' THEN '000219' " + CRLF
	//cQuery += "	WHEN '000413' THEN '000239' " + CRLF
	//cQuery += "	WHEN '000005' THEN '000338' " + CRLF
	//cQuery += "	WHEN '000016' THEN '000329' " + CRLF
	//cQuery += "	WHEN '000037' THEN '000330' " + CRLF
	//cQuery += "	WHEN '000038' THEN '000353' " + CRLF
	//cQuery += "	WHEN '000039' THEN '000354' " + CRLF
	//cQuery += "	WHEN '000040' THEN '000355' " + CRLF
	//cQuery += "	WHEN '000041' THEN '000356' " + CRLF
	//cQuery += "	WHEN '000063' THEN '000340' " + CRLF
	//cQuery += "	WHEN '000079' THEN '000331' " + CRLF
	//cQuery += "	WHEN '000081' THEN '000342' " + CRLF
	//cQuery += "	WHEN '000086' THEN '000332' " + CRLF
	//cQuery += "	WHEN '000088' THEN '000333' " + CRLF
	//cQuery += "	WHEN '000089' THEN '000357' " + CRLF
	//cQuery += "	WHEN '000090' THEN '000358' " + CRLF
	//cQuery += "	WHEN '000091' THEN '000359' " + CRLF
	//cQuery += "	WHEN '000116' THEN '000339' " + CRLF
	//cQuery += "	WHEN '000118' THEN '000343' " + CRLF
	//cQuery += "	WHEN '000123' THEN '000344' " + CRLF
	//cQuery += "	WHEN '000128' THEN '000334' " + CRLF
	//cQuery += "	WHEN '000130' THEN '000345' " + CRLF
	//cQuery += "	WHEN '000139' THEN '000335' " + CRLF
	//cQuery += "	WHEN '000148' THEN '000347' " + CRLF
	//cQuery += "	WHEN '000149' THEN '000348' " + CRLF
	//cQuery += "	WHEN '000184' THEN '000350' " + CRLF
	//cQuery += "	WHEN '000196' THEN '000336' " + CRLF
	//cQuery += "	WHEN '000217' THEN '000351' " + CRLF
	//cQuery += "	WHEN '000397' THEN '000360' " + CRLF
	//cQuery += "	WHEN '000333' THEN '000337' " + CRLF
	//cQuery += " WHEN '000086' THEN '000332' "
	//cQuery += " WHEN '000088' THEN '000333' "
	//cQuery += " WHEN '000392' THEN '000207' "
	//cQuery += " WHEN '000406' THEN '000219' "
	//cQuery += " WHEN '000423' THEN '000265' "
	//cQuery += " WHEN '000428' THEN '000293' "
	//cQuery += " WHEN '000442' THEN '000325' "
	//cQuery += "ELSE DBM_USER " + CRLF
	//cQuery += "END " + CRLF
	//cQuery += "WHERE DBM_USER IN ( " + CRLF
	////cQuery += "'000011', '000042', '000083', '000106', '000107', '000115', '000117', '000127', '000132', " + CRLF
	////cQuery += "'000154', '000164', '000167', '000183', '000197', '000219', '000233', '000239', '000252', " + CRLF
	////cQuery += "'000254', '000256', '000267', '000271', '000285', '000290', '000309', '000321', '000324', " + CRLF
	////cQuery += "'000328', '000336', '000349', '000354', '000367', '000369', '000374', '000379', '000392', " + CRLF
	////cQuery += "'000405', '000406', '000413', '000005', '000016', '000037', '000038', '000039', '000040', " + CRLF
	////cQuery += "'000041', '000063', '000079', '000081', '000086', '000088', '000089', '000090', '000091', " + CRLF
	////cQuery += "'000116', '000118', '000123', '000128', '000130', '000139', '000148', '000149', '000184', " + CRLF
	////cQuery += "'000196', '000217', '000397', '000333' " + CRLF
	//cQuery += "'000086','000088','000392','000406','000423','000428','000442' " + CRLF
	//cQuery += ") " + CRLF
	//nErro := Tcsqlexec(cQuery)
	//if nErro <> 0
	//	msginfo(TcSqlError())
	//endif
//
	//if nErro == 0
	//	fwalertsuccess("Ajustado o codigo dos usuarios da DBM020","Sucesso")
	//EndIf


	cQuery := ""
	cQuery += "    UPDATE SC1020 " + CRLF
	cQuery += " SET C1_USER = CASE C1_USER " + CRLF
	cQuery += "    WHEN '000010' THEN '000200' " + CRLF
	cQuery += "    WHEN '000011' THEN '000296' " + CRLF
	cQuery += "    WHEN '000012' THEN '000121' " + CRLF
	cQuery += "    WHEN '000014' THEN '000136' " + CRLF
	cQuery += "    WHEN '000026' THEN '000082' " + CRLF
	cQuery += "    WHEN '000032' THEN '000130' " + CRLF
	cQuery += "    WHEN '000036' THEN '000147' " + CRLF
	cQuery += "    WHEN '000042' THEN '000186' " + CRLF
	cQuery += "    WHEN '000071' THEN '000076' " + CRLF
	cQuery += "    WHEN '000107' THEN '000232' " + CRLF
	cQuery += "    WHEN '000121' THEN '000078' " + CRLF
	cQuery += "    WHEN '000125' THEN '000104' " + CRLF
	cQuery += "    WHEN '000126' THEN '000103' " + CRLF
	cQuery += "    WHEN '000131' THEN '000231' " + CRLF
	cQuery += "    WHEN '000140' THEN '000081' " + CRLF
	cQuery += "    WHEN '000142' THEN '000072' " + CRLF
	cQuery += "    WHEN '000168' THEN '000080' " + CRLF
	cQuery += "    WHEN '000171' THEN '000099' " + CRLF
	cQuery += "    WHEN '000175' THEN '000093' " + CRLF
	cQuery += "    WHEN '000177' THEN '000222' " + CRLF
	cQuery += "    WHEN '000178' THEN '000132' " + CRLF
	cQuery += "    WHEN '000181' THEN '000030' " + CRLF
	cQuery += "    WHEN '000228' THEN '000015' " + CRLF
	cQuery += "    WHEN '000254' THEN '000075' " + CRLF
	cQuery += "    WHEN '000257' THEN '000120' " + CRLF
	cQuery += "    WHEN '000263' THEN '000102' " + CRLF
	cQuery += "    WHEN '000269' THEN '000062' " + CRLF
	cQuery += "    WHEN '000277' THEN '000101' " + CRLF
	cQuery += "    WHEN '000291' THEN '000162' " + CRLF
	cQuery += "    WHEN '000299' THEN '000067' " + CRLF
	cQuery += "    WHEN '000303' THEN '000291' " + CRLF
	cQuery += "    WHEN '000304' THEN '000074' " + CRLF
	cQuery += "    WHEN '000305' THEN '000152' " + CRLF
	cQuery += "    WHEN '000306' THEN '000115' " + CRLF
	cQuery += "    WHEN '000307' THEN '000077' " + CRLF
	cQuery += "    WHEN '000312' THEN '000079' " + CRLF
	cQuery += "    WHEN '000329' THEN '000135' " + CRLF
	cQuery += "    WHEN '000330' THEN '000174' " + CRLF
	cQuery += "    WHEN '000344' THEN '000150' " + CRLF
	cQuery += "    WHEN '000345' THEN '000154' " + CRLF
	cQuery += "    WHEN '000362' THEN '000169' " + CRLF
	cQuery += "    WHEN '000380' THEN '000179' " + CRLF
	cQuery += "    WHEN '000034' THEN '000361' " + CRLF
	cQuery += "    WHEN '000043' THEN '000362' " + CRLF
	cQuery += "    WHEN '000045' THEN '000363' " + CRLF
	cQuery += "    WHEN '000047' THEN '000364' " + CRLF
	cQuery += "    WHEN '000051' THEN '000365' " + CRLF
	cQuery += "    WHEN '000054' THEN '000366' " + CRLF
	cQuery += "    WHEN '000069' THEN '000367' " + CRLF
	cQuery += "    WHEN '000089' THEN '000357' " + CRLF
	cQuery += "    WHEN '000108' THEN '000368' " + CRLF
	cQuery += "    WHEN '000109' THEN '000369' " + CRLF
	cQuery += "    WHEN '000113' THEN '000370' " + CRLF
	cQuery += "    WHEN '000120' THEN '000371' " + CRLF
	cQuery += "    WHEN '000124' THEN '000372' " + CRLF
	cQuery += "    WHEN '000146' THEN '000373' " + CRLF
	cQuery += "    WHEN '000147' THEN '000346' " + CRLF
	cQuery += "    WHEN '000153' THEN '000374' " + CRLF
	cQuery += "    WHEN '000157' THEN '000375' " + CRLF
	cQuery += "    WHEN '000158' THEN '000376' " + CRLF
	cQuery += "    WHEN '000160' THEN '000377' " + CRLF
	cQuery += "    WHEN '000161' THEN '000378' " + CRLF
	cQuery += "    WHEN '000162' THEN '000379' " + CRLF
	cQuery += "    WHEN '000173' THEN '000380' " + CRLF
	cQuery += "    WHEN '000180' THEN '000381' " + CRLF
	cQuery += "    WHEN '000229' THEN '000382' " + CRLF
	cQuery += "    WHEN '000242' THEN '000383' " + CRLF
	cQuery += "    WHEN '000245' THEN '000384' " + CRLF
	cQuery += "    WHEN '000246' THEN '000385' " + CRLF
	cQuery += "    WHEN '000255' THEN '000386' " + CRLF
	cQuery += "    WHEN '000260' THEN '000387' " + CRLF
	cQuery += "    WHEN '000270' THEN '000388' " + CRLF
	cQuery += "    WHEN '000289' THEN '000389' " + CRLF
	cQuery += "    WHEN '000302' THEN '000390' " + CRLF
	cQuery += "    WHEN '000338' THEN '000391' " + CRLF
	cQuery += "    WHEN '000333' THEN '000337' " + CRLF
	cQuery += "    WHEN '000361' THEN '000392' " + CRLF
	cQuery += "    WHEN '000368' THEN '000393' " + CRLF
	cQuery += "    WHEN '000373' THEN '000394' " + CRLF
	cQuery += "    WHEN '000376' THEN '000395' " + CRLF
	cQuery += "    WHEN '000385' THEN '000396' " + CRLF
	cQuery += "    WHEN '000394' THEN '000397' " + CRLF
	cQuery += "    WHEN '000397' THEN '000360' " + CRLF
	cQuery += "    WHEN '000408' THEN '000398' " + CRLF
	cQuery += "    WHEN '000316' THEN '000399' " + CRLF
	cQuery += "    WHEN '000326' THEN '000400' " + CRLF
	cQuery += "    WHEN '000314' THEN '000401' " + CRLF
	cQuery += "    WHEN '000308' THEN '000402' " + CRLF
	cQuery += "    WHEN '000311' THEN '000403' " + CRLF
	cQuery += "    WHEN '000188' THEN '000404' " + CRLF
	cQuery += "    WHEN '000191' THEN '000405' " + CRLF
	cQuery += "    WHEN '000195' THEN '000406' " + CRLF
	cQuery += "    WHEN '000196' THEN '000336' " + CRLF
	cQuery += "    WHEN '000198' THEN '000407' " + CRLF
	cQuery += "    WHEN '000214' THEN '000408' " + CRLF
	cQuery += "    WHEN '000215' THEN '000409' " + CRLF
	cQuery += "    WHEN '000221' THEN '000410' " + CRLF
	cQuery += " WHEN '000086' THEN '000332' "
	cQuery += " WHEN '000088' THEN '000333' "
	cQuery += " WHEN '000392' THEN '000207' "
	cQuery += " WHEN '000406' THEN '000219' "
	cQuery += " WHEN '000423' THEN '000265' "
	cQuery += " WHEN '000428' THEN '000293' "
	cQuery += " WHEN '000442' THEN '000325' "
	cQuery += "    ELSE C1_USER " + CRLF
	cQuery += "END " + CRLF
	cQuery += "WHERE C1_USER IN ( " + CRLF
	cQuery += "    '000010', '000011', '000012', '000014', '000026', '000032', '000036', '000042', '000071', " + CRLF
	cQuery += "    '000107', '000121', '000125', '000126', '000131', '000140', '000142', '000168', '000171', " + CRLF
	cQuery += "    '000175', '000177', '000178', '000181', '000228', '000254', '000257', '000263', '000269', " + CRLF
	cQuery += "    '000277', '000291', '000299', '000303', '000304', '000305', '000306', '000307', '000312', " + CRLF
	cQuery += "    '000329', '000330', '000344', '000345', '000362', '000380', '000034', '000043', '000045',  " + CRLF
	cQuery += "	   '000047', '000051', '000054', '000069', '000089', '000108', '000109', '000113', '000120',  " + CRLF
	cQuery += "	   '000124', '000146', '000147', '000153', '000157', '000158', '000160', '000161', '000162',  " + CRLF
	cQuery += "	   '000173', '000180', '000229', '000242', '000245', '000246', '000255', '000260', '000270',  " + CRLF
	cQuery += "	   '000289', '000302', '000338', '000333', '000361', '000368', '000373', '000376', '000385',  " + CRLF
	cQuery += "	   '000394', '000397', '000408', '000316', '000326', '000314', '000308', '000311', '000188',  " + CRLF
	cQuery += "	   '000191', '000195', '000196', '000198', '000214', '000215', '000221' " + CRLF
	cQuery += ",'000086','000088','000392','000406','000423','000428','000442') " + CRLF
//	cQuery += "AND C1_DATPRF >= '20220101' " + CRLF
	cQuery += "AND C1_DATPRF <= '20221231' " + CRLF
	nErro := Tcsqlexec(cQuery)
	if nErro <> 0
		msginfo(TcSqlError())
	endif

	if nErro == 0
		fwalertsuccess("Ajustado o codigo dos usuarios da SC1020","Sucesso")
	EndIf

	cQuery := " "
	cQuery := "     UPDATE SCS020 " + CRLF
	cQuery += " SET CS_COD = CASE CS_COD " + CRLF
	cQuery += "     WHEN '000042' THEN '000186' " + CRLF
	cQuery += "     WHEN '000083' THEN '000308' " + CRLF
	cQuery += "     WHEN '000011' THEN '000296' " + CRLF
	cQuery += "     WHEN '000106' THEN '000084' " + CRLF
	cQuery += "     WHEN '000107' THEN '000232' " + CRLF
	cQuery += "     WHEN '000117' THEN '000087' " + CRLF
	cQuery += "     WHEN '000127' THEN '000309' " + CRLF
	cQuery += "     WHEN '000132' THEN '000300' " + CRLF
	cQuery += "     WHEN '000154' THEN '000310' " + CRLF
	cQuery += "     WHEN '000164' THEN '000305' " + CRLF
	cQuery += "     WHEN '000167' THEN '000208' " + CRLF
	cQuery += "     WHEN '000183' THEN '000063' " + CRLF
	cQuery += "     WHEN '000197' THEN '000196' " + CRLF
	cQuery += "     WHEN '000219' THEN '000131' " + CRLF
	cQuery += "     WHEN '000233' THEN '000175' " + CRLF
	cQuery += "     WHEN '000239' THEN '000314' " + CRLF
	cQuery += "     WHEN '000252' THEN '000126' " + CRLF
	cQuery += "     WHEN '000254' THEN '000075' " + CRLF
	cQuery += "     WHEN '000256' THEN '000142' " + CRLF
	cQuery += "     WHEN '000267' THEN '000153' " + CRLF
	cQuery += "     WHEN '000271' THEN '000061' " + CRLF
	cQuery += "     WHEN '000285' THEN '000039' " + CRLF
	cQuery += "     WHEN '000290' THEN '000024' " + CRLF
	cQuery += "     WHEN '000309' THEN '000202' " + CRLF
	cQuery += "     WHEN '000321' THEN '000108' " + CRLF
	cQuery += "     WHEN '000324' THEN '000122' " + CRLF
	cQuery += "     WHEN '000336' THEN '000203' " + CRLF
	cQuery += "     WHEN '000349' THEN '000160' " + CRLF
	cQuery += "     WHEN '000354' THEN '000301' " + CRLF
	cQuery += "     WHEN '000367' THEN '000198' " + CRLF
	cQuery += "     WHEN '000369' THEN '000197' " + CRLF
	cQuery += "     WHEN '000374' THEN '000221' " + CRLF
	cQuery += "     WHEN '000392' THEN '000207' " + CRLF
	cQuery += "     WHEN '000405' THEN '000220' " + CRLF
	cQuery += "     WHEN '000406' THEN '000219' " + CRLF
	cQuery += "     WHEN '000413' THEN '000239' " + CRLF
	cQuery += " 	WHEN '000005' THEN '000338'  " + CRLF
	cQuery += "     WHEN '000016' THEN '000329'  " + CRLF
	cQuery += "     WHEN '000037' THEN '000330'  " + CRLF
	cQuery += "     WHEN '000038' THEN '000353'  " + CRLF
	cQuery += "     WHEN '000039' THEN '000354'  " + CRLF
	cQuery += "     WHEN '000040' THEN '000355'  " + CRLF
	cQuery += "     WHEN '000041' THEN '000356'  " + CRLF
	cQuery += "     WHEN '000063' THEN '000340'  " + CRLF
	cQuery += "     WHEN '000079' THEN '000331'  " + CRLF
	cQuery += "     WHEN '000081' THEN '000342'  " + CRLF
	cQuery += "     WHEN '000086' THEN '000332'  " + CRLF
	cQuery += "     WHEN '000088' THEN '000333'  " + CRLF
	cQuery += "     WHEN '000089' THEN '000357'  " + CRLF
	cQuery += "     WHEN '000090' THEN '000358'  " + CRLF
	cQuery += "     WHEN '000091' THEN '000359'  " + CRLF
	cQuery += "     WHEN '000116' THEN '000339'  " + CRLF
	cQuery += "     WHEN '000123' THEN '000344'  " + CRLF
	cQuery += "     WHEN '000128' THEN '000334'  " + CRLF
	cQuery += "     WHEN '000130' THEN '000345'  " + CRLF
	cQuery += "     WHEN '000139' THEN '000335'  " + CRLF
	cQuery += "     WHEN '000148' THEN '000347'  " + CRLF
	cQuery += "     WHEN '000149' THEN '000348'  " + CRLF
	cQuery += "     WHEN '000156' THEN '000349'  " + CRLF
	cQuery += "     WHEN '000184' THEN '000350'  " + CRLF
	cQuery += "     WHEN '000196' THEN '000336'  " + CRLF
	cQuery += "     WHEN '000217' THEN '000351'  " + CRLF
	cQuery += "     WHEN '000333' THEN '000337'  " + CRLF
	cQuery += "     WHEN '000397' THEN '000360'  " + CRLF
	cQuery += " WHEN '000086' THEN '000332' "
	cQuery += " WHEN '000088' THEN '000333' "
	cQuery += " WHEN '000392' THEN '000207' "
	cQuery += " WHEN '000406' THEN '000219' "
	cQuery += " WHEN '000423' THEN '000265' "
	cQuery += " WHEN '000428' THEN '000293' "
	cQuery += " WHEN '000442' THEN '000325' "
	cQuery += "     ELSE CS_COD " + CRLF
	cQuery += " END " + CRLF
	cQuery += " WHERE CS_COD IN ( " + CRLF
	cQuery += "     '000042', '000083', '000011', '000106', '000107', '000117', '000127', '000132', " + CRLF
	cQuery += "     '000154', '000164', '000167', '000183', '000197', '000219', '000233', '000239', " + CRLF
	cQuery += "     '000252', '000254', '000256', '000267', '000271', '000285', '000290', '000309', " + CRLF
	cQuery += "     '000321', '000324', '000336', '000349', '000354', '000367', '000369', '000374', " + CRLF
	cQuery += "     '000392', '000405', '000406', '000413', '000005', '000016', '000037', '000038', " + CRLF
	cQuery += " 	'000039', '000040', '000041', '000063', '000079', '000081', '000086', '000088', " + CRLF
	cQuery += " 	'000089', '000090', '000091', '000116', '000123', '000128', '000130', '000139', " + CRLF
	cQuery += " 	'000148', '000149', '000156', '000184', '000196', '000217', '000333', '000397' " + CRLF
	cQuery += " ,'000086','000088','000392','000406','000423','000428','000442')  " + CRLF
	//cQuery += " AND CS_DATA >= '20250101'  " + CRLF
	//cQuery += " AND CS_DATA >= '20220101'  " + CRLF
	cQuery += " AND CS_DATA <= '20221231'  " + CRLF
	nErro := Tcsqlexec(cQuery)
	if nErro <> 0
		msginfo(TcSqlError())
	endif

	if nErro == 0
		fwalertsuccess("Ajustado o codigo dos usuarios da SCS020","Sucesso")
	EndIf

	cQuery := " "
	cQuery := "     UPDATE SC7020 " + CRLF
	cQuery += " SET C7_USER = CASE C7_USER " + CRLF
	cQuery += "     WHEN '000011' THEN '000296' " + CRLF
	cQuery += "     WHEN '000014' THEN '000136' " + CRLF
	cQuery += "     WHEN '000026' THEN '000082' " + CRLF
	cQuery += "     WHEN '000036' THEN '000147' " + CRLF
	cQuery += "     WHEN '000071' THEN '000076' " + CRLF
	cQuery += "     WHEN '000121' THEN '000078' " + CRLF
	cQuery += "     WHEN '000131' THEN '000231' " + CRLF
	cQuery += "     WHEN '000136' THEN '000047' " + CRLF
	cQuery += "     WHEN '000140' THEN '000081' " + CRLF
	cQuery += "     WHEN '000168' THEN '000080' " + CRLF
	cQuery += "     WHEN '000175' THEN '000093' " + CRLF
	cQuery += "     WHEN '000181' THEN '000030' " + CRLF
	cQuery += "     WHEN '000200' THEN '000048' " + CRLF
	cQuery += "     WHEN '000205' THEN '000053' " + CRLF
	cQuery += "     WHEN '000208' THEN '000009' " + CRLF
	cQuery += "     WHEN '000230' THEN '000118' " + CRLF
	cQuery += "     WHEN '000254' THEN '000075' " + CRLF
	cQuery += "     WHEN '000277' THEN '000101' " + CRLF
	cQuery += "     WHEN '000280' THEN '000059' " + CRLF
	cQuery += "     WHEN '000291' THEN '000162' " + CRLF
	cQuery += "     WHEN '000305' THEN '000152' " + CRLF
	cQuery += "     WHEN '000307' THEN '000077' " + CRLF
	cQuery += "     WHEN '000395' THEN '000211' " + CRLF
	cQuery += "     WHEN '000409' THEN '000228' " + CRLF
	cQuery += "     WHEN '000410' THEN '000229' " + CRLF
	cQuery += " 	WHEN '000015' THEN '000327' " + CRLF
	cQuery += "     WHEN '000017' THEN '000352' " + CRLF
	cQuery += "     WHEN '000020' THEN '000411' " + CRLF
	cQuery += "     WHEN '000057' THEN '000328' " + CRLF
	cQuery += "     WHEN '000065' THEN '000412' " + CRLF
	cQuery += "     WHEN '000086' THEN '000332' " + CRLF
	cQuery += "     WHEN '000109' THEN '000369' " + CRLF
	cQuery += "     WHEN '000113' THEN '000370' " + CRLF
	cQuery += "     WHEN '000146' THEN '000373' " + CRLF
	cQuery += "     WHEN '000162' THEN '000379' " + CRLF
	cQuery += "     WHEN '000173' THEN '000380' " + CRLF
	cQuery += "     WHEN '000221' THEN '000410' " + CRLF
	cQuery += "     WHEN '000242' THEN '000383' " + CRLF
	cQuery += "     WHEN '000289' THEN '000389' " + CRLF
	cQuery += "     WHEN '000296' THEN '000413' " + CRLF
	cQuery += "     WHEN '000311' THEN '000403' " + CRLF
	cQuery += " WHEN '000086' THEN '000332' "
	cQuery += " WHEN '000088' THEN '000333' "
	cQuery += " WHEN '000392' THEN '000207' "
	cQuery += " WHEN '000406' THEN '000219' "
	cQuery += " WHEN '000423' THEN '000265' "
	cQuery += " WHEN '000428' THEN '000293' "
	cQuery += " WHEN '000442' THEN '000325' "
	cQuery += "     ELSE C7_USER " + CRLF
	cQuery += " END " + CRLF
	cQuery += " WHERE C7_USER IN ( " + CRLF
	cQuery += "     '000011', '000014', '000026', '000036', '000071', '000121', '000131', '000136', " + CRLF
	cQuery += "     '000140', '000168', '000175', '000181', '000200', '000205', '000208', '000230', " + CRLF
	cQuery += "     '000254', '000277', '000280', '000291', '000305', '000307', '000395', '000409', " + CRLF
	cQuery += "     '000410', '000015', '000017', '000020', '000057', '000065', '000086', '000109',  " + CRLF
	cQuery += " 	'000113', '000146', '000162', '000173', '000221', '000242', '000289', '000296',  " + CRLF
	cQuery += " 	'000311', '000086', '000088', '000392', '000406', '000423', '000428', '000442' " + CRLF
	cQuery += " ) " + CRLF
	//cQuery += " AND C7_DINICOM >= '20250101' " + CRLF
	//cQuery += " AND C7_DINICOM >= '20220101' " + CRLF
	cQuery += " AND C7_DINICOM <= '20221231' " + CRLF
	nErro := Tcsqlexec(cQuery)
	if nErro <> 0
		msginfo(TcSqlError())
	endif

	if nErro == 0
		fwalertsuccess("Ajustado o codigo dos usuarios da SC7020","Sucesso")
	EndIf

	//cQuery := " "
	//cQuery := " UPDATE SAJ020 "
	//cQuery += " SET AJ_USER = CASE AJ_USER "
	////cQuery += " WHEN '000026' THEN '000082' "
	////cQuery += " WHEN '000071' THEN '000076' "
	////cQuery += " WHEN '000140' THEN '000081' "
	////cQuery += " WHEN '000175' THEN '000093' "
	////cQuery += " WHEN '000271' THEN '000061' "
	////cQuery += " WHEN '000280' THEN '000059' "
	////cQuery += " WHEN '000409' THEN '000228' "
	//cQuery += " WHEN '000086' THEN '000332' "
	//cQuery += " WHEN '000088' THEN '000333' "
	//cQuery += " WHEN '000392' THEN '000207' "
	//cQuery += " WHEN '000406' THEN '000219' "
	//cQuery += " WHEN '000423' THEN '000265' "
	//cQuery += " WHEN '000428' THEN '000293' "
	//cQuery += " WHEN '000442' THEN '000325' "
	//cQuery += " 	    ELSE AJ_USER "
	//cQuery += "     END "
	////cQuery += "     WHERE AJ_USER IN ('000026','000071','000140','000175','000271','000280','000409') "
	//cQuery += "     WHERE AJ_USER IN ('000086','000088','000392','000406','000423','000428','000442') "
	//nErro := Tcsqlexec(cQuery)
	//if nErro <> 0
	//	msginfo(TcSqlError())
	//endif

//	if nErro == 0
//		fwalertsuccess("Ajustado o codigo dos usuarios da SAJ020","Sucesso")
//	EndIf



Return





