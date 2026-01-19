<?php

/**
 * Tratamento para adicionar funcionalidade de Searchable aos models
 */

namespace App\Helpers;

trait SearchableTrait {
    public function scopeSearch($query, $texto) {
        $colunas = $this->getColunas($query);
    }

    /**
     * Avalia Model e Query retornando os campso que serão aplicados no Searchable
     */
    private function getColunas($query) {
        $camposModel = collect($this->searchable);
        $camposQuery = collect($query->getColumns());
        return $camposModel->intersect($camposQuery);
    }
}