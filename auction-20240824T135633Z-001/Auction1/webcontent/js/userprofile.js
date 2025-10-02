document.addEventListener("DOMContentLoaded", function () {
  
    const sidebar = document.querySelector(".sidebar");
    const closeBtn = document.querySelector("#btn");
    const searchBtn = document.querySelector(".bx-search");
    const homeSection = document.getElementById("home-section");
    
    function adjustMarginLeft() {
        if (sidebar.classList.contains("open")) {
            homeSection.classList.add("full");
        } else {
            homeSection.classList.remove("full");
        }
    }

    closeBtn.addEventListener("click", function () {
        sidebar.classList.toggle("open");
        adjustMarginLeft();
        menuBtnChange();
    });
    
    searchBtn.addEventListener("click", function () {
        sidebar.classList.toggle("open");
        adjustMarginLeft();
        menuBtnChange();
    });

    function menuBtnChange() {
        if (sidebar.classList.contains("open")) {
            closeBtn.classList.replace("bx-menu", "bx-menu-alt-right");
        } else {
            closeBtn.classList.replace("bx-menu-alt-right", "bx-menu");
        }
    }

    // Initialize the correct margin-left on page load
    adjustMarginLeft();
});
