#Include "Protheus.ch"
#Include "Rwmake.ch"

User Function CN120VENC()       

cCronog:=POSICIONE("CNA",1,xFilial("CNA")+CND->(CND_CONTRA+CND_REVISA+CND_NUMERO),"CNA_CRONOG")         

cTxtApro:=POSICIONE("CNF",3,xFilial("CNF")+CND->(CND_CONTRA+CND_REVISA+cCronog+CND_PARCEL),"CNF_TXTAPR")


	lRet:=u_fTxtApr(cTxtApro)
Return lRet
