# Restaurante MySQL

Base de datos relacional para un restaurante, hecha en MySQL. Registra el menú, las mesas, los empleados y los pedidos en seis tablas, e incluye datos de ejemplo y siete consultas.

Proyecto grupal para la clase de base de datos.

## Qué demuestra

- Diseño relacional con llaves primarias y foráneas
- Relación de muchos a muchos entre pedidos y productos, resuelta con `detalle_pedidos`
- Restricciones de integridad con `UNIQUE`, `CHECK`, `ENUM` y `NOT NULL`
- Consultas con `JOIN`, `GROUP BY`, `SUM`, `ORDER BY` y `LIMIT`

## Modelo de datos

```mermaid
erDiagram
    categorias ||--o{ productos : agrupa
    productos ||--o{ detalle_pedidos : "aparece en"
    pedidos ||--o{ detalle_pedidos : contiene
    mesas ||--o{ pedidos : hace
    empleados ||--o{ pedidos : atiende

    categorias {
        INT id_categoria PK
        VARCHAR nombre UK
    }
    productos {
        INT id_producto PK
        INT id_categoria FK
        VARCHAR nombre
        DECIMAL precio
        BOOLEAN disponible
    }
    mesas {
        INT id_mesa PK
        INT numero UK
        INT capacidad
    }
    empleados {
        INT id_empleado PK
        VARCHAR nombre
        VARCHAR apellido
        VARCHAR puesto
    }
    pedidos {
        INT id_pedido PK
        INT id_mesa FK
        INT id_empleado FK
        DATETIME fecha
        ENUM estado
    }
    detalle_pedidos {
        INT id_detalle PK
        INT id_pedido FK
        INT id_producto FK
        INT cantidad
        DECIMAL precio_unitario
    }
```

## Instalación

Requiere MySQL 8.0.16 o superior, porque las versiones anteriores ignoran las restricciones `CHECK`.

En MySQL Workbench, abre y ejecuta los archivos en este orden:

| Archivo | Qué hace |
| --- | --- |
| `01_tablas.sql` | Crea la base de datos `restaurante` y sus tablas |
| `02_datos.sql` | Carga los datos de ejemplo |
| `03_consultas.sql` | Ejecuta las siete consultas |

También puedes hacerlo desde la terminal, dentro de la carpeta del proyecto:

```bash
mysql -u root -p --default-character-set=utf8mb4 < 01_tablas.sql
mysql -u root -p --default-character-set=utf8mb4 < 02_datos.sql
mysql -u root -p --default-character-set=utf8mb4 -t < 03_consultas.sql
```

> [!WARNING]
> `01_tablas.sql` borra la base de datos `restaurante` si ya existe. Volver a ejecutarlo empieza de cero.

## Consultas incluidas

1. Menú disponible por categoría
2. Productos de una categoría
3. Pedidos con su mesa y empleado
4. Detalle de un pedido con importes
5. Total de cada pedido pagado
6. Los cinco productos más vendidos
7. Ventas por categoría

Ejemplo, ventas por categoría en pedidos pagados:

```sql
SELECT c.nombre AS categoria, SUM(d.cantidad * d.precio_unitario) AS total_vendido
FROM detalle_pedidos d
JOIN productos p ON d.id_producto = p.id_producto
JOIN categorias c ON p.id_categoria = c.id_categoria
JOIN pedidos pe ON d.id_pedido = pe.id_pedido
WHERE pe.estado = 'pagado'
GROUP BY c.id_categoria, c.nombre
ORDER BY total_vendido DESC;
```

| categoria | total_vendido |
| --- | ---: |
| Platos fuertes | 9615.00 |
| Vinos | 2550.00 |
| Cocteles | 1935.00 |
| Entradas | 1610.00 |
| Tragos | 900.00 |

## Decisiones de diseño

- **El precio cobrado se guarda en cada pedido.** `precio_unitario` conserva el precio de la venta, así que cambiar el menú no altera los pedidos anteriores.
- **El total no se almacena.** Se calcula desde el detalle para evitar que ambos se contradigan.

## Posibles mejoras

- Validar que `precio` y `capacidad` sean positivos con `CHECK`
- Impedir dos pedidos abiertos en la misma mesa
- Evitar que un producto se repita en dos líneas del mismo pedido
- Separar los puestos de los empleados en su propia tabla
