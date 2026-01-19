#include "PROTHEUS.CH"
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'AP5MAIL.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH' 
#INCLUDE 'fileio.ch'

// Gera boletos PDF para os títulos originais das FAT's canceladas

User Function CancFats()

    Local cQuery     := ''
	Local cLiq := ''
	Local cNumBor := ''

	RPCSetType(3)
	RpcSetEnv('01', '0101  ', 'Admin')

    IIF( Select('T_FAT')  !=0, T_FAT->(DbCLoseArea()  ), ) 
    cQuery := "SELECT * from FI7010 I7 Inner Join SE1010 E1 "
	cQuery += "ON FI7_NUMDES = E1_NUM and FI7_PRFDES = E1_PREFIXO and FI7_FILIAL = E1_FILIAL " 
	cQuery += "where ( " 
	cQuery += "(E1_NUM = 'FAT0007VX' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0008NT' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0008M7' and E1_PARCELA = '02') or "
	cQuery += "(E1_NUM = 'FAT0008SX' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0008U0' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0008U8' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0008U9' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0008UA' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0008UR' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0008VE' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0008W3' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0008M7' and E1_PARCELA = '03') or "
	cQuery += "(E1_NUM = 'FAT0008V9' and E1_PARCELA = '02') or "
	cQuery += "(E1_NUM = 'FAT00093X' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000946' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT00098B' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000988' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0008V9' and E1_PARCELA = '03') or "
	cQuery += "(E1_NUM = 'FAT000985' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009AA' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009C5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009C7' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009ET' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009FC' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009GG' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009GH' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009EP' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009GT' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009GU' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009HM' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009I0' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009I1' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009I4' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009IG' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009II' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0008V9' and E1_PARCELA = '04') or "
	cQuery += "(E1_NUM = 'FAT0009JU' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009KB' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009KC' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009KE' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009KF' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009LC' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009LG' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009AW' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009ME' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009ND' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009QC' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009QJ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009Q3' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009Q4' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009Q5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009Q6' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009R0' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009RQ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009U0' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009UP' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009UB' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009VD' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009S2' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009S3' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009S4' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009S5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009S6' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009S7' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009S8' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009WF' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009X2' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000A0U' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009U1' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009YY' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009Z5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000A4I' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000A4L' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000A41' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000A0J' and E1_PARCELA = '02') or "
	cQuery += "(E1_NUM = 'FAT0009YY' and E1_PARCELA = '02') or "
	cQuery += "(E1_NUM = 'FAT0009Z5' and E1_PARCELA = '02') or "
	cQuery += "(E1_NUM = 'FAT000A6S' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000A6T' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AA8' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000A5I' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ABE' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ABF' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ABG' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ABH' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000A7Z' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000A70' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000A81' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000A83' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000A84' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000A87' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ACS' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AF0' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AD6' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AEZ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AF7' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AF8' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AEQ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AER' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AET' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AG7' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AG8' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AHB' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AB3' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AB8' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AGX' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009YY' and E1_PARCELA = '03') or "
	cQuery += "(E1_NUM = 'FAT0009Z5' and E1_PARCELA = '03') or "
	cQuery += "(E1_NUM = 'FAT000AHO' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AJO' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AHP' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ACX' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AM3' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AM4' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AJP' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000APY' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AHD' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AHF' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AQT' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AQV' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AUZ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AQE' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AYU' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AYV' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AYX' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AYZ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AZ0' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AZ1' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AZ2' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B2L' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B2M' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B2P' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B2Q' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B2S' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B2T' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B4V' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B4W' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B5O' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B5Q' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B55' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AZD' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B0B' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B4H' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B4I' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BAV' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BAW' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BB9' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AW1' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AYR' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AYS' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B8U' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B8V' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B9Q' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B9R' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BBC' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BC4' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BC5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BC5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BC6' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BC6' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AW5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AW7' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AW8' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AW9' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000AWA' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B7X' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B9C' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B9F' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B9G' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B9I' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B9K' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BE7' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BEE' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BFN' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BI3' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BI5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ACW' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BKH' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BM9' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BN9' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B2J' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B2K' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000B2O' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BGO' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BI6' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BJO' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BK6' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BL2' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BN7' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BN8' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BOI' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009YY' and E1_PARCELA = '04') or "
	cQuery += "(E1_NUM = 'FAT0009Z5' and E1_PARCELA = '04') or "
	cQuery += "(E1_NUM = 'FAT000BGA' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BNG' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BSC' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BU9' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BW7' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C00' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C02' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C04' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C05' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C06' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ACX' and E1_PARCELA = '02') or "
	cQuery += "(E1_NUM = 'FAT000C0G' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C0P' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C2D' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C2E' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C2P' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C2Q' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C2R' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C0H' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C6X' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C71' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C75' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000BLJ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C8Z' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C90' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C91' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C92' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C93' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C95' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000C96' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CAS' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT0009YY' and E1_PARCELA = '05') or "
	cQuery += "(E1_NUM = 'FAT0009Z5' and E1_PARCELA = '05') or "
	cQuery += "(E1_NUM = 'FAT000CH0' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CI2' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ACX' and E1_PARCELA = '03') or "
	cQuery += "(E1_NUM = 'FAT000CIN' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CIO' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CCG' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CCH' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CCI' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CCJ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CCK' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CCL' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CCM' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000COX' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000COY' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000COZ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CP0' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CP1' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CR5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CW5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CW7' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CW8' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CQF' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CQG' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CQI' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CQJ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CQK' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CQL' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CWD' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CWE' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000D3G' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000D5U' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000D5V' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000D5W' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000D5X' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000D7Y' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000DEO' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000D3Y' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000DD6' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CWT' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CWU' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000DCC' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000DCD' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CWF' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CWG' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CWH' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CWI' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CWJ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CWK' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CWL' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000CWM' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000D7U' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000DOC' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000DNM' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000DNN' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000DNO' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000DNP' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000DNQ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000DYA' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000DYB' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000DYQ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000DYR' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000E2W' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000E2X' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000E2Y' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000E2Z' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000E65' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000E7J' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000E7K' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000E7L' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000E7M' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000E7N' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000E7O' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000E7P' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000E7Q' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EIY' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EIZ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EJ0' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EJ1' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EJ2' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EJ3' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EHD' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EHE' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EIT' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EIU' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EJ5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EXF' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EXG' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000F0Z' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000F2F' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000F2G' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000F2H' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000F5C' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000F5D' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000F59' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ESY' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ESZ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ET0' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ET1' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ET2' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ET3' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ET4' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ET5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ET6' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ET7' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ET8' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000ET9' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EZQ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000FHI' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000FHJ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000FHO' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000FHP' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000FHQ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000FHR' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000FKY' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000EJ6' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000FH1' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000FKU' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000FKW' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000FL0' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000FOP' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000FD7' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000F9J' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000F9K' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000F9L' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G16' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G17' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G18' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G19' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G7C' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G7E' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G4O' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G4P' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G4Q' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G4R' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G4S' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G4T' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G4U' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G4V' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G4W' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000G4X' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GI6' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GI7' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GI8' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GI9' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GIA' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GGZ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GH0' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GH1' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GH2' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GH3' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GIQ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GIJ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GIK' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GIL' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GIN' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GOG' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GOI' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GO1' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GO2' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GO3' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GKQ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GKR' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GLA' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GLB' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GLE' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GLF' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GLI' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GLJ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GLK' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GLL' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GLM' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GLO' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GLP' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GIH' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GII' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GIM' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GIO' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GIP' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GT7' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GTA' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GTG' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GAD' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GAF' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GAI' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GAJ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GAL' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GAM' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GAO' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GLY' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GM0' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GM1' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GM2' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GM3' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GM4' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GM5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GM6' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GM8' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GM9' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GMA' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GMB' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GMC' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GMD' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GS4' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GS5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GS6' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000H4M' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HCF' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HCG' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HBH' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GQ5' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GVV' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GVW' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GVY' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GVZ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GXN' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HH8' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HH9' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHA' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHB' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHC' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHD' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHE' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHF' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHG' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHH' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHJ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHK' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHL' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHM' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHP' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHQ' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HHR' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HCV' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HCW' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HLO' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HLP' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HLR' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HLS' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HLT' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HLU' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HLV' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HLW' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000GNW' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HOG' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HNE' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HR1' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HQ0' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HQ1' and E1_PARCELA = '01') or "
	cQuery += "(E1_NUM = 'FAT000HTC' and E1_PARCELA = '01') "
	cQuery += ") and I7.D_E_L_E_T_ = '' and E1.D_E_L_E_T_ = ''"
    dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "T_FAT", .F., .T.) // Pesquisa pelas FAT os títulos originais

    While T_FAT->(!eof())
        ConOut(T_FAT->FI7_NUMDES + ' - FAT original')
		cNumBor := ''

		// Busca o numero da liquidação
		dbSelectArea("SE1") // Busca o pedido
		dbSetOrder(1) // E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA
		If dbSeek( xFilial("SE1") + T_FAT->FI7_PRFDES + T_FAT->FI7_NUMDES + T_FAT->FI7_PARDES + 'NF ')
			cLiq := ''
			cLiq := SE1->E1_NUMLIQ
			If !Empty(cLiq)
				cNumBor := SE1->E1_NUMBOR
				If !Empty(cNumBor)
					SE1->( RecLock("SE1", .F. ) )
						SE1->E1_NUMBOR := ''
						SE1->E1_DATABOR := StoD('')
						SE1->E1_IDCNAB := ''
						SE1->E1_SITUACA := '0'
					SE1->( MsUnlock() )
				EndIf 

				FINA460(, , , 5, , cLiq) // Exclusão 

				If !Empty(cNumBor)
					ConOut('Fat Cancelada: '  + T_FAT->FI7_NUMDES)
					FI2->( DbSelectArea("FI2") )
					DbSetOrder(1)
					If !DbSeek(xFilial('FI2') + '1' + cNumBor + 'FAT' + T_FAT->FI7_NUMDES + T_FAT->FI7_PARDES)
						FI2->( RecLock("FI2", .T. ) )
							FI2->FI2_FILIAL := '01'
							FI2->FI2_OCORR  := '02'
							FI2->FI2_DESCOC := 'PEDIDO DE BAIXA'
							FI2->FI2_PREFIX := 'FAT'
							FI2->FI2_TITULO := T_FAT->FI7_NUMDES
							FI2->FI2_PARCEL := T_FAT->FI7_PARDES
							FI2->FI2_TIPO   := 'NF'
							FI2->FI2_CODCLI := T_FAT->E1_CLIENTE 
							FI2->FI2_LOJCLI := '01'
							FI2->FI2_GERADO := '2'
							FI2->FI2_NUMBOR := cNumBor
							FI2->FI2_CARTEI := '1'
							FI2->FI2_DTOCOR := StoD('20211220')
							FI2->FI2_MSFIL  := '0101'
							FI2->FI2_MSEMP  := '01'
						FI2->( MsUnlock() )
						ConOut('Fat com FI2: ' + T_FAT->FI7_NUMDES)
					EndIf
				Else 
					ConOUt('Titulo sem bordero: ' + T_FAT->FI7_NUMDES)
				EndIf    
			ELSE
				cONoUT('Fat sem Liq: ' + T_FAT->FI7_NUMDES)
			eNDiF 
		else
			ConOut('SE1 nao encontrado: ' + T_FAT->FI7_NUMDES)
		EndIf  
		T_FAT->(dbskip())
    EndDo 
	RpcClearEnv()
Return

//Cancela liquidação apenas em lote de acordo com excel passado 
//verificar layout do excel 
User Function CancFat2()


	Private oTelaIni
 
	Private cArquivo1 := ""
	Private cArquivo2 := ""
	Private cArquivo3 := ""
	Private cCaminho1 := "" 
	Private oFile1 	  := Nil
	Private oDest 	  := Nil
	Private oConfirm  := Nil
	Private lMsErroAuto     := .F.
	Private lAutoErrNoFile  := .T.

	RPCSetType(3)
	RpcSetEnv('01', '0101  ', 'Admin')


	@ 200,001 TO 430,300 DIALOG oTelaIni TITLE 'Cancela Liquidacao Excel'
	@ 002,002 TO 040,150 OF oTelaIni Pixel

	@ 005,008 Say "Arquivo de Importacao"  OF oTelaIni Pixel

	@ 014,008 MSGET  oFile1 VAR cArquivo1 WHEN .F. SIZE 100,09  OF oTelaIni Pixel

	@ 014,114 BUTTON "Abrir"    SIZE 30,11  ACTION (fSelecFile(@cArquivo1,@cCaminho1))             OF oTelaIni Pixel
	@ 095,085 BUTTON "Cancelar" SIZE 30,12  ACTION (oTelaIni:End()) Message "Cancelar Importacao"  OF oTelaIni Pixel
	@ 095,118 BUTTON oConfirm PROMPT "Confirmar" 	SIZE 30,12 	ACTION ( IIF(fValida(),oTelaIni:End(),) ) Message "Confirmar Importacao"  OF oTelaIni Pixel

	Activate Dialog oTelaIni Centered 




Return 


Static Function fSelecFile(cArquivo,cCaminho)

	Local cTipoArq := "Arquivo (*.CSV)        | *.CSV | " // Tipo do Arquivo
	Local nI       := 0                                   // Contador

    cCaminho		:= cGetFile(cTipoArq,"Escolha o caminho do Arquivo")
	
	For nI:=Len(cCaminho) TO 1 Step -1
		If SubStr(cCaminho,nI,1) == "\"
			cArquivo :=	SubsTr(cCaminho,nI+1,Len(cCaminho))
			Exit
		EndIf
	Next nI
Return


Static Function fValida()
	
    Local lRet := .T.	

	If Empty(cArquivo1) 
		If Empty(cArquivo1)
			Aviso("Escolha o arquivo de Importacao","Clique no botao Abrir e selecione um arquivo.",{"OK"})
			Return .F.
		EndIf
	Else
		//Processa({|| fExcImport()})
        MsgRun("Aguarde! Baixando Títulos do Arquivo ...", "Atenção!",{|| fExcImport() })
	EndIf
Return lRet


Static Function fExcImport
	
	Local cLinha   := "" 
	Local cMotBx   := ""
	Local cHist    := ""
	Local cTitulo  := ""
	Local cParcela := ""
	Local cPrefixo := ""
	Local cTipo	   := ""
	Local cMsgLog  := ""
	Local cLoja    := ""
	Local cCliente := ""
	Local cCampo   := ""
	Local aBaixa   := {}
	Local nRegua   := 0
	Local nValBaix := 0
	Local _nHa	   := Nil
	Local dBaixa   := ddatabase
	Local dCredito := ddatabase
	
	If (_nHa := FT_FUse(AllTrim(Alltrim(cCaminho1))))== -1 // ABRE O ARQUIVO TEXTO E SOBE PARA BUFFER
		help(" ",1,"NOFILEIMPOR")
		Return
	EndIf
	
	nRegua := FT_FLASTREC()
	Procregua(nRegua)
	FT_FGOTOP()
	nPerReg  := 0
	nInc     := 100 / nRegua
	nCnt	 := 0		

 	IF !MsgYesNo("Deseja realmente cancelar a liquid do arquivo?")	
		Return	
	EndIf



	While !FT_FEOF()
		

		nPerReg += nInc
		Incproc("Carregando Arquivo... "+Str(nPerReg,6,2)+"%")
		cLinha 	:= FT_FREADLN()
		nCnt++       

		aTmp 	:= {}
		aTmp 	:= separa(cLinha,';',.T.) 
		
		If !( Len(aTmp)>0 )
			FT_FSKIP()
			Loop
		EndIf
		
		If nCnt == 1 // Se a linha for a Linha 1 (Cabeçalho) pula para a proxima
			FT_FSKIP()
			Loop
		EndIf


		
		cPref := PADR(AllTrim(aTmp[06]),TAMSX3("E1_PREFIXO")[1])
		cTitulo := PADR(AllTrim(aTmp[05]),TAMSX3("E1_NUM")[1])

		dbselectarea("SE1")
		dbsetorder(1)

		If dbseek(xFilial("SE1") + cPref + cTitulo ) 
			cNumBor := SE1->E1_NUMBOR
			If !Empty(cNumBor)	
				cNumLIQ := SE1->E1_NUMLIQ
				SE1->( RecLock("SE1", .F. ) )
					SE1->E1_NUMBOR := ''
					SE1->E1_DATABOR := StoD('')
					SE1->E1_IDCNAB := ''
					SE1->E1_SITUACA := '0'
				SE1->( MsUnlock() )
			EndIf 


			FINA460(,,, 5,, cNumLIQ)
		ENDIF

		SE1->(dbCloseArea()) 
		FT_FSKIP()  
	END

	RpcClearEnv()
Return
