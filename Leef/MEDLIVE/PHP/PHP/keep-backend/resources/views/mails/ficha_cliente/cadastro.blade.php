@extends('mails.layout')

@section('content')
    <div style="margin: 0 auto;">
        <p>A ficha de cadastro do cliente {{ $ficha->razao_social }} aguarda liberação de cadastro</p>
    </div>
@endsection