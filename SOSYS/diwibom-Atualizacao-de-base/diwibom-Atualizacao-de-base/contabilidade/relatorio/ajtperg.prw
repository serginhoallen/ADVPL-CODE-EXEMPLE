//função para ajustar o nome da pergunta antes de buscar na tabela SX1, no P10 o campo tem 10 caracteres
User function AjtPerg(_cPerg)

local _cPerg := PADR(Alltrim(_cPerg),10," ")

Return _cPerg