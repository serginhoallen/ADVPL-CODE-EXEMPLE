#Include 'Protheus.ch'
#Include 'RwMake.ch'
#Include 'TbiConn.ch'
#Include 'Fileio.ch'
#Include 'Totvs.ch'
#Include 'Topconn.ch'
#Include 'Fwbrowse.ch'
#INCLUDE "XMLXFUN.CH"
#INCLUDE 'FWMVCDEF.CH'

User Function MT116FTR()

    Local cRet := ""
    if funname()=='FXREPDFE'
        cRet := u_fx116ftr()
    endif

return cRet
