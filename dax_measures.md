# DAX measures

All measures live in the `Pedidos` table, which loads the MySQL view `vw_pedidos_clientes`. The view adds two flags (`evaluable_tiempo_entrega`, `evaluable_puntualidad`) so every measure uses the same population as the SQL checks.

```dax
Total pedidos = COUNTROWS('Pedidos')
```

```dax
Pedidos evaluables entrega =
CALCULATE(
    COUNTROWS('Pedidos'),
    'Pedidos'[evaluable_tiempo_entrega] = 1
)
```

```dax
Pedidos evaluables puntualidad =
CALCULATE(
    COUNTROWS('Pedidos'),
    'Pedidos'[evaluable_puntualidad] = 1
)
```

```dax
Promedio días entrega =
CALCULATE(
    AVERAGEX(
        'Pedidos',
        DATEDIFF(
            'Pedidos'[order_purchase_timestamp],
            'Pedidos'[order_delivered_customer_date],
            SECOND
        ) / 86400
    ),
    'Pedidos'[evaluable_tiempo_entrega] = 1
)
```

```dax
Pedidos a tiempo =
COUNTROWS(
    FILTER(
        'Pedidos',
        'Pedidos'[evaluable_puntualidad] = 1
            && INT('Pedidos'[order_delivered_customer_date])
                <= INT('Pedidos'[order_estimated_delivery_date])
    )
)
```

```dax
% pedidos a tiempo =
DIVIDE([Pedidos a tiempo], [Pedidos evaluables puntualidad])
```

```dax
Pedidos con retraso =
[Pedidos evaluables puntualidad] - [Pedidos a tiempo]
```

```dax
% pedidos con retraso =
DIVIDE([Pedidos con retraso], [Pedidos evaluables puntualidad])
```

```dax
Promedio días de retraso =
AVERAGEX(
    FILTER(
        'Pedidos',
        'Pedidos'[evaluable_puntualidad] = 1
            && INT('Pedidos'[order_delivered_customer_date])
                > INT('Pedidos'[order_estimated_delivery_date])
    ),
    DATEDIFF(
        'Pedidos'[order_estimated_delivery_date],
        'Pedidos'[order_delivered_customer_date],
        DAY
    )
)
```

Every measure was reconciled against its SQL query (scripts 15–19) on the **Validación SQL** page of the report.
