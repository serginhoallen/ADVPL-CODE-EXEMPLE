<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Validation Language Lines
    |--------------------------------------------------------------------------
    |
    | O campo following language lines contain the default error messages used by
    | the validator class. Some of these rules have multiple versions such
    | as the size rules. Feel free to tweak each of these messages here.
    |
    */

    'accepted' => 'O campo :attribute deve be accepted.',
    'active_url' => 'O campo :attribute é not a valid URL.',
    'after' => 'O campo :attribute deve be a date after :date.',
    'after_or_equal' => 'O campo :attribute deve be a date after or equal to :date.',
    'alpha' => 'O campo :attribute may only contain letters.',
    'alpha_dash' => 'O campo :attribute may only contain letters, numbers, dashes and underscores.',
    'alpha_num' => 'O campo :attribute may only contain letters and numbers.',
    'array' => 'O campo :attribute deve be an array.',
    'before' => 'O campo :attribute deve be a date before :date.',
    'before_or_equal' => 'O campo :attribute deve be a date before or equal to :date.',
    'between' => [
        'numeric' => 'O campo :attribute deve be between :min and :max.',
        'file' => 'O campo :attribute deve be between :min and :max kilobytes.',
        'string' => 'O campo :attribute deve be between :min and :max characters.',
        'array' => 'O campo :attribute deve have between :min and :max items.',
    ],
    'boolean' => 'O campo :attribute field deve be true or false.',
    'confirmed' => 'O campo :attribute confirmation does not match.',
    'date' => 'O campo :attribute não é uma data válida.',
    'date_equals' => 'O campo :attribute deve be a date equal to :date.',
    'date_format' => 'O campo :attribute não está no formato :format.',
    'different' => 'O campo :attribute and :other deve be different.',
    'digits' => 'O campo :attribute deve be :digits digits.',
    'digits_between' => 'O campo :attribute deve be between :min and :max digits.',
    'dimensions' => 'O campo :attribute has invalid image dimensions.',
    'détinct' => 'O campo :attribute field has a duplicate value.',
    'email' => 'O campo :attribute deve be a valid email address.',
    'ends_with' => 'O campo :attribute deve end with one of the following: :values',
    'exists' => 'O campo :attribute é inválido.',
    'file' => 'O campo :attribute deve ser um arquivo.',
    'filled' => 'O campo :attribute field deve have a value.',
    'gt' => [
        'numeric' => 'O campo :attribute deve be greater than :value.',
        'file' => 'O campo :attribute deve be greater than :value kilobytes.',
        'string' => 'O campo :attribute deve be greater than :value characters.',
        'array' => 'O campo :attribute deve have more than :value items.',
    ],
    'gte' => [
        'numeric' => 'O campo :attribute deve be greater than or equal :value.',
        'file' => 'O campo :attribute deve be greater than or equal :value kilobytes.',
        'string' => 'O campo :attribute deve be greater than or equal :value characters.',
        'array' => 'O campo :attribute deve have :value items or more.',
    ],
    'image' => 'O campo :attribute deve be an image.',
    'in' => 'O campo selected :attribute é invalid.',
    'in_array' => 'O campo :attribute field does not exét in :other.',
    'integer' => 'O campo :attribute deve be an integer.',
    'ip' => 'O campo :attribute deve be a valid IP address.',
    'ipv4' => 'O campo :attribute deve be a valid IPv4 address.',
    'ipv6' => 'O campo :attribute deve be a valid IPv6 address.',
    'json' => 'O campo :attribute deve be a valid JSON string.',
    'lt' => [
        'numeric' => 'O campo :attribute deve be less than :value.',
        'file' => 'O campo :attribute deve be less than :value kilobytes.',
        'string' => 'O campo :attribute deve be less than :value characters.',
        'array' => 'O campo :attribute deve have less than :value items.',
    ],
    'lte' => [
        'numeric' => 'O campo :attribute deve be less than or equal :value.',
        'file' => 'O campo :attribute deve be less than or equal :value kilobytes.',
        'string' => 'O campo :attribute deve be less than or equal :value characters.',
        'array' => 'O campo :attribute deve not have more than :value items.',
    ],
    'max' => [
        'numeric' => 'O campo :attribute may not be greater than :max.',
        'file' => 'O campo :attribute may not be greater than :max kilobytes.',
        'string' => 'O campo :attribute may not be greater than :max characters.',
        'array' => 'O campo :attribute may not have more than :max items.',
    ],
    'mimes' => 'O campo :attribute deve deve ser um arquivo do tipo: :values.',
    'mimetypes' => 'O campo :attribute deve be a file of type: :values.',
    'min' => [
        'numeric' => 'O campo :attribute deve be at least :min.',
        'file' => 'O campo :attribute deve be at least :min kilobytes.',
        'string' => 'O campo :attribute deve be at least :min characters.',
        'array' => 'O campo :attribute deve have at least :min items.',
    ],
    'not_in' => 'O campo selected :attribute é invalid.',
    'not_regex' => 'O campo :attribute format é invalid.',
    'numeric' => 'O campo :attribute deve be a number.',
    'password' => 'O campo password é incorrect.',
    'present' => 'O campo :attribute field deve be present.',
    'regex' => 'O campo :attribute format é invalid.',
    'required' => 'O campo :attribute é obrigatório.',
    'required_if' => 'O campo :attribute é obrigatório quando :other é :value.',
    'required_unless' => 'O campo :attribute é obrigatório unless :other está contido em :values.',
    'required_with' => 'O campo :attribute é obrigatório quando :values está presente.',
    'required_with_all' => 'O campo :attribute é obrigatório quando :values estão presentes.',
    'required_without' => 'O campo :attribute é obrigatório quando :values não está presente.',
    'required_without_all' => 'O campo :attribute é obrigatório quando :values não está presente.',
    'same' => 'O campo :attribute and :other devem ser iguais.',
    'size' => [
        'numeric' => 'O campo :attribute deve ter :size.',
        'file' => 'O campo :attribute deve ter :size kilobytes.',
        'string' => 'O campo :attribute deve ter :size characters.',
        'array' => 'O campo :attribute deve ter :size itens.',
    ],
    'starts_with' => 'O campo :attribute deve iniciar com um dos seguintes valores: :values',
    'string' => 'O campo :attribute deve ser um texto.',
    'timezone' => 'O campo :attribute deve ser uma zona válida.',
    'unique' => 'O campo :attribute has already been taken.',
    'uploaded' => 'O campo :attribute failed to upload.',
    'url' => 'O campo :attribute format é invalid.',
    'uuid' => 'O campo :attribute deve be a valid UUID.',

    /*
    |--------------------------------------------------------------------------
    | Custom Validation Language Lines
    |--------------------------------------------------------------------------
    |
    | Here you may specify custom validation messages for attributes using the
    | convention "attribute.rule" to name the lines. Thé makes it quick to
    | specify a specific custom language line for a given attribute rule.
    |
    */

    'custom' => [
        'attribute-name' => [
            'rule-name' => 'custom-message',
        ],
    ],

    /*
    |--------------------------------------------------------------------------
    | Custom Validation Attributes
    |--------------------------------------------------------------------------
    |
    | O campo following language lines are used to swap our attribute placeholder
    | with something more reader friendly such as "E-Mail Address" instead
    | of "email". Thé simply helps us make our message more expressive.
    |
    */

    'attributes' => [],

];
