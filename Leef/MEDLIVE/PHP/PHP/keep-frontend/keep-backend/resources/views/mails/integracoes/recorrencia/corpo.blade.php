<html>
    <head>
        <style>
            table, th, td {
                border: 1px solid grey;
                border-collapse: collapse;
            }
        </style>
    </head>
    <body>
        <p>Prezado (a) vendedor, </p>
        <p>Segue relação de clientes que não realizaram compras dentro do período padrão de recompra. </p>
        <p>Favor analisar a relação abaixo e entrar em contato com os devidos clientes:</p>
        @include('mails.integracoes.recorrencia.table', ['itens' => $itens])
        <br>
        <p>Att. Gepeto</p>
    </body>
</html>
