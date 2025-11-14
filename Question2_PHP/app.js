const API_URL = 'api.php';
let editMode = false;
let currentProductId = null;

// DOM Elements
const productForm = document.getElementById('productForm');
const productsList = document.getElementById('productsList');
const formTitle = document.getElementById('form-title');
const submitBtn = document.getElementById('submitBtn');
const cancelBtn = document.getElementById('cancelBtn');

// Load products on page load
document.addEventListener('DOMContentLoaded', loadProducts);

// Form submit handler
productForm.addEventListener('submit', async (e) => {
    e.preventDefault();
    
    const productData = {
        name: document.getElementById('name').value,
        description: document.getElementById('description').value,
        price: parseFloat(document.getElementById('price').value),
        quantity: parseInt(document.getElementById('quantity').value)
    };

    if (editMode) {
        await updateProduct(currentProductId, productData);
    } else {
        await createProduct(productData);
    }
});

// Cancel edit
cancelBtn.addEventListener('click', resetForm);

// Load all products
async function loadProducts() {
    try {
        const response = await fetch(API_URL);
        const products = await response.json();
        displayProducts(products);
    } catch (error) {
        console.error('Error loading products:', error);
        productsList.innerHTML = '<p class="empty-state">Error loading products</p>';
    }
}

// Display products
function displayProducts(products) {
    if (products.length === 0) {
        productsList.innerHTML = '<p class="empty-state">No products found. Add your first product!</p>';
        return;
    }

    productsList.innerHTML = products.map(product => `
        <div class="product-card">
            <div class="product-header">
                <div class="product-name">${product.name}</div>
                <div class="product-price">$${parseFloat(product.price).toFixed(2)}</div>
            </div>
            <div class="product-description">${product.description}</div>
            <div class="product-quantity">Stock: ${product.quantity} units</div>
            <div class="product-actions">
                <button class="btn btn-edit" onclick="editProduct(${product.id})">✏️ Edit</button>
                <button class="btn btn-delete" onclick="deleteProduct(${product.id})">🗑️ Delete</button>
            </div>
        </div>
    `).join('');
}

// Create new product
async function createProduct(productData) {
    try {
        const response = await fetch(API_URL, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(productData)
        });

        if (response.ok) {
            resetForm();
            loadProducts();
            alert('✅ Product added successfully!');
        }
    } catch (error) {
        console.error('Error creating product:', error);
        alert('❌ Error adding product');
    }
}

// Edit product
async function editProduct(id) {
    try {
        const response = await fetch(`${API_URL}/${id}`);
        const product = await response.json();

        document.getElementById('productId').value = product.id;
        document.getElementById('name').value = product.name;
        document.getElementById('description').value = product.description;
        document.getElementById('price').value = product.price;
        document.getElementById('quantity').value = product.quantity;

        editMode = true;
        currentProductId = id;
        formTitle.textContent = 'Edit Product';
        submitBtn.textContent = 'Update Product';
        cancelBtn.style.display = 'inline-block';

        window.scrollTo({ top: 0, behavior: 'smooth' });
    } catch (error) {
        console.error('Error loading product:', error);
    }
}

// Update product
async function updateProduct(id, productData) {
    try {
        const response = await fetch(`${API_URL}/${id}`, {
            method: 'PUT',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(productData)
        });

        if (response.ok) {
            resetForm();
            loadProducts();
            alert('✅ Product updated successfully!');
        }
    } catch (error) {
        console.error('Error updating product:', error);
        alert('❌ Error updating product');
    }
}

// Delete product
async function deleteProduct(id) {
    if (!confirm('Are you sure you want to delete this product?')) return;

    try {
        const response = await fetch(`${API_URL}/${id}`, {
            method: 'DELETE'
        });

        if (response.ok) {
            loadProducts();
            alert('✅ Product deleted successfully!');
        }
    } catch (error) {
        console.error('Error deleting product:', error);
        alert('❌ Error deleting product');
    }
}

// Reset form
function resetForm() {
    productForm.reset();
    document.getElementById('productId').value = '';
    editMode = false;
    currentProductId = null;
    formTitle.textContent = 'Add New Product';
    submitBtn.textContent = 'Add Product';
    cancelBtn.style.display = 'none';
}
