

function toggleWishlist(button, productId) {
    if (!productId) {
        console.error("A unique product ID is required.");
        return;
    }

    let wishlist = getWishlist();

    const icon = button.querySelector("i");

    if (wishlist.includes(productId)) {
        // Remove product from wishlist
        wishlist = wishlist.filter(function(id) {
            return id !== productId;
        });

        button.classList.remove("active", "liked");

        if (icon) {
            icon.classList.remove("fa-solid");
            icon.classList.add("fa-regular");
        }

    } else {
        // Add product to wishlist
        wishlist.push(productId);

        button.classList.add("active", "liked");

        if (icon) {
            icon.classList.remove("fa-regular");
            icon.classList.add("fa-solid");
        }
    }

    localStorage.setItem(
        "pehnawaWishlist",
        JSON.stringify(wishlist)
    );

    updateWishlistCount();
}


/* Update the wishlist number in the header */

function updateWishlistCount() {
    const wishCount = document.getElementById("wish_count");

    if (!wishCount) return;

    wishCount.textContent = getWishlist().length;
}


/* Restore selected hearts when the page opens */

function loadWishlistHearts() {
    const wishlist = getWishlist();

    document.querySelectorAll(".wishlist-btn").forEach(
        function(button) {
            // Read the product ID from the onclick attribute
            const onclickText = button.getAttribute("onclick") || "";

            const match = onclickText.match(
                /toggleWishlist\(this,\s*['"]([^'"]+)['"]\)/
            );

            if (!match) return;

            const productId = match[1];
            const selected = wishlist.includes(productId);
            const icon = button.querySelector("i");

            button.classList.toggle("active", selected);
            button.classList.toggle("liked", selected);

            if (icon) {
                icon.classList.toggle("fa-solid", selected);
                icon.classList.toggle("fa-regular", !selected);
            }
        }
    );
}

/* 2. SCROLL REVEAL ANIMATION
*/

document.documentElement.classList.add("js");

const revealElements = document.querySelectorAll(".reveal");

const observer = new IntersectionObserver(

    function(entries) {

        entries.forEach(function(entry) {

            if (entry.isIntersecting) {

                entry.target.classList.add("show");

                observer.unobserve(entry.target);
            }

        });

    },

    {
        threshold: 0.15
    }

);

revealElements.forEach(function(element) {

    observer.observe(element);

});
function addToCart(productName) {

    window.location.href =
        "add_to_cart.jsp?product=" +
        encodeURIComponent(productName);

}
function updateCartCount() {

    const cartCount = document.getElementById("cart_count");

    if (!cartCount) return;

    fetch("cart_count.jsp", {
        cache: "no-store"
    })

     .then(function(response) {
            if (!response.ok) {
                throw new Error("Could not load cart count");
            }

            return response.text();
        })
        .then(function(count) {
            cartCount.textContent = count.trim();
        })
        .catch(function(error) {
            console.error("Cart count error:", error);
        });
}
function getWishlist() {
    try {
        const wishlist = JSON.parse(
            localStorage.getItem("pehnawaWishlist") || "[]"
        );

        return Array.isArray(wishlist) ? wishlist : [];

    } catch (error) {
        console.error("Could not read wishlist:", error);
        return [];
    }
}

// user accont dropdown

function updateAccountStatus() {

    console.log("Homepage account function is running");

    const accountLink = document.getElementById("account-link");
    const profileName = document.getElementById("profile-name");
    const profileEmail = document.getElementById("profile-email");
    const profileAvatar = document.getElementById("profile-avatar");
    const profileMenu = document.getElementById("profile-menu");

    if (!accountLink) return;

    fetch("user_status.jsp", { cache: "no-store" })

        .then(response => {

            if (!response.ok) {
                throw new Error("Could not load account status");
            }

            return response.text();

        })

        .then(data => {

            console.log("Homepage user status:", data);

            data = data.trim();

            if (data.startsWith("IN|")) {

                const parts = data.split("|");

                const userName = parts[1] || "";
                const userEmail = parts[2] || "";

                const initial = userName.trim()
                    ? userName.trim().charAt(0).toUpperCase()
                    : "U";

                accountLink.textContent = initial;
                accountLink.classList.add("profile-circle");
                accountLink.dataset.loggedIn = "true";

                Object.assign(accountLink.style, {
                    width: "30px",
                    height: "30px",
                    minWidth: "30px",
                    display: "inline-flex",
                    alignItems: "center",
                    justifyContent: "center",
                    backgroundColor: "#245C56",
                    color: "#ffffff",
                    borderRadius: "50%",
                    padding: "0",
                    fontSize: "14px",
                    fontWeight: "bold",
                    lineHeight: "1",
                    textDecoration: "none",
                    boxSizing: "border-box"
                });

                accountLink.href = "login.html";
                accountLink.title = "My Profile";

                if (profileName) profileName.textContent = userName;
                if (profileEmail) profileEmail.textContent = userEmail;
                if (profileAvatar) profileAvatar.textContent = initial;

            } else {

                accountLink.innerHTML =
                    '<i class="fa-regular fa-user"></i>';

                accountLink.classList.remove("profile-circle");
                accountLink.dataset.loggedIn = "false";
                accountLink.removeAttribute("style");

                accountLink.href = "login.html";
                accountLink.title = "Login";

                if (profileMenu) {
                    profileMenu.classList.remove("show");
                }

            }

        })

        .catch(error => {
            console.error("Account status error:", error);
        });

}



/* =================================
   7. DROPDOWN CLICK FUNCTIONALITY
================================= */

document.addEventListener("DOMContentLoaded", function() {

    const accountLink = document.getElementById("account-link");

    const profileMenu = document.getElementById("profile-menu");

    if (!accountLink || !profileMenu) return;


    // Open menu when logged-in user clicks icon

    accountLink.addEventListener("click", function(event) {

        if (accountLink.dataset.loggedIn === "true") {

            event.preventDefault();

            event.stopPropagation();

            profileMenu.classList.toggle("show");

        }

    });


    // Close menu when user clicks outside

    document.addEventListener("click", function(event) {

        if (
            !profileMenu.contains(event.target) &&
            !accountLink.contains(event.target)
        ) {

            profileMenu.classList.remove("show");

        }

    });

});


/*
   8. INITIALIZE PAGE
 */

document.addEventListener("DOMContentLoaded", function() {

    updateCartCount();

    updateWishlistCount();

    updateAccountStatus();

});

// cursor effect animation
const dot = document.querySelector(".cursor-dot");
const outline = document.querySelector(".cursor-outline");

let mouseX = 0;
let mouseY = 0;

let outlineX = 0;
let outlineY = 0;

// Track mouse movement
document.addEventListener("mousemove", (e) => {

    mouseX = e.clientX;
    mouseY = e.clientY;

    dot.style.left = mouseX + "px";
    dot.style.top = mouseY + "px";

});

// Smooth trailing animation
function animateCursor() {

    outlineX += (mouseX - outlineX) * 0.15;
    outlineY += (mouseY - outlineY) * 0.15;

    outline.style.left = outlineX + "px";
    outline.style.top = outlineY + "px";

    requestAnimationFrame(animateCursor);
}

animateCursor();

// Hover effect
document.querySelectorAll("a, button, .product-card").forEach(item => {

    item.addEventListener("mouseenter", () => {
        outline.classList.add("hover");
    });

    item.addEventListener("mouseleave", () => {
        outline.classList.remove("hover");
    });

});

// 3D PRODUCT CARD MOVEMENT

const cards = document.querySelectorAll(".product-card");

cards.forEach(card => {

    card.addEventListener("mousemove", (e) => {

        const rect = card.getBoundingClientRect();

        const x = e.clientX - rect.left;
        const y = e.clientY - rect.top;

        const centerX = (x / rect.width) - 0.5;
        const centerY = (y / rect.height) - 0.5;

        const rotateY = centerX * 25;
        const rotateX = -centerY * 25;

        // Rotate the WHOLE outer card
        card.style.transform =
            `perspective(1000px)
             rotateX(${rotateX}deg)
             rotateY(${rotateY}deg)
             translateY(-12px)`;

        // Move light reflection
        card.style.setProperty("--glare-x", (x / rect.width) * 100 + "%");
        card.style.setProperty("--glare-y", (y / rect.height) * 100 + "%");
        card.style.setProperty("--glare-opacity", "1");

    });

    card.addEventListener("mouseleave", () => {

        card.style.transform =
            "perspective(1000px) rotateX(0deg) rotateY(0deg) translateY(0px)";

        card.style.setProperty("--glare-opacity", "0");

    });

});
