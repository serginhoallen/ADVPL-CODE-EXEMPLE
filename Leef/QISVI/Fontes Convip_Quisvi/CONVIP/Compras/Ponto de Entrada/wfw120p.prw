user function wfw120p()
local _aarea	:= getarea()
local _aareaSC7	:= getarea('SC7')
local _aareaSCR	:= getarea('SCR')

// chamada de funcao para envio de email para aprovadores do compras
u_POWorkflow(SC7->C7_NUM)

restarea(_aareaSC7)
restarea(_aareaSCR)
restarea(_aarea)
return