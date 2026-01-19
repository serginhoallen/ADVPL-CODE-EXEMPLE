<?php

/**
 * Trait contendo funções para auxiliar na craição de queries via query builder
 */

 namespace App\Helpers;

 trait BuilderTrait {
    /**
     * Verifica se um join já existe na query
     */
    public function isJoined($query, $table)
    {
        $joins = $query->getQuery()->joins;
        if($joins == null) {
            return false;
        }

        foreach ($joins as $join) {
            if ($join->table == $table) {
                return true;
            }
        }

        return false;
    }
 }