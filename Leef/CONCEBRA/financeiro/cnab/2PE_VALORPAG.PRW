#Include "Protheus.ch"
#Include "rwmake.ch"

User Function VALORPAG()

nVlrPag:= (SE2->E2_ACRESC - SE2->E2_DECRESC)
nVlr:= (SE2->E2_VALOR)
nVlrRel:= STRZERO(ALLTRIM(nVlr + nVlrPag*100),15)


Return(nVlrRel)
