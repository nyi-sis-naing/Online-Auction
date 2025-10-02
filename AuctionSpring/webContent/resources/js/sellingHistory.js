document.addEventListener('DOMContentLoaded', function() {
    const urlParams = new URLSearchParams(window.location.search);
    const filter = urlParams.get('filter');
    const filterSelect = document.getElementById('filterStatus');
    const cards = Array.from(document.querySelectorAll('.selling-card')); // Updated class name
    let filteredCards = [];
    let itemsPerPage = 6;
    let currentPage = 1;

    // Function to filter cards based on the status
    function filterCards(status) {
        filteredCards = cards.filter(card => {
            return status === 'all' || card.getAttribute('data-status') === status;
        });
        updatePagination(); 
    }

    // Function to show the cards for a specific page
    function showPage(page) {
        const start = (page - 1) * itemsPerPage;
        const end = start + itemsPerPage;

        cards.forEach(card => {
            card.style.display = 'none';
        });

        filteredCards.slice(start, end).forEach(card => {
            card.style.display = 'flex';
        });
    }

    // Function to update the pagination display
    function updatePagination() {
        const totalPages = Math.ceil(filteredCards.length / itemsPerPage);
        currentPage = Math.min(Math.max(1, currentPage), totalPages);
        showPage(currentPage);
    }

    // Set the initial filter based on the URL parameter
    if (filter) {
        filterSelect.value = filter;
    }

    // Initial filtering and pagination update
    filterCards(filterSelect.value);

    // Update the cards displayed when the filter changes
    filterSelect.addEventListener('change', function() {
        filterCards(this.value);
        currentPage = 1; // Reset to the first page after filtering
    });

    // Handle pagination controls
    document.getElementById('next-btn').addEventListener('click', function() {
        if (currentPage * itemsPerPage < filteredCards.length) {
            currentPage++;
            updatePagination();
        }
    });

    document.getElementById('prev-btn').addEventListener('click', function() {
        if (currentPage > 1) {
            currentPage--;
            updatePagination();
        }
    });
});
