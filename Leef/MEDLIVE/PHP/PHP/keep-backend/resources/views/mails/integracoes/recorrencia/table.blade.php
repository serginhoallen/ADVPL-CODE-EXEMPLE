<table style="font-size: 10px" border="1">
    <tr>
        <th>Código</th>
        <th>Cliente</th>
        <th>Loja</th>
        <th>Produto</th>
        <th>Telefone</th>
        <th>Consultor</th>
        <th>Ult. Compra</th>
        <th>Ult. Quant.</th>
        <th>Ult. Vlr Unit. (R$)</th>
        <th>Dias Ult. Compra</th>
        <th>Perfil</th>
    </tr>
    @foreach ($itens as $item)
        <tr>
            <td>{{ $item->cliente->codigo }}</td>
            <td>{{ $item->cliente->nome }}</td>
            <td>{{ $item->cliente->loja }}</td>
            <td>{{ $item->produto->descricao }}</td>
            <td>{{ $item->cliente->telefone }}</td>
            <td>{{ $item->vendedor->nome }}</td>
            <td>{{ date('d/m/Y', strtotime($item->data)) }}</td>
            <td style="text-align: right;">{{ $item->ult_qtd }}</td>
            <td style="text-align: right;">{{ $item->ult_vlr_unit }}</td>
            <td style="text-align: center">{{ \Carbon\Carbon::now()->diffInDays(\Carbon\Carbon::create($item->data)) }}</td>
            <td>{{ $item->perfil }}</td>
        </tr>
    @endforeach
</table>