<?php

/**
 * Converter e formatar ObjectGUID do AD
 */
function formatarGUID($raw) {
    $unpacked = unpack('Va/v2b/n2c/Nd', $raw);
    return strtolower(sprintf('%08X-%04X-%04X-%04X-%04X%08X', $unpacked['a'], $unpacked['b1'], $unpacked['b2'], $unpacked['c1'], $unpacked['c2'], $unpacked['d']));
}

/**
 * Função para padronização do formato de respostas HTTP
 */
function resposta($dados, $erro = false, $mensagem = '', $code = 200) {
    return response()->json([
        'erro' => $erro,
        'mensagem' => $mensagem,
        'dados' => $dados
    ], $code);
}

/**
 * Função que recebe uma string de data e converte para o formato TOTVS aaaammdd
 */
function dataTotvs(string $data) {
    if ($data) {
        $timestamp = strtotime($data);
        if ($timestamp == 0) {
            $timestamp = \Carbon\Carbon::createFromFormat('d/m/Y', $data)->timestamp;
        }
        return date('Ymd', $timestamp);
    } else {
        return str_repeat(' ', 8);
    }
}

/**
 * Remove acentuação e caractéres especiais de uma string
 */
function tirarAcentos($string){
    return preg_replace([
        '/(á|à|ã|â|ä|ª)/',
        '/(Á|À|Ã|Â|Ä)/',
        '/(é|è|ê|ë)/',
        '/(É|È|Ê|Ë)/',
        '/(í|ì|î|ï)/',
        '/(Í|Ì|Î|Ï)/',
        '/(ó|ò|õ|ô|ö|º)/',
        '/(Ó|Ò|Õ|Ô|Ö)/',
        '/(ú|ù|û|ü)/',
        '/(Ú|Ù|Û|Ü)/',
        '/(ñ)/',
        '/(Ñ)/',
        '/(Ç)/',
        '/(ç)/'],
        explode(" ","a A e E i I o O u U n N C c"), $string);
}

/**
 * @param $value Parametro a ser convertido
 * Remove todos caracteres que não forem numeros
 */
function somenteNumeros($value, $decimals = 0) {
    $value = number_format(floatval($value), $decimals);
    return preg_replace('/\D/', '', $value);
}

/**
 * Converte valores decimais por locale
 */
function convertNumber($number, $formato_origem, $formato_destino, $decimals = 2) {
    if ($formato_origem == 'pt' && $formato_destino = 'en') {
        $number = strval($number);
        $number = str_replace(array('.', ','), array('', '.'), $number);
        if (!is_numeric($number)) {
            return  '0';
        }
        return number_format($number, $decimals, '.', '');
    } else if ($formato_origem == 'en' && $formato_destino = 'pt') {
        if (!is_numeric($number)) {
            $number = 0;
        } else {
            return number_format($number, $decimals, ',', '.');
        }
    }
}

/**
 * Converte valor de arquivos magneticos para formato definido (SANDOZ, BANCOS)
 * @param string $linha conteúdo da linha do arquivo magnético
 * @param string $inicio Posição do primeiro caractere a ser lido
 * @param string $tamanho Tamanho do campo
 * @param string $tipo A=Alfanumérico, N=Numérico, D=Data, H=Hora
 * @param string $dec_num Número de casas decimais (quando N)
 * @param string $format_data Formato da data no arquivo (quando D)
 * @param string $format_hora Formato da Hora no arquivo (quando H)
 * @return Valor de acordo com o formato
 */
function getInfoArqMagnetico($linha, $inicio, $tamanho, $tipo = 'A', $dec_num = 0, $format_data = 'dmY', $format_hora = 'His') {
    $value = trim(substr($linha, $inicio, $tamanho));
    switch ($tipo) {
        case 'A': return $value; break;
        case 'N':
            if ($dec_num > 0) {
                $numeral = substr($value, 0, strlen($value)-$dec_num);
                $decimal = substr($value, $dec_num * -1);
                return floatval("$numeral.$decimal");
            } else {
                return floatval($value);
            }
            break;
        case 'D':
            if ($value != "") {
                return \Carbon\Carbon::createFromFormat($format_data, $value)->format('Y-m-d');
            }
            return $value;
            break;
        case 'H':
            if ($value != "") {
                return \Carbon\Carbon::createFromFormat($format_hora, $value)->format('H:i:s');
            }
            return $value;
            break;
        default: return $value;
    }
}


/**
 * Converte converte formato definido em formato de arquivo magnetico (SANDOZ, BANCOS)
 * @param string $linha Linha onde o conteudo deve ser concatenado
 * @param string $dado conteúdo a ser convertido
 * @param int $tamanho Numero de caracteres
 * @param string $tipo A=Alfanumérico, N=Numérico, D=Data, H=Hora
 * @param string $format_data Formato da data no arquivo (quando D)
 * @param string $format_hora Formato da Hora no arquivo (quando H)
 * @param integer $decimais Quantidade de casas deciamis (quando N)
 * @return string $retorno Informação convertida
 */
function setInfoArqMagnetico(&$linha, $dado, $tamanho, $tipo = 'A', $format_data = 'dmY', $format_hora = 'His', $decimais = 0) {
    $dado = trim($dado);
    switch ($tipo) {
        case 'A':
            $dado = substr($dado, 0, $tamanho);
            $linha .= str_pad($dado, $tamanho, " "); break;
        case 'N':
            $dado = number_format($dado, $decimais, '', '');
            $linha .= str_pad($dado, $tamanho, "0", STR_PAD_LEFT); break;
            break;
        case 'D':
            if ($dado != "") {
                try {
                    $dado = \Carbon\Carbon::createFromFormat('Y-m-d', $dado)->format($format_data);
                } catch(Exception $ex) {
                    $dado = \Carbon\Carbon::createFromFormat('Ymd', $dado)->format($format_data);
                }
            }
            $linha .= str_pad($dado, $tamanho, " ");
            break;
        case 'H':
            if ($dado != "") {
                try {
                    $dado = \Carbon\Carbon::createFromFormat('H:i:s', $dado)->format($format_hora);
                } catch(Exception $ex) {
                    $dado = \Carbon\Carbon::createFromFormat('H:i', $dado)->format($format_hora);
                }
            }
            $linha .= str_pad($dado, $tamanho, " ");
            break;
        default: $linha .= str_pad($dado, $tamanho, " "); break;
    }
}
