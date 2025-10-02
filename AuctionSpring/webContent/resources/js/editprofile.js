document.addEventListener("DOMContentLoaded", function () {
    const sidebar = document.querySelector(".sidebar");
    const toggleBtn = document.querySelector("#btn");
    const container = document.getElementById("edit-container");

    function adjustMarginLeft() {
        if (sidebar.classList.contains("open")) {
            container.classList.add("full");
        } else {
            container.classList.remove("full");
        }
    }

    toggleBtn.addEventListener("click", function () {
        sidebar.classList.toggle("open");
        adjustMarginLeft();
        menuBtnChange();
    });

    function menuBtnChange() {
        if (sidebar.classList.contains("open")) {
            toggleBtn.classList.replace("bx-menu", "bx-menu-alt-right");
        } else {
            toggleBtn.classList.replace("bx-menu-alt-right", "bx-menu");
        }
    }

    // Initialize the correct margin-left on page load
    adjustMarginLeft();
});
