
let wishlistLoggedIn = false;
let wishlistReady = false;
let wishlistProducts = [];

// SHOW PEHNAWA TOAST
let toastTimer;

function showToast(message, type = "success") {
    const toast = document.getElementById("pehnawa-toast");
    const icon = document.getElementById("toast-icon");
    const text = document.getElementById("toast-message");

    if (!toast || !icon || !text) return;

    text.textContent = message;

    icon.className = type === "error"
        ? "fa-solid fa-circle-exclamation"
        : type === "heart"
        ? "fa-solid fa-heart"
        : "fa-solid fa-circle-check";

    clearTimeout(toastTimer);

    toast.classList.add("show");

    toastTimer = setTimeout(function() {
        toast.classList.remove("show");
    }, 2500);
}


// GET WISHLIST
function getWishlist() {
    try {
        const wishlist = JSON.parse(
            localStorage.getItem("pehnawaWishlist") || "[]"
        );

        return [...new Set(wishlist.map(String))];
    } catch (error) {
        console.error("Wishlist loading error:", error);
        return [];
    }
}

// SAVE WISHLIST
function saveWishlist(wishlist) {
    localStorage.setItem(
        "pehnawaWishlist",
        JSON.stringify(wishlist.map(String))
    );
}


// UPDATE HEADER WISHLIST COUNT
function updateWishlistCount() {

    const countElement = document.getElementById("wish_count");

    if (!countElement) return;

    if (!wishlistReady) {
        return;
    }

    countElement.textContent = wishlistLoggedIn
        ? getWishlist().length
        : 0;
}

// CHANGE HEART APPEARANCE
function setHeart(button, selected) {
    const icon = button.querySelector("i");

    button.classList.toggle("active", selected);
    button.classList.toggle("liked", selected);

    if (icon) {
        icon.classList.toggle("fa-solid", selected);
        icon.classList.toggle("fa-regular", !selected);
    }
}

// ADD OR REMOVE A WISHLIST PRODUCT
function toggleWishlist(button, productId) {
    if (!wishlistReady) {
        console.log("Please wait. Checking login status.");
        return;
    }

   if (!wishlistLoggedIn) {
    showToast("Please login to add products to your wishlist.", "error");

    setTimeout(function() {
        window.location.href = "login.html";
    }, 1800);

    return;
}

    if (!productId) {
        console.error("Product ID is missing!");
        return;
    }

    productId = String(productId);

    let wishlist = getWishlist();

    if (wishlist.includes(productId)) {
        wishlist = wishlist.filter(id => id !== productId);
        setHeart(button, false);
    } else {
        wishlist.push(productId);
        setHeart(button, true);
    }

    saveWishlist(wishlist);
    showToast(
    wishlist.includes(productId)
        ? "Product added to your wishlist!"
        : "Product removed from your wishlist!",
    wishlist.includes(productId) ? "heart" : "success"
);
    updateWishlistCount();

    if (document.getElementById("wishlist-drawer")?.classList.contains("open")) {
        renderWishlistDrawer();
    }
}

// RESTORE HEARTS
function loadWishlistHearts() {
    const wishlist = getWishlist();

    document.querySelectorAll(".wishlist-btn, .wishlist").forEach(button => {
        const productId = String(button.dataset.productId || "");
        setHeart(
            button,
            wishlistLoggedIn && wishlist.includes(productId)
        );
    });
}


// CHECK LOGIN STATUS AND LOAD WISHLIST
function initializeWishlist() {

    wishlistLoggedIn = false;
    wishlistReady = false;

    fetch("user_status.jsp", {
        cache: "no-store",
        credentials: "same-origin"
    })

    .then(response => {

        if (!response.ok) {
            throw new Error("Login verification failed");
        }

        return response.text();

    })

    .then(data => {

        wishlistLoggedIn = data.trim().startsWith("IN|");
        wishlistReady = true;

        loadWishlistHearts();
        updateWishlistCount();

    })

    .catch(error => {

        console.error("Wishlist error:", error);

        wishlistLoggedIn = false;
        wishlistReady = true;

        loadWishlistHearts();
        updateWishlistCount();

    });
}
// OPEN DRAWER
function openWishlist(event) {
    if (event) event.preventDefault();

    document.getElementById("wishlist-drawer")?.classList.add("open");
    document.getElementById("wishlist-overlay")?.classList.add("show");

    renderWishlistDrawer();
}

// CLOSE DRAWER
function closeWishlist() {
    document.getElementById("wishlist-drawer")?.classList.remove("open");
    document.getElementById("wishlist-overlay")?.classList.remove("show");
}

// UPDATE TOTAL AMOUNT
function updateWishlistTotal(products) {
    const totalElement = document.getElementById("wishlist-total");
    const addAllButton = document.getElementById("wishlist-add-all");

    const total = products.reduce(
        (sum, product) => sum + (Number(product.price) || 0),
        0
    );

    if (totalElement) {
        totalElement.textContent =
            "Rs. " + total.toLocaleString("en-PK");
    }

    if (addAllButton) {
        addAllButton.disabled = products.length === 0;
    }
}

// DISPLAY WISHLIST PRODUCTS
function renderWishlistDrawer() {
    const container = document.getElementById("wishlist-items");

    if (!container) return;

    const wishlist = getWishlist();

    wishlistProducts = [];
    updateWishlistTotal([]);

    if (wishlist.length === 0) {
        container.innerHTML = `
            <div class="wishlist-empty">
                <i class="fa-regular fa-heart"></i>
                <h3>Your Wishlist is Empty</h3>
                <p>Save your favourite styles here!</p>
            </div>
        `;
        return;
    }

    container.innerHTML =
        `<p class="wishlist-loading">Loading wishlist...</p>`;

    fetch(
        "wishlist_products.jsp?ids=" +
        encodeURIComponent(wishlist.join(",")),
        { cache: "no-store" }
    )
        .then(response => {
            if (!response.ok) {
                throw new Error("Could not load wishlist");
            }
            return response.json();
        })
        .then(products => {
            // Only show products still present in the wishlist
            const currentIds = getWishlist();

            wishlistProducts = products.filter(product =>
                currentIds.includes(String(product.id))
            );

            if (wishlistProducts.length === 0) {
                container.innerHTML = `
                    <div class="wishlist-empty">
                        <i class="fa-regular fa-heart"></i>
                        <h3>Your Wishlist is Empty</h3>
                    </div>
                `;
                updateWishlistTotal([]);
                return;
            }

            container.innerHTML = wishlistProducts.map(product => `
                <div class="wishlist-item">
                    <img
                        src="${escapeWishlistHTML(product.image)}"
                        alt="${escapeWishlistHTML(product.name)}"
                    >

                    <div class="wishlist-item-info">
                        <h3>${escapeWishlistHTML(product.name)}</h3>
                        <p>
                            Rs. ${Number(product.price).toLocaleString("en-PK")}
                        </p>
                    </div>

                    <button
                        class="remove-wishlist"
                        type="button"
                        onclick="removeWishlistItem('${escapeWishlistHTML(product.id)}')"
                        aria-label="Remove product"
                    >
                        <i class="fa-solid fa-trash"></i>
                    </button>
                </div>
            `).join("");

            updateWishlistTotal(wishlistProducts);
        })
        .catch(error => {
            console.error(error);
            container.innerHTML =
                "<p>Unable to load wishlist. Please try again.</p>";
            updateWishlistTotal([]);
        });
}

// ESCAPE HTML
function escapeWishlistHTML(value) {
    return String(value ?? "").replace(/[&<>"']/g, char => ({
        "&": "&amp;",
        "<": "&lt;",
        ">": "&gt;",
        '"': "&quot;",
        "'": "&#39;"
    })[char]);
}

// REMOVE A PRODUCT
function removeWishlistItem(productId) {
    let wishlist = getWishlist();

    wishlist = wishlist.filter(id => id !== String(productId));

    saveWishlist(wishlist);
    updateWishlistCount();
    loadWishlistHearts();
    renderWishlistDrawer();
    showToast("Product removed from your wishlist!", "success");
}

// ADD ALL WISHLIST PRODUCTS TO BAG
async function addAllToBag() {
    const button = document.getElementById("wishlist-add-all");

    if (!wishlistLoggedIn) {
        showToast("Please login to add products to your bag.", "error");

setTimeout(function() {
    window.location.href = "login.html";
}, 1800);
        return;
    }

    if (!wishlistProducts.length) {
        alert("Your wishlist is empty.");
        return;
    }

    const originalText = button
        ? button.innerHTML
        : "";

    if (button) {
        button.disabled = true;
        button.innerHTML =
            '<i class="fa-solid fa-spinner fa-spin"></i> Adding...';
    }

    try {
        const formData = new URLSearchParams();
        formData.append("bulk", "1");

        wishlistProducts.forEach(product => {
            formData.append("product", product.name);
        });

        const response = await fetch("add_to_cart.jsp", {
            method: "POST",
            headers: {
                "Content-Type": "application/x-www-form-urlencoded"
            },
            body: formData.toString(),
            credentials: "same-origin"
        });

        if (!response.ok) {
            throw new Error("Could not add products to bag.");
        }

        const result = (await response.text()).trim();

        if (result !== "success") {
            throw new Error(result || "The products could not be added.");
        }

        showToast("All wishlist products added to your bag!");

        closeWishlist();

    } catch (error) {
        console.error("Add all to bag error:", error);
        showToast("Unable to add products to bag. Please try again.");
    } finally {
        if (button) {
            button.disabled = false;
            button.innerHTML = originalText;
        }
    }
}

// INITIALIZE
document.addEventListener("DOMContentLoaded", function() {
    initializeWishlist();
});
