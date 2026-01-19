<html>
    <body>
        <p>Prezado (a)</p>
        <p>Informamos que a relação de pedidos com bloqueio de regra chegou no total de <strong>{{ count($pedidos) }}</strong> pedidos aguardando liberação.</p>
        <p>Segue relação dos pedidos: </p>
        <table border="1">
            <tr>
                <th>Pedido</th>
                <th>Emissão</th>
                <th>Cliente</th>
                <th>Loja</th>
                <th>Nome</th>
                <th>Vendedor</th>
            </tr>
            @foreach ($pedidos as $pedido)
                <tr>
                    <td>{{ $pedido->C5_NUM }}</td>
                    <td>{{ date('d/m/Y', strtotime($pedido->C5_EMISSAO)) }}</td>
                    <td>{{ $pedido->A1_COD }}</td>
                    <td>{{ $pedido->A1_LOJA }}</td>
                    <td>{{ $pedido->A1_NOME }}</td>
                    <td>{{ $pedido->A3_NOME }}</td>
                </tr>
            @endforeach
        </table>
    </body>
</html>