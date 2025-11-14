<!DOCTYPE html>
<html>
<head>
    <title>PHP Form Application</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
        }
        
        header {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            margin-bottom: 30px;
        }
        
        h1 {
            color: #f5576c;
            margin-bottom: 10px;
        }
        
        .form-section, .submissions-section {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            margin-bottom: 30px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #333;
        }
        
        input, textarea, select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
        }
        
        textarea {
            resize: vertical;
            min-height: 100px;
        }
        
        .btn {
            padding: 12px 24px;
            background: #f5576c;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            transition: background 0.3s;
        }
        
        .btn:hover {
            background: #f093fb;
        }
        
        .submission-card {
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 15px;
            background: #f8f9fa;
        }
        
        .submission-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 2px solid #ddd;
        }
        
        .submission-title {
            font-size: 20px;
            font-weight: bold;
            color: #f5576c;
        }
        
        .submission-info {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-bottom: 15px;
        }
        
        .info-item {
            background: white;
            padding: 10px;
            border-radius: 5px;
        }
        
        .info-label {
            font-size: 12px;
            color: #666;
            margin-bottom: 5px;
        }
        
        .info-value {
            font-size: 16px;
            color: #333;
            font-weight: 500;
        }
        
        .alert {
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        
        .alert-success {
            background: #d4edda;
            color: #155724;
        }
        
        .alert-error {
            background: #f8d7da;
            color: #721c24;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>📝 PHP Form Submission System</h1>
            <p>Question 9 - PHP + MongoDB Form Handler</p>
        </header>
        
        <?php if (isset($_GET['success'])): ?>
            <div class="alert alert-success">Form submitted successfully!</div>
        <?php endif; ?>
        
        <?php if (isset($_GET['error'])): ?>
            <div class="alert alert-error"><?php echo htmlspecialchars($_GET['error']); ?></div>
        <?php endif; ?>
        
        <div class="form-section">
            <h2 style="margin-bottom: 20px;">Submit New Form</h2>
            <form action="process.php" method="POST" enctype="multipart/form-data">
                <div class="form-group">
                    <label for="name">Full Name *</label>
                    <input type="text" id="name" name="name" required>
                </div>
                
                <div class="form-group">
                    <label for="email">Email Address *</label>
                    <input type="email" id="email" name="email" required>
                </div>
                
                <div class="form-group">
                    <label for="phone">Phone Number *</label>
                    <input type="tel" id="phone" name="phone" required>
                </div>
                
                <div class="form-group">
                    <label for="category">Category *</label>
                    <select id="category" name="category" required>
                        <option value="">Select Category</option>
                        <option value="general">General Inquiry</option>
                        <option value="support">Support Request</option>
                        <option value="feedback">Feedback</option>
                        <option value="complaint">Complaint</option>
                        <option value="other">Other</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="subject">Subject *</label>
                    <input type="text" id="subject" name="subject" required>
                </div>
                
                <div class="form-group">
                    <label for="message">Message *</label>
                    <textarea id="message" name="message" required></textarea>
                </div>
                
                <div class="form-group">
                    <label for="file">Attachment (Optional)</label>
                    <input type="file" id="file" name="file" accept=".pdf,.doc,.docx,.jpg,.jpeg,.png">
                </div>
                
                <button type="submit" class="btn">Submit Form</button>
            </form>
        </div>
        
        <div class="submissions-section">
            <h2 style="margin-bottom: 20px;">Recent Submissions</h2>
            <?php
            require_once 'config.php';
            
            try {
                $submissions = $collection->find(
                    [],
                    ['sort' => ['created_at' => -1], 'limit' => 10]
                );
                
                $count = 0;
                foreach ($submissions as $submission) {
                    $count++;
                    ?>
                    <div class="submission-card">
                        <div class="submission-header">
                            <div class="submission-title"><?php echo htmlspecialchars($submission['subject']); ?></div>
                            <div style="font-size: 12px; color: #666;">
                                <?php echo $submission['created_at']->toDateTime()->format('M d, Y h:i A'); ?>
                            </div>
                        </div>
                        
                        <div class="submission-info">
                            <div class="info-item">
                                <div class="info-label">Name</div>
                                <div class="info-value"><?php echo htmlspecialchars($submission['name']); ?></div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Email</div>
                                <div class="info-value"><?php echo htmlspecialchars($submission['email']); ?></div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Phone</div>
                                <div class="info-value"><?php echo htmlspecialchars($submission['phone']); ?></div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-label">Category</div>
                                <div class="info-value"><?php echo htmlspecialchars($submission['category']); ?></div>
                            </div>
                        </div>
                        
                        <div style="background: white; padding: 15px; border-radius: 5px;">
                            <div class="info-label">Message</div>
                            <div style="color: #333; line-height: 1.6;">
                                <?php echo nl2br(htmlspecialchars($submission['message'])); ?>
                            </div>
                        </div>
                        
                        <?php if (!empty($submission['file_path'])): ?>
                            <div style="margin-top: 15px;">
                                <strong>Attachment:</strong> 
                                <a href="<?php echo htmlspecialchars($submission['file_path']); ?>" target="_blank">
                                    <?php echo htmlspecialchars($submission['file_name']); ?>
                                </a>
                            </div>
                        <?php endif; ?>
                    </div>
                    <?php
                }
                
                if ($count === 0) {
                    echo '<p style="text-align: center; color: #666; padding: 40px;">No submissions yet. Be the first to submit!</p>';
                }
            } catch (Exception $e) {
                echo '<div class="alert alert-error">Error loading submissions: ' . htmlspecialchars($e->getMessage()) . '</div>';
            }
            ?>
        </div>
    </div>
</body>
</html>
