<?php
require_once 'config.php';

header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE');
header('Access-Control-Allow-Headers: Content-Type');

$database = new Database();
$db = $database->getConnection();

$method = $_SERVER['REQUEST_METHOD'];
$request = explode('/', trim($_SERVER['PATH_INFO'] ?? '', '/'));
$id = $request[0] ?? null;

switch($method) {
    case 'GET':
        if($id) {
            getProduct($db, $id);
        } else {
            getAllProducts($db);
        }
        break;
        
    case 'POST':
        createProduct($db);
        break;
        
    case 'PUT':
        updateProduct($db, $id);
        break;
        
    case 'DELETE':
        deleteProduct($db, $id);
        break;
        
    default:
        echo json_encode(['message' => 'Method not allowed']);
        break;
}

function getAllProducts($db) {
    $query = "SELECT * FROM products ORDER BY created_at DESC";
    $stmt = $db->prepare($query);
    $stmt->execute();
    
    $products = $stmt->fetchAll(PDO::FETCH_ASSOC);
    echo json_encode($products);
}

function getProduct($db, $id) {
    $query = "SELECT * FROM products WHERE id = :id";
    $stmt = $db->prepare($query);
    $stmt->bindParam(':id', $id);
    $stmt->execute();
    
    $product = $stmt->fetch(PDO::FETCH_ASSOC);
    
    if($product) {
        echo json_encode($product);
    } else {
        http_response_code(404);
        echo json_encode(['message' => 'Product not found']);
    }
}

function createProduct($db) {
    $data = json_decode(file_get_contents("php://input"), true);
    
    if(!empty($data['name']) && !empty($data['price'])) {
        $query = "INSERT INTO products (name, description, price, quantity) 
                  VALUES (:name, :description, :price, :quantity)
                  RETURNING *";
        
        $stmt = $db->prepare($query);
        $stmt->bindParam(':name', $data['name']);
        $stmt->bindParam(':description', $data['description']);
        $stmt->bindParam(':price', $data['price']);
        $stmt->bindParam(':quantity', $data['quantity']);
        
        if($stmt->execute()) {
            $product = $stmt->fetch(PDO::FETCH_ASSOC);
            http_response_code(201);
            echo json_encode($product);
        } else {
            http_response_code(500);
            echo json_encode(['message' => 'Unable to create product']);
        }
    } else {
        http_response_code(400);
        echo json_encode(['message' => 'Incomplete data']);
    }
}

function updateProduct($db, $id) {
    $data = json_decode(file_get_contents("php://input"), true);
    
    $query = "UPDATE products 
              SET name = :name, description = :description, price = :price, quantity = :quantity
              WHERE id = :id
              RETURNING *";
    
    $stmt = $db->prepare($query);
    $stmt->bindParam(':id', $id);
    $stmt->bindParam(':name', $data['name']);
    $stmt->bindParam(':description', $data['description']);
    $stmt->bindParam(':price', $data['price']);
    $stmt->bindParam(':quantity', $data['quantity']);
    
    if($stmt->execute()) {
        $product = $stmt->fetch(PDO::FETCH_ASSOC);
        echo json_encode($product);
    } else {
        http_response_code(500);
        echo json_encode(['message' => 'Unable to update product']);
    }
}

function deleteProduct($db, $id) {
    $query = "DELETE FROM products WHERE id = :id";
    $stmt = $db->prepare($query);
    $stmt->bindParam(':id', $id);
    
    if($stmt->execute()) {
        echo json_encode(['message' => 'Product deleted successfully']);
    } else {
        http_response_code(500);
        echo json_encode(['message' => 'Unable to delete product']);
    }
}
?>
