<?php
require_once 'config.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        // Validate required fields
        $required = ['name', 'email', 'phone', 'category', 'subject', 'message'];
        foreach ($required as $field) {
            if (empty($_POST[$field])) {
                header('Location: index.php?error=' . urlencode("$field is required"));
                exit;
            }
        }
        
        // Validate email
        if (!filter_var($_POST['email'], FILTER_VALIDATE_EMAIL)) {
            header('Location: index.php?error=' . urlencode('Invalid email address'));
            exit;
        }
        
        // Prepare data
        $data = [
            'name' => htmlspecialchars(trim($_POST['name'])),
            'email' => htmlspecialchars(trim($_POST['email'])),
            'phone' => htmlspecialchars(trim($_POST['phone'])),
            'category' => htmlspecialchars(trim($_POST['category'])),
            'subject' => htmlspecialchars(trim($_POST['subject'])),
            'message' => htmlspecialchars(trim($_POST['message'])),
            'file_name' => null,
            'file_path' => null,
            'file_size' => null,
            'created_at' => new MongoDB\BSON\UTCDateTime()
        ];
        
        // Handle file upload
        if (isset($_FILES['file']) && $_FILES['file']['error'] === UPLOAD_ERR_OK) {
            $uploadDir = 'uploads/';
            
            // Create uploads directory if not exists
            if (!is_dir($uploadDir)) {
                mkdir($uploadDir, 0755, true);
            }
            
            $fileName = basename($_FILES['file']['name']);
            $fileSize = $_FILES['file']['size'];
            $fileExt = strtolower(pathinfo($fileName, PATHINFO_EXTENSION));
            
            // Validate file type
            $allowedTypes = ['pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png'];
            if (!in_array($fileExt, $allowedTypes)) {
                header('Location: index.php?error=' . urlencode('Invalid file type'));
                exit;
            }
            
            // Validate file size (5MB max)
            if ($fileSize > 5 * 1024 * 1024) {
                header('Location: index.php?error=' . urlencode('File too large (max 5MB)'));
                exit;
            }
            
            // Generate unique filename
            $uniqueName = uniqid() . '_' . $fileName;
            $filePath = $uploadDir . $uniqueName;
            
            if (move_uploaded_file($_FILES['file']['tmp_name'], $filePath)) {
                $data['file_name'] = $fileName;
                $data['file_path'] = $filePath;
                $data['file_size'] = $fileSize;
            }
        }
        
        // Insert into MongoDB
        $result = $collection->insertOne($data);
        
        if ($result->getInsertedCount() === 1) {
            header('Location: index.php?success=1');
        } else {
            header('Location: index.php?error=' . urlencode('Failed to save submission'));
        }
    } catch (Exception $e) {
        header('Location: index.php?error=' . urlencode($e->getMessage()));
    }
} else {
    header('Location: index.php');
}
exit;
?>
