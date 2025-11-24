<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "ecommerce_utilidades";

try {
    $conn = new mysqli($servername, $username, $password, $dbname);
    
    if ($conn->connect_error) {
        throw new Exception("Conexão falhou: " . $conn->connect_error);
    }
    
    // Consulta adaptada para suas colunas
    $sql = "SELECT 
                p.id_produto, 
                p.nome_produto, 
                p.descricao, 
                p.preco, 
                p.estoque,
                c.nome_categoria
            FROM produto p
            INNER JOIN categoria c ON p.id_categoria = c.id_categoria
            WHERE p.estoque > 0
            ORDER BY p.id_produto";
    
    $result = $conn->query($sql);
    
    if (!$result) {
        throw new Exception("Erro na query: " . $conn->error);
    }
    
    $produtos = array();
    
    if ($result->num_rows > 0) {
        while($row = $result->fetch_assoc()) {
            $produtos[] = $row;
        }
    }
    
    http_response_code(200);
    echo json_encode([
        'success' => true,
        'data' => $produtos,
        'total' => count($produtos)
    ]);
    
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'error' => $e->getMessage()
    ]);
} finally {
    if (isset($conn)) {
        $conn->close();
    }
}
?>