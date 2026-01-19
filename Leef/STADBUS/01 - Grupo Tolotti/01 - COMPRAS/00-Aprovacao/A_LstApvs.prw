#include "Protheus.ch"
#include "RwMake.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
//***************************************************
user function lstapvs(cC7Filial, cC7Num)  // retorna array com lista de aprovadores 
   local arealst:=getarea()
   local cQry:=""
   local aEmailOrg:={}
   //
   dbselectarea("SC7")
   dbsetorder(1)
   dbseek(cC7Filial, cC7Num)
   //
   cQry := " SELECT CR_USERLIB, CR_NIVEL "
   cQry += " FROM "+ RETSQLNAME("SCR") +" SCR "
   cQry += " WHERE SCR.D_E_L_E_T_ = '' "
   cQry += " AND CR_FILIAL = '"+ sc7->c7_filial +"' "
   cQry += " AND CR_NUM = '"+ sc7->c7_num +"' "
   cQry += " AND CR_STATUS = '02' "
   cQry += " ORDER BY CR_NIVEL ASC "
   tcquery cqry new alias xscr
   dbgotop()
   do while !eof()	  
      cUserLib := xscr->cr_userlib
      cNivelSCR:= xscr->cr_nivel
      cQry := "SELECT AK_USER, AK_NOME"
      cQry += " FROM "+RETSQLNAME("SAK")+" SAK, "+RETSQLNAME("SAL")+" SAL "
      cQry += " WHERE SAK.D_E_L_E_T_ = '' "
      cQry += " AND SAL.D_E_L_E_T_ = '' "
      cQry += " AND AK_FILIAL = '"+ sc7->c7_filial +"' "
      cQry += " AND AK_FILIAL = AL_FILIAL "
      cQry += " AND AL_COD = '"+ sc7->c7_aprov +"' "
      cQry += " AND AL_APROV = AK_COD "
      cQry += " AND AL_NIVEL = '"+ cNivelSCR +"' "
      cQry += " AND AK_SEMAIL = 'S' "
      cQry += " AND AL_MSBLQL <> '1' "
	  tcquery cqry new alias xsak
	  dbgotop()
	  do while !eof()
         aadd(aEmailOrg, {Lower(Alltrim(UsrRetMail(xsak->ak_user))), cNivelScr, xsak->ak_user, xsak->ak_nome})
		 dbskip()
      enddo
	  dbselectarea("XSAK")
	  dbclosearea()
	  dbselectarea("XSCR")
	  dbskip()
   enddo	  
   dbselectarea("XSCR")
   dbclosearea()
   restarea(arealst)
return aEmailOrg
//***************************************************