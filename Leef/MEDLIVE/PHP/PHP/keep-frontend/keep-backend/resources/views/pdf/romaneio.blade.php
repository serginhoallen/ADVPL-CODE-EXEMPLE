@php
    $notasAgrupadas = $notas->groupBy(function($i) {
        return $i->F2_CLIENTE . $i->F2_LOJA;
    });    
@endphp
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
        <link rel="stylesheet" href="@php echo asset('css/romaneio.css') @endphp">
    </head>
    <body>
        {{-- Cabeçalho --}}
        <table class="cabecalho">
            <tr>
                <td colspan="2">
                    <p class="titulo">Relatório de Carga</p>
                </td>
            </tr>
            <tr class="linhaCab">
                <td class="esquerda">
                    <p>Keep Medlive</p>
                </td>
                <td class="direita">
                    <p>Data: @php echo date('d/m/Y') @endphp</p>
                </td>
            </tr>
            <tr class="linhaCab">
                <td class="esquerda">
                    <p>Grupo de empresas: MEDILAR</p>
                </td>
                <td class="direita">
                    <p>Hora: @php echo date('H:i:s') @endphp</p>
                </td>
            </tr>
        </table>
        {{-- Transportador --}}
        <table class="transp">
            <tr>
                <td>
                    <p>Carga: </p><span>{{ $romaneio->carga }}</span>
                </td>
                <td>
                    <p>Data/Hora da Montagem de Carga: </p><span>{{ date('d/m/Y H:i:s', strtotime($romaneio->montado)) }}</span>
                </td>
            </tr>
            <tr>
                <td colspan="2">
                    <p>Transportadora: </p><span>{{ $romaneio->rel_transportadora->A4_COD . ' - ' . $romaneio->rel_transportadora->A4_NOME  }}</span>
                </td>
                <td colspan="2">
                    <p>CNPJ: </p><span>{{ $romaneio->rel_transportadora->CnpjFormatado  }}</span>
                </td>
                <td>
                    <p>Telefone: </p><span>{{ $romaneio->rel_transportadora->A4_TEL  }}</span>
                </td>
            </tr>
        </table>
        {{-- Laço --}}
        @foreach ($notasAgrupadas as $cliente => $nfiscais)
            {{-- Cliente --}}
            <table class="tabelaCliente">
                <tr>
                    <td colspan="2">
                        <p>Cliente: </p><span>{{ $nfiscais[0]->cliente->A1_NOME  }}</span>
                    </td>
                    <td style="width: 20%">
                        <p>CNPJ: </p><span>{{ $nfiscais[0]->cliente->CnpjFormatado  }}</span>
                    </td>
                </tr>
                <tr>
                    <td style="width: 50%">
                        <p>Endereço: </p><span>{{ $nfiscais[0]->cliente->A1_END  }}</span>
                    </td>
                    <td>
                        <p>Bairro: </p><span>{{ $nfiscais[0]->cliente->A1_BAIRRO  }}</span>
                    </td>
                    <td>
                        <p>Cidade: </p><span>{{ $nfiscais[0]->cliente->A1_MUN . ' - ' .  $nfiscais[0]->cliente->A1_EST }}</span>
                    </td>
                </tr>
            </table>
            {{-- Notas --}}
            <table class="tabelaNotas">
                <tr>
                    <th>Nota</th>
                    <th>Serie</th>
                    <th>Vendedor</th>
                    <th>Volume</th>
                    <th>Peso Bruto</th>
                    <th>Peso Liquido</th>
                    <th>Frete</th>
                    <th>Valor Bruto</th>
                </tr>
                @foreach ($nfiscais as $nf)
                    <tr>
                        <td>{{ $nf->F2_DOC }}</td>
                        <td>{{ $nf->F2_SERIE }}</td>
                        <td>{{ $nf->vendedor->A3_COD . ' - ' .  $nf->vendedor->A3_NOME }}</td>
                        <td style="text-align: right">{{ intval($nf->F2_VOLUME1) }}</td>
                        <td style="text-align: right">{{ $nf->F2_PBRUTO }}</td>
                        <td style="text-align: right">{{ $nf->F2_PBRUTO }}</td>
                        <td style="text-align: right">{{ convertNumber($nf->F2_FRETE, 'en', 'pt') }}</td>
                        <td style="text-align: right">{{ convertNumber($nf->F2_VALBRUT, 'en', 'pt') }}</td>
                    </tr>
                @endforeach
                <tr>
                    <th colspan="8" style="text-align: start">Qtd. Notas</th>
                </tr>
                <tr>
                    <td colspan="3">{{ count($nfiscais) }}</td>
                    <td style="text-align: right">{{ intval($nfiscais->sum('F2_VOLUME1')) }}</td>
                    <td style="text-align: right">{{ $nfiscais->sum('F2_PBRUTO') }}</td>
                    <td style="text-align: right">{{ $nfiscais->sum('F2_PBRUTO') }}</td>
                    <td style="text-align: right">{{ convertNumber($nfiscais->sum('F2_FRETE'), 'en', 'pt') }}</td>
                    <td style="text-align: right">{{ convertNumber($nfiscais->sum('F2_VALBRUT'), 'en', 'pt') }}</td>
                </tr>
            </table>
            <div class="divider"></div>
            <br>
        @endforeach
    </body>
</html>