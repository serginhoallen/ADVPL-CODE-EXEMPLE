<table style="font-size: 10px" border="1">
    <tr>
        <th>Cód. Cliente</th>
        <th>Loja</th>
        <th>Cliente</th>
        <th>Cód. Produto</th>
        <th>Produto</th>
        <th>Ult. Compra</th>
        <th>Ult. Quant.</th>
        <th>Ult. Vlr Unit. (R$)</th>
        <th>Consultor</th>
        <th>Perfil</th>
        <th>Próx. contato</th>
    </tr>
    @foreach ($dados as $registro)
        <tr>
            <td>{{ $registro['reg']->cliente->codigo }}</td>
            <td>{{ $registro['reg']->cliente->loja }}</td>
            <td>{{ $registro['reg']->cliente->nome }}</td>
            <td>{{ $registro['reg']->produto->codigo }}</td>
            <td>{{ $registro['reg']->produto->descricao }}</td>
            <td>{{ date('d/m/Y', strtotime($registro['reg']->data)) }}</td>
            <td style="text-align: right;">{{ $registro['reg']->ult_qtd }}</td>
            <td style="text-align: right;">{{ $registro['reg']->ult_vlr_unit }}</td>
            <td>{{ $registro['reg']->vendedor->nome }}</td>
            <td>{{ $registro['reg']->perfil }}</td>
            <td>{{ date('d/m/Y', strtotime($registro['reg']->sugestaoContato())) }}</td>
        </tr>
        <tr>
            <td colspan="11">
                @foreach($registro['interacoes'] as $interacao)
                    <p style="text-align: center; font-weight: bold">{{ date('d/m/Y', strtotime($interacao->updated_at)) }} --> {{ $interacao->texto }}</p>
                @endforeach
            </td>
        </tr>
    @endforeach
</table>