<?php
require_once __DIR__ . '/vendor/autoload.php';

// Load environment variables
$dotenv = Dotenv\Dotenv::createImmutable(__DIR__);
$dotenv->safeLoad();

// MongoDB connection
$mongoUri = $_ENV['MONGO_URI'] ?? 'mongodb://localhost:27017';
$mongoDb = $_ENV['MONGO_DB'] ?? 'forms_db';

try {
    $client = new MongoDB\Client($mongoUri);
    $database = $client->selectDatabase($mongoDb);
    $collection = $database->selectCollection('submissions');
    
    // Create indexes
    $collection->createIndex(['created_at' => -1]);
    $collection->createIndex(['email' => 1]);
} catch (Exception $e) {
    die('Database connection failed: ' . $e->getMessage());
}
?>
