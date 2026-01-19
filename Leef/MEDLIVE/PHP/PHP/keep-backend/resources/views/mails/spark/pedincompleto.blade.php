@extends('mails.layout')

@section('content')
    <div style="flex-direction: column">
        <p style="display: flex">O Pedido {{ $pedido->C5_NUM }} do cliente {{ $pedido->cliente->A1_NOME }} foi enviado para o WMS de forma incompleta.</p>
        <p style="display: flex">Vendedor: {{ $pedido->vendedor->A3_NOME }}</p>
        <div>
            <ul>
                @foreach ($itens as $item)
                    <li>Produto: {{ $item['produto'] }} / Item: {{ $item['item'] }} / Quantidade: {{ $item['quantidade'] }}</li>
                @endforeach
            </ul>
        </div>
    </div>
@endsection