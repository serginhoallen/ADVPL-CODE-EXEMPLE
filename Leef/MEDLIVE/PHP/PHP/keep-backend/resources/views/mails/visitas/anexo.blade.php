<table style="font-size: 10px" border="1">
    <tr>
        <th>Usuário</th>
        <th>Prospect</th>
        <th>Cliente</th>
        <th>Inicio</th>
        <th>Fim</th>
        <th>Assunto</th>
        <th>Descrição</th>
        <th>Conclusão</th>
    </tr>
    @foreach ($dados as $registro)
        <tr>
            <td>{{ $registro->usuario->nome }}</td>
            <td>{{ @$registro->prospect->US_NREDUZ }}</td>
            <td>{{ @$registro->cliente->A1_NOME }}</td>
            <td>{{ date('d/m/Y H:i', strtotime($registro->inicio)) }}</td>
            <td>{{ date('d/m/Y H:i', strtotime($registro->fim)) }}</td>
            <td>{{ $registro->assunto }}</td>
            <td>{{ $registro->descricao }}</td>
            <td>{{ $registro->conclusao }}</td>
        </tr>
    @endforeach
</table>