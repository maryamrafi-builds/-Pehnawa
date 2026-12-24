
function filterProducts(category, button) {
    const products = document.querySelectorAll(".product-card");
    let count = 0;

    products.forEach(function(product) {
        if (
            category === "all" ||
            product.dataset.category === category
        ) {
            product.style.display = "";
            count++;
        } else {
            product.style.display = "none";
        }
    });

    // Change the active category button
    document.querySelectorAll(".category-btn").forEach(
        function(btn) {
            btn.classList.remove("active");
        }
    );

    button.classList.add("active");

    // Update the product count
    const productCount = document.getElementById("product-count");

    if (productCount) {
        productCount.textContent =
            count + (count === 1 ? " Product" : " Products");
    }
}

document.addEventListener("DOMContentLoaded", function() {
    const products = document.querySelectorAll(".product-card");

    products.forEach(function(product) {
        product.classList.add("reveal");
    });

    const observer = new IntersectionObserver(
        function(entries) {
            entries.forEach(function(entry) {
                if (entry.isIntersecting) {
                    entry.target.classList.add("visible");
                    observer.unobserve(entry.target);
                }
            });
        },
        {
            threshold: 0.1
        }
    );

    products.forEach(function(product) {
        observer.observe(product);
    });
});



function addToBag(productName) {

    // First check whether the user is logged in
    fetch("user_status.jsp", {
        cache: "no-store"
    })
    .then(function(response) {
        if (!response.ok) {
            throw new Error("Unable to check login status");
        }
        return response.text();
    })
    .then(function(data) {

        data = data.trim();

        // USER IS NOT LOGGED IN
        if (!data.startsWith("IN|")) {

            showToast("Please login first to add products to your bag!");

            setTimeout(function() {
                window.location.href = "login.html";
            }, 1500);

            return;
        }

        // USER IS LOGGED IN: ADD PRODUCT TO CART
        return fetch("add_to_cart.jsp?product=" + encodeURIComponent(productName), {
            cache: "no-store"
        });
    })
    .then(function(response) {

        // Stop if user was redirected or no cart request was made
        if (!response) return;

        if (!response.ok) {
            throw new Error("Failed to add product to cart");
        }

        return fetch("cart_count.jsp", {
            cache: "no-store"
        });
    })
    .then(function(response) {

        if (!response) return;

        if (!response.ok) {
            throw new Error("Failed to update cart count");
        }

        return response.text();
    })
    .then(function(count) {

        if (count === undefined) return;

        const cartCount = document.getElementById("cart_count");

        if (cartCount) {
            cartCount.textContent = count.trim();
        }

        showToast(productName + " added to your bag!");

        window.scrollTo({
            top: 0,
            behavior: "smooth"
        });

    })
    .catch(function(error) {
        console.error("Cart error:", error);
        showToast("Something went wrong. Please try again.");
    });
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

function updateAccountStatus() {

    const accountLink = document.getElementById("account-link");

    const profileName = document.getElementById("profile-name");

    const profileEmail = document.getElementById("profile-email");

    const profileAvatar = document.getElementById("profile-avatar");

    const profileMenu = document.getElementById("profile-menu");

    if (!accountLink) return;

    fetch("user_status.jsp", {
        cache: "no-store"
    })

    .then(response => {

        if (!response.ok) {
            throw new Error("Could not load account status");
        }

        return response.text();

    })

    .then(data => {

        data = data.trim();

        /* USER IS LOGGED IN */

        if (data.startsWith("IN|")) {

            const parts = data.split("|");

            const userName = parts[1] || "";

            const userEmail = parts[2] || "";

            const initial = userName.trim()
                ? userName.trim().charAt(0).toUpperCase()
                : "U";


            // Update the existing user icon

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


            // Update dropdown information

            if (profileName) {
                profileName.textContent = userName;
            }

            if (profileEmail) {
                profileEmail.textContent = userEmail;
            }

            if (profileAvatar) {
                profileAvatar.textContent = initial;
            }

        }

        /* USER IS NOT LOGGED IN */

        else {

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

    updateAccountStatus();

});

/* 3D PRODUCT CARD TILT */

document.addEventListener("DOMContentLoaded", () => {

    const cards = document.querySelectorAll(".title-card");

    console.log("3D cards found:", cards.length);

    cards.forEach(card => {

        card.addEventListener("mousemove", (e) => {

            const rect = card.getBoundingClientRect();

            const x = e.clientX - rect.left;
            const y = e.clientY - rect.top;

            const centerX = x / rect.width;
            const centerY = y / rect.height;

            const rotateY = (centerX - 0.5) * 25;
            const rotateX = (0.5 - centerY) * 25;

            card.style.transition = "none";

            card.style.setProperty("--rotate-x", rotateX + "deg");
            card.style.setProperty("--rotate-y", rotateY + "deg");
            card.style.setProperty("--lift", "-8px");

            card.style.setProperty("--glare-x", centerX * 100 + "%");
            card.style.setProperty("--glare-y", centerY * 100 + "%");
            card.style.setProperty("--glare-opacity", "1");

        });

        card.addEventListener("mouseleave", () => {

            card.style.transition = "transform 0.5s ease";

            card.style.setProperty("--rotate-x", "0deg");
            card.style.setProperty("--rotate-y", "0deg");
            card.style.setProperty("--lift", "0px");

            card.style.setProperty("--glare-opacity", "0");

        });

    });

});
// 3D PRODUCT CARD ROTATION

document.addEventListener("DOMContentLoaded", () => {

    const cards = document.querySelectorAll(".title-card");

    console.log("Cards found:", cards.length);

    cards.forEach(card => {

        card.addEventListener("mousemove", (e) => {

            const rect = card.getBoundingClientRect();

            const x = e.clientX - rect.left;
            const y = e.clientY - rect.top;

            const centerX = (x / rect.width) - 0.5;
            const centerY = (y / rect.height) - 0.5;

            const rotateY = centerX * 25;
            const rotateX = -centerY * 25;

            card.style.transform =
                `perspective(1000px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) scale(1.04)`;

        });

        card.addEventListener("mouseleave", () => {

            card.style.transform =
                "perspective(1000px) rotateX(0deg) rotateY(0deg) scale(1)";

        });

    });

});
