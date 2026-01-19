<?php 

return [
    'host' => env('FIDELIZE_HOST', 'https://gateway-homologa.fidelize.com.br/graphql'),
    'login' => env('FIDELIZE_LOGIN'),
    'password' => env('FIDELIZE_PASSWORD'),

    'schemas' => [
        'orders' => [
            'query' => 'query orders { 
                orders(current_page: #page#, imported: false) {
                    total
                    from
                    to
                    data {
                        status
                        id
                        order_code
                        industry_code
                        customer_code
                        is_free_good_discount
                        order_payment_term
                        products {
                            ean
                            amount
                            discount_percentage
                            net_value
                            monitored
                        }
                    }
                }
            }'
        ],

        'setOrderAsImported' => [
            'query' => 'mutation{
                setOrderAsImported(id: #id#, order_code: #order_code#, industry_code: "#industry_code#"){
                    id
                    order_code
                    industry_code
                    wholesaler_code
                    source
                }
            }'
        ],

        'createResponse' => [
            'query' => 'mutation {
                createResponse(industry_code: "#industry_code#", order_code: #order_code#, wholesaler_code: "#wholesaler_code#", wholesaler_order_code: "#wholesaler_order_code#", reason: #reason#, processed_at: "#processed_at#", products: [#products#]){
                    id
                    imported_at
                    importation_status
                    outcome
                    products{
                        ean
                        response_amount       
                        unit_discount_percentage
                        unit_discount_value
                        unit_net_value
                        monitored
                        industry_consideration
                    }
                }
            }'
        ],

        'responseProductInput' => '{
            ean: "#ean#"
            response_amount: #response_amount#
            unit_discount_percentage: #unit_discount_percentage#
            unit_discount_value: #unit_discount_value#
            unit_net_value: #unit_net_value#
            monitored: #monitored#
            industry_consideration: "#industry_consideration#"
        }',

        'createInvoice' => [
            'query' => 'mutation {
                createInvoice(
                    industry_code: "#industry_code#", 
                    order_code: #order_code#, 
                    wholesaler_code: "#wholesaler_code#", 
                    customer_code: "#customer_code#", 
                    wholesaler_order_code: "#wholesaler_order_code#",
                    processed_at: "#processed_at#",
                    invoice_released_on: "#invoice_released_on#",
                    invoice_code: "#invoice_code#",
                    invoice_model: "#invoice_model#",
                    invoice_series: "#invoice_series#",
                    invoice_danfe_key: "#invoice_danfe_key#",
                    invoice_value: #invoice_value#,
                    invoice_discount: #invoice_discount#,
                    products: [#products#]
                ) {
                    id
                    outcome
                    order_code
                    status
                }
            }'
        ],

        'invoiceProductInputType' => '{
            ean: "#ean#"
            invoice_amount: #invoice_amount#
            unit_discount_percentage: #unit_discount_percentage#
            unit_discount_value: #unit_discount_value#
            unit_net_value: #unit_net_value#
        }',

        'createCancellation' => [
            'query' => 'mutation {
                createCancellation(industry_code: "#industry_code#", order_code: #order_code#, wholesaler_branch_code: "07752236000123", entirely_cancelled: true){
                    id
                    importation_status
                    importation_outcome
                    industry_code
                    order_code
                }
            }'
        ],

        'createGroupedOrder' => [
            'query' => 'mutation {
                createGroupedOrder(client_identification: "#client_identification#", wholesaler: "07752236000123", client_code: "#client_code#", commercial_condition: "", products: [#products#]){
                    id
                    client_identification
                    wholesaler
                    client_code
                    commercial_condition
                    status
                    total_products
                    total_value
                } 
            }'
        ],

        'groupedOrderProductInput' => '{
            ean: "#ean#"
   	        ordered_quantity: #ordered_quantity#
   	        wholesaler_discount: #wholesaler_discount#
        }',

        'groupedOrder' => [
            'query' => 'query groupedOrder {
                groupedOrder( id: #id# ) {
                    id
                    client_identification
                    wholesaler
                    client_code
                    commercial_condition
                    status
                    total_products
                    total_value
                    products {
                        id
                        ean
                        ordered_quantity
                        wholesaler_discount
                        order_discount
                        unit_net_price
                        total_value
                        industry_order_code
                        product_reason
                        industry_abbreviation
                        product_reason_detail
                        grouped_order {
                            id
                        }
                    }
                }
            }'
        ],

        'createGroupedResponse' => [
            'query' => 'mutation {
                createGroupedResponse(date_time_processing: "#date_time_processing#", id: #id#, order_motive: #order_motive#, products: [#products#], total_value: #total_value#, discount_value: #discount_value#) {
                    id
                    client_identification
                    wholesaler
                    client_code
                    commercial_condition
                    status
                    total_products
                    products {
                        ean
                        ordered_quantity
                        wholesaler_discount
                        order_discount
                        unit_net_price
                        industry_order_code
                        product_reason
                        industry_abbreviation
                    }
                }
            }'
        ],

        'groupedResponseProductInput' => '{
            ean: "#ean#",
            response_quantity: #response_quantity#,
            percent_discount: #percent_discount#,
            unit_discount_price: #unit_discount_price#,
            unit_net_price: #unit_net_price#,
            product_reason: #product_reason#,
            monitored: true,
            wholesaler_reason: "#wholesaler_reason#",
        }',

        'createGroupedInvoice' => [
            'query' => 'mutation {
                createGroupedInvoice(
                    id: #id#, 
                    date_time_processing: "#date_time_processing#", 
                    invoice_issue_date: "#invoice_issue_date#", 
                    invoice_number: #invoice_number#,
                    danfe: "#danfe#", 
                    invoice_value: #invoice_value#, 
                    invoice_discount_value: #invoice_discount_value#,
                    products_total_value: #products_total_value#
                    invoice_products: [#invoice_products#] 
                  ){
                    id
                    client_identification
                    wholesaler
                    client_code
                    commercial_condition
                    status
                    total_products
                    order_type
                    origin
                    created_at
                    total_value
                    time_without_response
                }
            }'
        ],

        'groupedInvoiceProductInput' => '{
            ean: "#ean#",
            invoice_quantity: #invoice_quantity#,
            percent_discount: #percent_discount#
        }',


        'createGroupedCancellation' => [
            'query' => 'mutation {
                createGroupedCancellation(
                    id: #id#, 
                    products: [#products#] 
                  ){
                    id
                    client_identification
                    wholesaler
                    client_code
                    commercial_condition
                    status
                    total_products
                    order_type
                    origin
                    created_at
                    total_value
                    status
                    time_without_response
                }
            }'
        ],

        'cancellationProductInput' => '{
            ean: "#ean#"
        }',
        

    ]
];

    