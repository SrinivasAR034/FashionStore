<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Products - Fashion Store</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>tailwind.config = { theme: { extend: { fontFamily: { sans: ['Inter', 'sans-serif'] } } } }</script>
    <style>
        .card-hover:hover { transform: translateY(-8px); box-shadow: 0 20px 40px rgba(0,0,0,0.12); }
        .img-zoom:hover img { transform: scale(1.08); }
    </style>
</head>
<body class="font-sans bg-gray-50 text-gray-800 flex flex-col min-h-screen">
    <jsp:include page="components/navbar.jsp" />

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">

        <!-- Page Header -->
        <div class="mb-6">
            <c:choose>
                <c:when test="${not empty searchQuery}">
                    <h1 class="text-2xl md:text-3xl font-bold text-gray-900">Search results for "<span class="text-indigo-600">${searchQuery}</span>"</h1>
                    <p class="text-gray-500 mt-1">${fn:length(products)} product(s) found</p>
                </c:when>
                <c:otherwise>
                    <h1 class="text-2xl md:text-3xl font-bold text-gray-900">All Products</h1>
                    <p class="text-gray-500 mt-1">Browse our premium fashion collection</p>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Category Filter Pills -->
        <div class="flex flex-wrap items-center gap-3 mb-8">
            <span class="text-sm font-medium text-gray-500 mr-1">Filter:</span>
            <a href="${pageContext.request.contextPath}/products" 
               class="px-4 py-2 rounded-full text-sm font-medium transition-all duration-200 
                      ${empty param.category ? 'bg-indigo-600 text-white shadow-md shadow-indigo-600/20' : 'bg-white text-gray-600 border border-gray-200 hover:border-indigo-300 hover:text-indigo-600'}">
                All
            </a>
            <a href="${pageContext.request.contextPath}/products?category=1" 
               class="px-4 py-2 rounded-full text-sm font-medium transition-all duration-200 
                      ${param.category == '1' ? 'bg-indigo-600 text-white shadow-md shadow-indigo-600/20' : 'bg-white text-gray-600 border border-gray-200 hover:border-indigo-300 hover:text-indigo-600'}">
                👔 Men
            </a>
            <a href="${pageContext.request.contextPath}/products?category=2" 
               class="px-4 py-2 rounded-full text-sm font-medium transition-all duration-200 
                      ${param.category == '2' ? 'bg-indigo-600 text-white shadow-md shadow-indigo-600/20' : 'bg-white text-gray-600 border border-gray-200 hover:border-indigo-300 hover:text-indigo-600'}">
                👗 Women
            </a>
            <a href="${pageContext.request.contextPath}/products?category=3" 
               class="px-4 py-2 rounded-full text-sm font-medium transition-all duration-200 
                      ${param.category == '3' ? 'bg-indigo-600 text-white shadow-md shadow-indigo-600/20' : 'bg-white text-gray-600 border border-gray-200 hover:border-indigo-300 hover:text-indigo-600'}">
                🧸 Kids
            </a>
        </div>

        <!-- Products Grid -->
        <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-6">
            <c:forEach var="product" items="${products}">
                <c:set var="imgUrl" value="${product.imageUrl}" />
                <c:if test="${not fn:startsWith(imgUrl, 'http')}">
                    <c:set var="imgUrl" value="${pageContext.request.contextPath}/${product.imageUrl}" />
                </c:if>
                <div class="group bg-white border border-gray-100 rounded-2xl overflow-hidden shadow-sm card-hover transition-all duration-500">
                    <!-- Image -->
                    <div class="relative overflow-hidden img-zoom">
                        <a href="${pageContext.request.contextPath}/product-details?id=${product.productId}">
                            <img src="${imgUrl}" alt="${product.productName}" 
                                 class="w-full h-64 object-cover transition-transform duration-700"
                                 onerror="this.src='https://placehold.co/400x500/e2e8f0/64748b?text=Image'">
                        </a>
                        <c:if test="${product.discountPrice > 0}">
                            <span class="absolute top-3 left-3 px-2.5 py-1 bg-red-500 text-white text-xs font-bold rounded-full shadow">
                                SALE
                            </span>
                        </c:if>
                        <c:if test="${product.stockQuantity <= 5 && product.stockQuantity > 0}">
                            <span class="absolute top-3 right-3 px-2.5 py-1 bg-amber-500 text-white text-xs font-bold rounded-full shadow">
                                Few Left
                            </span>
                        </c:if>
                    </div>
                    <!-- Info -->
                    <div class="p-4">
                        <p class="text-xs text-indigo-600 font-semibold uppercase tracking-wider mb-1">${product.brand}</p>
                        <h3 class="text-sm font-semibold text-gray-800 mb-2 line-clamp-1">
                            <a href="${pageContext.request.contextPath}/product-details?id=${product.productId}" class="hover:text-indigo-600 transition-colors">
                                ${product.productName}
                            </a>
                        </h3>
                        <div class="flex items-center gap-2 mb-3">
                            <c:choose>
                                <c:when test="${product.discountPrice > 0}">
                                    <span class="text-lg font-bold text-gray-900">₹${product.discountPrice}</span>
                                    <span class="text-sm text-gray-400 line-through">₹${product.price}</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="text-lg font-bold text-gray-900">₹${product.price}</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="flex gap-2">
                            <a href="${pageContext.request.contextPath}/product-details?id=${product.productId}" 
                               class="flex-1 text-center py-2 text-sm font-medium border border-gray-200 text-gray-700 hover:border-indigo-600 hover:text-indigo-600 rounded-lg transition-all duration-200">
                                View
                            </a>
                            <form action="${pageContext.request.contextPath}/cart" method="POST" class="flex-1">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="productId" value="${product.productId}">
                                <button type="submit" 
                                        class="w-full py-2 text-sm font-semibold bg-indigo-600 hover:bg-indigo-700 text-white rounded-lg transition-all duration-200 hover:shadow-lg hover:shadow-indigo-600/20">
                                    Add to Cart
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>

        <!-- Empty State -->
        <c:if test="${empty products}">
            <div class="text-center py-20">
                <span class="text-6xl block mb-4">🔍</span>
                <h3 class="text-xl font-semibold text-gray-700 mb-2">No products found</h3>
                <p class="text-gray-500 mb-6">Try adjusting your search or filters</p>
                <a href="${pageContext.request.contextPath}/products" 
                   class="inline-flex px-6 py-3 bg-indigo-600 hover:bg-indigo-700 text-white font-semibold rounded-full transition-all shadow-lg">
                    Browse All Products
                </a>
            </div>
        </c:if>
    </div>

    <jsp:include page="components/footer.jsp" />
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
