<?php

namespace App\Libraries;

class InventoryService
{
    public function hasStockDeducted($db, int $orderId): bool
    {
        return $db->table('stock_movements')
            ->where('reference_id', $orderId)
            ->where('type', 'sale')
            ->where('direction', 'out')
            ->countAllResults() > 0;
    }

    public function hasStockReturned($db, int $orderId): bool
    {
        return $db->table('stock_movements')
            ->where('reference_id', $orderId)
            ->where('type', 'return')
            ->where('direction', 'in')
            ->like('note', 'cancelled online order')
            ->countAllResults() > 0;
    }

    public function deductStockForOrder($db, array $order, ?int $userId = null, string $notePrefix = 'Auto deducted from online order'): array
    {
        $orderId = (int) $order['id'];

        if ($this->hasStockDeducted($db, $orderId)) {
            return [
                'success' => true,
                'message' => 'Stock already deducted for this order.'
            ];
        }

        $orderItems = $db->table('order_items')
            ->select('order_items.*, COALESCE(order_items.item_name, menu_items.name) as item_name')
            ->join('menu_items', 'menu_items.id = order_items.menu_item_id', 'left')
            ->where('order_items.order_id', $orderId)
            ->get()
            ->getResultArray();

        foreach ($orderItems as $item) {
            $menuItemId = (int) $item['menu_item_id'];
            $orderQty   = (float) $item['quantity'];
            $itemName   = $item['item_name'] ?? ('Item #' . $menuItemId);

            $recipes = $db->table('recipe_items')
                ->where('menu_item_id', $menuItemId)
                ->get()
                ->getResultArray();

            // If recipe is not set, skip this item.
            // For accurate stock/COGS, every menu item should have recipe_items.
            if (empty($recipes)) {
                continue;
            }

            foreach ($recipes as $recipe) {
                $ingredientId = (int) $recipe['ingredient_id'];
                $usedQty      = (float) $recipe['quantity'] * $orderQty;

                // Lock ingredient row during transaction to avoid race condition
                $ingredient = $db->query(
                    'SELECT * FROM ingredients WHERE id = ? FOR UPDATE',
                    [$ingredientId]
                )->getRowArray();

                if (!$ingredient) {
                    continue;
                }

                $currentStock = (float) $ingredient['current_stock'];

                if ($currentStock < $usedQty) {
                    return [
                        'success' => false,
                        'message' => $ingredient['name'] . ' stock is not enough for ' . $itemName .
                                     '. Required: ' . number_format($usedQty, 2) .
                                     ', Available: ' . number_format($currentStock, 2)
                    ];
                }

                $newStock = $currentStock - $usedQty;

                $db->table('ingredients')
                    ->where('id', $ingredientId)
                    ->update([
                        'current_stock' => $newStock,
                        'updated_at'    => date('Y-m-d H:i:s'),
                    ]);

                $db->table('stock_movements')->insert([
                    'ingredient_id' => $ingredientId,
                    'type'          => 'sale',
                    'direction'     => 'out',
                    'quantity'      => $usedQty,
                    'reference_id'  => $orderId,
                    'note'          => $notePrefix . ' ' . ($order['order_no'] ?? '#' . $orderId),
                    'created_by'    => $userId,
                    'created_at'    => date('Y-m-d H:i:s'),
                ]);
            }
        }

        return [
            'success' => true,
            'message' => 'Stock deducted successfully.'
        ];
    }

    public function restoreStockForOrder($db, array $order, ?int $userId = null): array
    {
        $orderId = (int) $order['id'];

        if (!$this->hasStockDeducted($db, $orderId)) {
            return [
                'success' => true,
                'message' => 'No deducted stock found for this order.'
            ];
        }

        if ($this->hasStockReturned($db, $orderId)) {
            return [
                'success' => true,
                'message' => 'Stock already returned for this order.'
            ];
        }

        $movements = $db->table('stock_movements')
            ->where('reference_id', $orderId)
            ->where('type', 'sale')
            ->where('direction', 'out')
            ->get()
            ->getResultArray();

        foreach ($movements as $movement) {
            $ingredientId = (int) $movement['ingredient_id'];
            $returnQty    = (float) $movement['quantity'];

            $ingredient = $db->query(
                'SELECT * FROM ingredients WHERE id = ? FOR UPDATE',
                [$ingredientId]
            )->getRowArray();

            if (!$ingredient) {
                continue;
            }

            $newStock = (float) $ingredient['current_stock'] + $returnQty;

            $db->table('ingredients')
                ->where('id', $ingredientId)
                ->update([
                    'current_stock' => $newStock,
                    'updated_at'    => date('Y-m-d H:i:s'),
                ]);

            $db->table('stock_movements')->insert([
                'ingredient_id' => $ingredientId,
                'type'          => 'return',
                'direction'     => 'in',
                'quantity'      => $returnQty,
                'reference_id'  => $orderId,
                'note'          => 'Auto returned from cancelled online order ' . ($order['order_no'] ?? '#' . $orderId),
                'created_by'    => $userId,
                'created_at'    => date('Y-m-d H:i:s'),
            ]);
        }

        return [
            'success' => true,
            'message' => 'Stock returned successfully.'
        ];
    }
}