const API_URL = '/api/items';
let editMode = false;
let currentItemId = null;

// DOM Elements
const itemForm = document.getElementById('itemForm');
const itemsList = document.getElementById('itemsList');
const formTitle = document.getElementById('form-title');
const submitBtn = document.getElementById('submitBtn');
const cancelBtn = document.getElementById('cancelBtn');

// Load items on page load
document.addEventListener('DOMContentLoaded', loadItems);

// Form submit handler
itemForm.addEventListener('submit', async (e) => {
    e.preventDefault();
    
    const itemData = {
        name: document.getElementById('name').value,
        description: document.getElementById('description').value,
        price: parseFloat(document.getElementById('price').value)
    };

    if (editMode) {
        await updateItem(currentItemId, itemData);
    } else {
        await createItem(itemData);
    }
});

// Cancel edit
cancelBtn.addEventListener('click', resetForm);

// Load all items
async function loadItems() {
    try {
        const response = await fetch(API_URL);
        const items = await response.json();
        displayItems(items);
    } catch (error) {
        console.error('Error loading items:', error);
        itemsList.innerHTML = '<p class="empty-state">Error loading items</p>';
    }
}

// Display items
function displayItems(items) {
    if (items.length === 0) {
        itemsList.innerHTML = '<p class="empty-state">No items found. Add your first item!</p>';
        return;
    }

    itemsList.innerHTML = items.map(item => `
        <div class="item-card">
            <div class="item-header">
                <div class="item-name">${item.name}</div>
                <div class="item-price">$${item.price.toFixed(2)}</div>
            </div>
            <div class="item-description">${item.description}</div>
            <div class="item-actions">
                <button class="btn btn-edit" onclick="editItem('${item._id}')">✏️ Edit</button>
                <button class="btn btn-delete" onclick="deleteItem('${item._id}')">🗑️ Delete</button>
            </div>
        </div>
    `).join('');
}

// Create new item
async function createItem(itemData) {
    try {
        const response = await fetch(API_URL, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(itemData)
        });

        if (response.ok) {
            resetForm();
            loadItems();
            alert('✅ Item added successfully!');
        }
    } catch (error) {
        console.error('Error creating item:', error);
        alert('❌ Error adding item');
    }
}

// Edit item
async function editItem(id) {
    try {
        const response = await fetch(`${API_URL}/${id}`);
        const item = await response.json();

        document.getElementById('itemId').value = item._id;
        document.getElementById('name').value = item.name;
        document.getElementById('description').value = item.description;
        document.getElementById('price').value = item.price;

        editMode = true;
        currentItemId = id;
        formTitle.textContent = 'Edit Item';
        submitBtn.textContent = 'Update Item';
        cancelBtn.style.display = 'inline-block';

        window.scrollTo({ top: 0, behavior: 'smooth' });
    } catch (error) {
        console.error('Error loading item:', error);
    }
}

// Update item
async function updateItem(id, itemData) {
    try {
        const response = await fetch(`${API_URL}/${id}`, {
            method: 'PUT',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(itemData)
        });

        if (response.ok) {
            resetForm();
            loadItems();
            alert('✅ Item updated successfully!');
        }
    } catch (error) {
        console.error('Error updating item:', error);
        alert('❌ Error updating item');
    }
}

// Delete item
async function deleteItem(id) {
    if (!confirm('Are you sure you want to delete this item?')) return;

    try {
        const response = await fetch(`${API_URL}/${id}`, {
            method: 'DELETE'
        });

        if (response.ok) {
            loadItems();
            alert('✅ Item deleted successfully!');
        }
    } catch (error) {
        console.error('Error deleting item:', error);
        alert('❌ Error deleting item');
    }
}

// Reset form
function resetForm() {
    itemForm.reset();
    document.getElementById('itemId').value = '';
    editMode = false;
    currentItemId = null;
    formTitle.textContent = 'Add New Item';
    submitBtn.textContent = 'Add Item';
    cancelBtn.style.display = 'none';
}
