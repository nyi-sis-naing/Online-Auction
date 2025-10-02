document.addEventListener('DOMContentLoaded', function() {
  const categoriesContainer = document.querySelector('.categories');
  const categories = Array.from(document.querySelectorAll('.category-card'));
  const totalCategories = categories.length;
  let currentIndex = 0;

  function updateCategoryDisplay() {
    categories.forEach((category, index) => {
      category.style.display = 'none';
    });

    for (let i = 0; i < visibleCategoriesCount(); i++) {
      let index = (currentIndex + i) % totalCategories;
      categories[index].style.display = 'block';
    }
  }

  function visibleCategoriesCount() {
    if (window.innerWidth <= 510) {
      return 1;
    } else if (window.innerWidth <= 768) {
      return 2;
    } else {
      return 3;
    }
  }

  function nextCategory() {
    currentIndex = (currentIndex + 1) % totalCategories;
    updateCategoryDisplay();
  }

  function prevCategory() {
    currentIndex = (currentIndex - 1 + totalCategories) % totalCategories;
    updateCategoryDisplay();
  }

  document.querySelector('.nav-button.next').addEventListener('click', nextCategory);
  document.querySelector('.nav-button.prev').addEventListener('click', prevCategory);

  updateCategoryDisplay();

  window.addEventListener('resize', updateCategoryDisplay);
});
