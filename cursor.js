
// CUSTOM DUAL CURSOR ANIMATION

document.addEventListener("DOMContentLoaded", () => {

    const dot = document.querySelector(".cursor-dot");
    const outline = document.querySelector(".cursor-outline");

    // Check if cursor elements exist
    if (!dot || !outline) {
        console.log("Cursor elements not found!");
        return;
    }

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

});

const cards = document.querySelectorAll(".title-card");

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
