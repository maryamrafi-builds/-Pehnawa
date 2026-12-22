
/* =====================================
   PEHNAWA - COMMON SHOPPING CART
===================================== */

// UPDATE CART COUNT
function updateCartCount() {

    const countElement = document.getElementById("cart_count");

    if (!countElement) return;

    fetch("cart_count.jsp", {
        cache: "no-store",
        credentials: "same-origin"
    })
    .then(response => {
        if (!response.ok) {
            throw new Error("Cart count could not load");
        }
        return response.text();
    })
    .then(count => {
        countElement.textContent = count.trim();
    })
    .catch(error => {
        console.error("Cart count error:", error);
    });
}


// OPEN CART
function openCart(event) {

    if (event) event.preventDefault();

    document.getElementById("cart-drawer")?.classList.add("open");
    document.getElementById("cart-overlay")?.classList.add("show");

    loadCartProducts();
}


// CLOSE CART
function closeCart() {

    document.getElementById("cart-drawer")?.classList.remove("open");
    document.getElementById("cart-overlay")?.classList.remove("show");
}


// LOAD PRODUCTS

function loadCartProducts() {

    const container = document.getElementById("cart-items");

    if (!container) return;

    container.innerHTML =
        '<p class="cart-loading">Loading your shopping bag...</p>';

    fetch("cart_product.jsp", {
        cache: "no-store",
        credentials: "same-origin"
    })
    .then(response => {

        if (!response.ok) {
            throw new Error("Could not retrieve cart products");
        }

        return response.json();

    })
    .then(products => {

        if (!Array.isArray(products)) {
            throw new Error("Invalid cart response");
        }

        if (products.length === 0) {

            container.innerHTML = `
                <div class="cart-empty">
                    <i class="fa-solid fa-bag-shopping"></i>
                    <h3>Your Bag is Empty</h3>
                    <p>Discover your favourite styles at Pehnawa!</p>

                    <button type="button" onclick="closeCart()">
                        CONTINUE SHOPPING
                    </button>
                </div>
            `;

            updateCartTotal([]);
            return;
        }

        // DISPLAY CART PRODUCTS
        container.innerHTML = products.map(product => `

            <div class="cart-item">

                <img
                    class="cart-product-img"
                    src="${escapeCartHTML(product.image)}"
                    alt="${escapeCartHTML(product.name)}"
                >

                <div class="cart-item-info">

                    <h3>${escapeCartHTML(product.name)}</h3>

                    <p class="cart-product-price">
                        Rs. ${Number(product.price).toLocaleString("en-PK")}
                    </p>

                </div>

                <button
                    type="button"
                    class="cart-remove-btn"
                    data-product-name="${escapeCartHTML(product.name)}"
                    title="Remove item"
                >
                    <i class="fa-regular fa-trash-can"></i>
                </button>

            </div>

        `).join("");

        // DELETE BUTTON EVENT
        // IMPORTANT: This must be OUTSIDE the template literal.

        container.onclick = function(event) {

            const removeButton =
                event.target.closest(".cart-remove-btn");

            if (!removeButton) return;

            const productName =
                removeButton.dataset.productName;

            removeCartItem(productName);

        };

        updateCartTotal(products);

    })
    .catch(error => {

        console.error("Cart loading error:", error);

        container.innerHTML = `
            <p class="cart-error">
                Unable to load your shopping bag.
                Please refresh and try again.
            </p>
        `;

    });

}



// UPDATE TOTAL
function updateCartTotal(products) {

    const totalElement = document.getElementById("cart-total");

    const total = products.reduce(
        (sum, product) => sum + Number(product.price || 0),
        0
    );

    if (totalElement) {
        totalElement.textContent =
            "Rs. " + total.toLocaleString("en-PK");
    }
}


// ESCAPE HTML
function escapeCartHTML(value) {

    return String(value ?? "").replace(/[&<>"']/g, char => ({
        "&": "&amp;",
        "<": "&lt;",
        ">": "&gt;",
        '"': "&quot;",
        "'": "&#39;"
    })[char]);

}


// INITIALIZE
document.addEventListener("DOMContentLoaded", function() {

    updateCartCount();

});


// CLOSE WITH ESCAPE
document.addEventListener("keydown", function(event) {

    if (event.key === "Escape") {
        closeCart();
    }

});

function removeCartItem(productName) {

    fetch("cart_product.jsp", {
        method: "POST",

        headers: {
            "Content-Type": "application/x-www-form-urlencoded"
        },

        credentials: "same-origin",

        body: "remove=" + encodeURIComponent(productName)
    })

    .then(response => {

        if (!response.ok) {
            throw new Error("Could not remove product");
        }

        return response.json();

    })

    .then(result => {

        if (!result.success) {
            throw new Error("Product removal failed");
        }

        // Reload cart products
        loadCartProducts();

        // Update cart icon count
        updateCartCount();

        showToast("Product removed from your bag!");

    })

    .catch(error => {

        console.error("Remove cart item error:", error);

    });
}

