@extends('mails.layout')

@section('content')
    <div style="margin: 0 auto;">
        <p>A ficha de cadastro do cliente {{ $cliente->A1_NOME }} foi incluida no Protheus</p>
        <p>Código: {{ $cliente->A1_COD }}</p>
        <p>Código: {{ $cliente->A1_LOJA }}</p>
    </div>
@endsection