<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Category Management</title>
    
    <!-- bootstrap css link -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
     integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    
    <!-- icon library -->
    <script src="https://kit.fontawesome.com/094c1a5071.js" crossorigin="anonymous"></script>
    
    <!-- SweetAlert2 CSS -->
	<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">

   	<style>
   	 /* css for sidebar start */
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');
    
    ::after,
	::before {
	    box-sizing: border-box;
	    margin: 0;
	    padding: 0;
	}
	
	a {
	    text-decoration: none;
	}
	
	li {
	    list-style: none;
	}
	
	h1 {
	    font-weight: 600;
	    font-size: 1.5rem;
	}
	
	body {
	    font-family: 'Poppins', sans-serif;
	}
	
	.wrapper {
	    display: flex;
	}
	
	#sidebar {
	    width: 260px; /* Set the default expanded width */
	    min-width: 260px; /* Set the default expanded width */
	    z-index: 1000;
	    transition: all .25s ease-in-out;
	    background-color: skyblue;
	    display: flex;
	    flex-direction: column;
	    min-height: 100vh;
	}
	
	#sidebar.collapsed {
	    width: 70px; /* Set the collapsed width */
	    min-width: 70px; /* Set the collapsed width */
	}
	
	.toggle-btn {
	    background-color: transparent;
	    cursor: pointer;
	    border: 0;
	    padding: 1rem 1.5rem;
	}
	
	.toggle-btn i {
	    font-size: 1.5rem;
	    color: #FFF;
	}
	
	.sidebar-logo {
	    margin: auto 0;
	}
	
	.sidebar-logo a {
	    color: #FFF;
	    font-size: 1.15rem;
	    font-weight: 600;
	}
	
	#sidebar.collapsed .sidebar-logo,
	#sidebar.collapsed a.sidebar-link span {
	    display: none;
	}
	
	.sidebar-nav {
	    padding: 2rem 0;
	    flex: 1 1 auto;
	}
	
	a.sidebar-link {
	    padding: .625rem 1.625rem;
	    color: #FFF;
	    display: block;
	    font-size: 0.9rem;
	    white-space: nowrap;
	    border-left: 3px solid transparent;
	}
	
	.sidebar-link i {
	    font-size: 1.1rem;
	    margin-right: .75rem;
	}
	
	a.sidebar-link:hover {
	    background-color: rgba(255, 255, 255, .075);
	    border-left: 3px solid #3b7ddd;
	}
	
	.sidebar-item {
	    position: relative;
	}
	
	#sidebar.collapsed .sidebar-item .sidebar-dropdown {
	    position: absolute;
	    top: 0;
	    left: 70px;
	    background-color: #0e2238;
	    padding: 0;
	    min-width: 15rem;
	    display: none;
	}
	
	#sidebar.collapsed .sidebar-item:hover .has-dropdown+.sidebar-dropdown {
	    display: block;
	    max-height: 15em;
	    width: 100%;
	    opacity: 1;
	}
	
	#sidebar:not(.collapsed) .sidebar-link[data-bs-toggle="collapse"]::after {
	    border: solid;
	    border-width: 0 .075rem .075rem 0;
	    content: "";
	    display: inline-block;
	    padding: 2px;
	    position: absolute;
	    right: 1.5rem;
	    top: 1.4rem;
	    transform: rotate(-135deg);
	    transition: all .2s ease-out;
	}
	
	#sidebar:not(.collapsed) .sidebar-link[data-bs-toggle="collapse"].collapsed::after {
	    transform: rotate(45deg);
	    transition: all .2s ease-out;
	}
	
	/* css for sidebar end */
	
	.wrapper1 {
		    display: flex;
		}
	
	.main {
		    min-height: 100vh;
		    width: 100%;
		    overflow: auto;
		    transition: all 0.35s ease-in-out;
		    background-color: #DCF2F1;
		}
   	</style>
   	
</head>
<body>
	<div class="wrapper1">
		<div class="wrapper">
		        <aside id="sidebar">
		            <div class="d-flex">
		                <button class="toggle-btn" type="button">
		                    <i class="fa-solid fa-bars"></i>
		                </button>
		                <div class="sidebar-logo">
		                    <a href="#">Online Auction</a>
		                </div>
		            </div>
		            <ul class="sidebar-nav">
		                <li class="sidebar-item">
		                    <a href="#" class="sidebar-link">
		                        <i class="fa-solid fa-user-shield"></i>
		                        <span>Profile</span>
		                    </a>
		                </li>
		                <li class="sidebar-item">
		                    <a href="${pageContext.request.contextPath}/viewDashboard" class="sidebar-link">
		                        <i class="fa-solid fa-tachometer-alt"></i>
		                        <span>Dashboard</span>
		                    </a>
		                </li>
		                <li class="sidebar-item">
		                    <a href="${pageContext.request.contextPath}/viewUsers/1" class="sidebar-link">
		                        <i class="fa-solid fa-user-tie"></i>
		                        <span>User</span>
		                    </a>
		                </li>
		
		                <div class="text-white"><hr></div>
		
		                <li class="sidebar-item">
		                    <a href="${pageContext.request.contextPath}/viewCategories/1" class="sidebar-link">
		                        <i class="fa-solid fa-tags"></i>
		                        <span>Category</span>
		                    </a>
		                </li>
		
		                <li class="sidebar-item">
		                    <a href="#" class="sidebar-link collapsed has-dropdown" data-bs-toggle="collapse"
		                        data-bs-target="#auctionsDropdown" aria-expanded="false" aria-controls="auctionsDropdown">
		                        <i class="fa-solid fa-box"></i>
		                        <span>Items</span>
		                    </a>
		                    <ul id="auctionsDropdown" class="sidebar-dropdown list-unstyled collapse" data-bs-parent="#sidebar">
		                        <li class="sidebar-item">
		                            <a href="#" class="sidebar-link"><i class="fa-solid fa-question-circle"></i>Requested</a>
		                        </li>
		                        <li class="sidebar-item">
		                            <a href="#" class="sidebar-link"><i class="fa-solid fa-check"></i>Accepted</a>
		                        </li>
		                        <li class="sidebar-item">
		                            <a href="#" class="sidebar-link"><i class="fa-solid fa-hourglass-half"></i>Ongoing</a>
		                        </li>
		                        <li class="sidebar-item">
		                            <a href="#" class="sidebar-link"><i class="fa-solid fa-stopwatch"></i>Completed</a>
		                        </li>
		                    </ul>
		                </li>
		
		                <div class="text-white"><hr></div>
		
		                <li class="sidebar-item">
		                    <a href="#" class="sidebar-link collapsed has-dropdown" data-bs-toggle="collapse"
		                        data-bs-target="#historyDropdown" aria-expanded="false" aria-controls="historyDropdown">
		                        <i class="fa-solid fa-gavel"></i>
		                        <span>Auction</span>
		                    </a>
		                    <ul id="historyDropdown" class="sidebar-dropdown list-unstyled collapse" data-bs-parent="#sidebar1">
		                        <li class="sidebar-item">
		                            <a href="#" class="sidebar-link"><i class="fa-solid fa-user-tie"></i>Requested Users</a>
		                        </li>
		                        <li class="sidebar-item">
		                            <a href="#" class="sidebar-link"><i class="fa-solid fa-filter"></i>First Stage</a>
		                        </li>
		                        <li class="sidebar-item">
		                            <a href="#" class="sidebar-link"><i class="fa-solid fa-hammer"></i>Second Stage</a>
		                        </li>
		                    </ul>
		                </li>
		
		                <div class="text-white"><hr></div>
		
		                <li class="sidebar-item">
		                    <a href="#" class="sidebar-link">
		                        <i class="fa-solid fa-comments"></i>
		                        <span>Feedback</span>
		                    </a>
		                </li>
		            </ul>
		            <div class="sidebar-footer">
		                <a href="#" class="sidebar-link">
		                    <i class="fa-solid fa-sign-out-alt"></i>
		                    <span>Logout</span>
		                </a>
		            </div>
		        </aside>
   			 </div>
			 <div class="main">
			 	<div class="container my-5 px-lg-5 px-md-4 px-3">
                <div class="row">
                    <div class="col-12">
                        <h2 class="mb-4 text-muted">Category Management</h2>
                        
                        
                        <div style="display:flex; flex-direction:column;">
                        	<div class="mb-4">
								<button class="btn float-end addCategory" style="background-color:#b7f2ef; width:300px; height:50px;">
									<i class="fa-solid fa-plus pe-2"></i>Add a New Category
								</button>
							</div>
							
	                        <div>
	                        	<form method="post" action="${pageContext.request.contextPath}/CategorySearch">
								    <div class="input-group mb-4 float-end" style="width:300px; height:50px;">
								        <input type="text" class="form-control" placeholder="Search..." name="searchQuery" required value="<c:if test="${not empty searchQuery}">${searchQuery}</c:if>">
								        <button class="btn"  style="background-color:#b7f2ef;" type="submit">
								            <i class="fa-solid fa-magnifying-glass"></i>
								        </button>
								    </div>
								</form>
	                        </div>
                        </div>
	                        
                        <div class="table-responsive-lg">
                            <table class="table table-hover table-striped">
                                <thead class="thead-dark">
                                    <tr>
                                        <th scope="col" style="background-color: #b7f2ef;">
                                            <div class="px-lg-3 py-lg-2 text-muted">Category ID</div>
                                        </th>
                                        <th scope="col" style="background-color: #b7f2ef;">
                                            <div class="px-lg-3 py-lg-2 text-muted">Category Name</div>
                                        </th>
                                        <th scope="col" style="background-color: #b7f2ef;"  class="text-center">
                                            <div class="px-lg-3 py-lg-2 text-muted">Actions</div>
                                        </th>
                                    </tr>
                                </thead>
                               <c:if test="${not empty categories}">
								    <tbody>
								        <c:forEach var="category" items="${categories}">
								            <tr>
								                <td scope="col">
								                    <div class="px-lg-3 py-lg-2 text-muted">${category.categoryID}</div>
								                </td>
								                <td scope="col">
								                    <div class="px-lg-3 py-lg-2 text-muted">${category.categoryName}</div>
								                </td>
								                <td scope="col" class="text-center">
								                	<button class="btn btn-secondary btn-sm mx-1 my-1 my-lg-0"><i class="fa-solid fa-eye"></i></button>
								                    <button class="btn btn-secondary btn-sm mx-1 my-1 my-lg-0"
													        onclick="dropEditBox('${category.categoryName}')">
													    <i class="fa-solid fa-pen-to-square"></i>
													</button>
													<!-- <button class="btn btn-secondary btn-sm mx-1 my-1 my-lg-0" 
														       onclick="confirmDelete(${category.categoryID}, '${pageContext.request.contextPath}')">
														   <i class="fa-solid fa-trash"></i>
													</button> -->
								                </td>
								            </tr>
								        </c:forEach>
								    </tbody>
								</c:if>
								<c:if test="${empty categories}">
								    <tbody>
								        <tr>
								        	<td colspan="4" class="text-muted text-center">No Categories</td>
								        </tr>
								    </tbody>
								</c:if>
                            </table>
                        </div>
        
                        <!-- Pagination Section -->
						<nav aria-label="Page navigation" class="mt-5">
						    <ul class="pagination justify-content-center">
						        <c:if test="${currentPage > 1}">
						            <li class="page-item">
						                <a class="page-link text-muted" href="<c:url value='/viewCategories/${currentPage - 1}'/>">Previous</a>
						            </li>
						        </c:if>
						
						        <c:forEach var="i" begin="1" end="${totalPages}">
								    <li class="page-item">
								        <a class="page-link text-muted" href="<c:url value='/viewCategories/${i}'/>"
								           style="${currentPage == i ? 'background-color: #b7f2ef;' : ''}">
								            ${i}
								        </a>
								    </li>
								</c:forEach>
						
						        <c:if test="${currentPage < totalPages}">
						            <li class="page-item">
						                <a class="page-link text-muted" href="<c:url value='/viewCategories/${currentPage + 1}'/>">Next</a>
						            </li>
						        </c:if>
						    </ul>
						</nav>
						
                    </div>
                </div>
            </div>
		</div>
	</div>
</body>
	<!-- bootstrap js link -->
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
	 integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
	 
	 
	 <!-- SweetAlert2 JS -->
	 <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
	 
	 
	 <script>
            const hamBurger = document.querySelector(".toggle-btn");

            hamBurger.addEventListener("click", function () {
            	document.querySelector("#sidebar").classList.toggle("collapsed");
            });
    </script>
    
   <script>
	    var categoriesAll = [];
	    <c:forEach var="category" items="${categoryAll}">
	    	categoriesAll.push('${category.categoryName}');
	    </c:forEach>
	</script>
	
   
   <script>
	    // Function to get query parameters from the URL
	    function getQueryParam(param) {
	        const urlParams = new URLSearchParams(window.location.search);
	        return urlParams.get(param);
	    }
	
	    // Check for the 'success' query parameter and show the success message if present
	    if (getQueryParam('success') === 'true') {
	        Swal.fire({
	            icon: 'success',
	            title: 'Category Saved!',
	            text: 'Your new category has been successfully created.',
	        });
	    }
	
	    document.querySelector('.addCategory').addEventListener('click', function() {
	        Swal.fire({
	            title: '<span class="text-muted" style="font-size: 25px;">Create a New Category</span>',
	            html: `
	                <form id="categoryForm">
	                    <input type="text" name="newCategory" class="form-control mb-4" placeholder="Enter category name..." required />
	                    <button type="submit" class="btn btn-success">Save Category</button>
	                    <button type="button" class="btn btn-danger" id="cancelButton">Cancel</button>
	                </form>
	            `,
	            showConfirmButton: false,
	            showCloseButton: true,
	            didOpen: () => {
	                const cancelButton = document.getElementById('cancelButton');
	                cancelButton.addEventListener('click', () => {
	                    Swal.close();
	                });

	                const form = document.getElementById('categoryForm');
	                form.addEventListener('submit', (event) => {
	                    event.preventDefault();

	                    // Get the entered category name
	                    const newCategory = form.newCategory.value.trim().toLowerCase();

	                    // Check if the category already exists (case-insensitive)
	                    const isDuplicate = categoriesAll.some(category => category.toLowerCase() === newCategory);

	                    if (isDuplicate) {
	                        Swal.fire({
	                            icon: 'error',
	                            title: 'Error!',
	                            text: 'This category already exists. Please enter a different name.',
	                        });
	                    } else {
	                        // Redirect to save the category and show the success message after redirect
	                        const formData = new URLSearchParams(new FormData(form)).toString();
	                        window.location.href = '/Auction_Project/SaveCategory/' + formData.split('=')[1];
	                    }
	                });
	            }
	        });
	    });
	</script>
	
	
	<script>
	function getQueryParam(param) {
        const urlParams = new URLSearchParams(window.location.search);
        return urlParams.get(param);
    }
	
	if (getQueryParam('Deletesuccess') === 'true') {
        Swal.fire({
            icon: 'success',
            title: 'Delete Success!',
            text: 'Your category has been successfully deleted.',
        });
    }
	
	    function confirmDelete(categoryID, contextPath) {
	        const swalWithBootstrapButtons = Swal.mixin({
	            customClass: {
	                confirmButton: "btn btn-success",
	                cancelButton: "btn btn-danger"
	            },
	            buttonsStyling: false
	        });
	    	
	        swalWithBootstrapButtons.fire({
	            title: "Are you sure to delete?",
	            text: "You won't be able to revert this!",
	            icon: "warning",
	            showCancelButton: true,
	            confirmButtonText: "Yes, delete it!",
	            cancelButtonText: "No, cancel!",
	            reverseButtons: false
	        }).then((result) => {
	            if (result.isConfirmed) {
	                // If confirmed, redirect to the delete URL with context path
	                window.location.href = contextPath + '/CategoriesDelete/' + categoryID;
	            }
	        });
	    }
	</script>
	
	
	<script>
	function getQueryParam(param) {
        const urlParams = new URLSearchParams(window.location.search);
        return urlParams.get(param);
    }
	
	if (getQueryParam('Editsuccess') === 'true') {
        Swal.fire({
            icon: 'success',
            title: 'Changes Saved!',
            text: 'Your category changes has been successfully saved.',
        });
    }
	
	function dropEditBox(currentCategoryName) {
	    Swal.fire({
	        title: '<span class="text-muted" style="font-size: 25px;">Edit Category Name</span>',
	        html: `
	            <form id="editCategoryForm">
	                <input type="text" name="editedCategory" class="form-control mb-4" placeholder="Enter category name..." required />
	                <button type="submit" class="btn btn-success">Save Changes</button>
	                <button type="button" class="btn btn-danger" id="cancelButton">Cancel</button>
	            </form>
	        `,
	        showConfirmButton: false,
	        showCloseButton: true,
	        didOpen: () => {
	            // Assign the value after opening the Swal popup
	            document.querySelector('input[name="editedCategory"]').value = currentCategoryName;

	            const cancelButton = document.getElementById('cancelButton');
	            cancelButton.addEventListener('click', () => {
	                Swal.close();
	            });

	            const form = document.getElementById('editCategoryForm');
	            form.addEventListener('submit', (event) => {
	                event.preventDefault();

	                const editedCategory = form.editedCategory.value.trim().toLowerCase();
	                const categoryExists = categoriesAll.some(category => category.toLowerCase() === editedCategory);

	                if (categoryExists && editedCategory !== currentCategoryName.toLowerCase()) {
	                    Swal.fire({
	                        icon: 'error',
	                        title: 'Error!',
	                        text: 'This category name already exists. Please enter a different name.',
	                    });
	                } else {
	                    const formData = new URLSearchParams(new FormData(form)).toString();
	                    window.location.href = '/Auction_Project/UpdateCategory/' + currentCategoryName + '/' + encodeURIComponent(formData.split('=')[1]);
	                }
	            });
	        }
	    });
	}
	</script>
   
</html>