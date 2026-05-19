<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${product.productName} - Fashion Store</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>tailwind.config = { theme: { extend: { fontFamily: { sans: ['Inter', 'sans-serif'] } } } }</script>
    <style>
        .card-hover:hover { transform: translateY(-6px); box-shadow: 0 16px 32px rgba(0,0,0,0.1); }
        .img-zoom:hover img { transform: scale(1.05); }
    </style>
</head>
<body class="font-sans bg-gray-50 text-gray-800 flex flex-col min-h-screen">
    <jsp:include page="components/navbar.jsp" />

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">

        <!-- Breadcrumb -->
        <nav class="flex items-center gap-2 text-sm text-gray-500 mb-8">
            <a href="${pageContext.request.contextPath}/home" class="hover:text-indigo-600 transition-colors">Home</a>
            <span>›</span>
            <a href="${pageContext.request.contextPath}/products" class="hover:text-indigo-600 transition-colors">Products</a>
            <span>›</span>
            <span class="text-gray-800 font-medium">${product.productName}</span>
        </nav>

        <!-- Product Details Grid -->
        <div class="grid grid-cols-1 lg:grid-cols-2 gap-10 lg:gap-16 mb-16">
            
            <!-- Product Image -->
            <div class="relative">
                <div class="bg-white rounded-2xl overflow-hidden shadow-lg p-4">
                    <c:set var="mainImgUrl" value="${product.imageUrl}" />
                    <c:if test="${not fn:startsWith(mainImgUrl, 'http')}">
                        <c:set var="mainImgUrl" value="${pageContext.request.contextPath}/${product.imageUrl}" />
                    </c:if>
                    <img src="${mainImgUrl}" alt="${product.productName}" 
                         class="w-full h-[400px] md:h-[500px] object-cover rounded-xl"
                         onerror="this.src='https://placehold.co/600x700/e2e8f0/64748b?text=Image'">
                </div>
                <c:if test="${product.discountPrice > 0}">
                    <span class="absolute top-8 left-8 px-4 py-2 bg-red-500 text-white text-sm font-bold rounded-full shadow-lg">
                        SALE
                    </span>
                </c:if>
            </div>

            <!-- Product Info -->
            <div class="flex flex-col justify-center">
                <p class="text-sm text-indigo-600 font-semibold uppercase tracking-widest mb-2">${product.brand}</p>
                <h1 class="text-3xl md:text-4xl font-bold text-gray-900 mb-4">${product.productName}</h1>
                
                <!-- Price -->
                <div class="flex items-baseline gap-3 mb-6">
                    <c:choose>
                        <c:when test="${product.discountPrice > 0}">
                            <span class="text-3xl font-extrabold text-gray-900">₹${product.discountPrice}</span>
                            <span class="text-xl text-gray-400 line-through">₹${product.price}</span>
                            <span class="px-3 py-1 bg-green-100 text-green-700 text-sm font-semibold rounded-full">
                                Save ₹${product.price - product.discountPrice}
                            </span>
                        </c:when>
                        <c:otherwise>
                            <span class="text-3xl font-extrabold text-gray-900">₹${product.price}</span>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- Description -->
                <p class="text-gray-600 leading-relaxed mb-6 text-base">${product.description}</p>

                <!-- Availability -->
                <div class="flex items-center gap-2 mb-6">
                    <c:choose>
                        <c:when test="${product.stockQuantity > 10}">
                            <span class="w-3 h-3 bg-green-500 rounded-full"></span>
                            <span class="text-green-700 font-medium text-sm">In Stock (${product.stockQuantity} items)</span>
                        </c:when>
                        <c:when test="${product.stockQuantity > 0}">
                            <span class="w-3 h-3 bg-amber-500 rounded-full animate-pulse"></span>
                            <span class="text-amber-700 font-medium text-sm">Only ${product.stockQuantity} left — Hurry!</span>
                        </c:when>
                        <c:otherwise>
                            <span class="w-3 h-3 bg-red-500 rounded-full"></span>
                            <span class="text-red-600 font-medium text-sm">Out of Stock</span>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- Add to Cart Form -->
                <form action="${pageContext.request.contextPath}/cart" method="POST" class="mb-8">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="productId" value="${product.productId}">
                    
                    <!-- Quantity Selector -->
                    <div class="flex items-center gap-4 mb-6">
                        <label class="text-sm font-semibold text-gray-700">Quantity:</label>
                        <div class="flex items-center border border-gray-200 rounded-lg overflow-hidden">
                            <button type="button" onclick="changeQty(-1)" 
                                    class="px-4 py-2.5 bg-gray-50 hover:bg-gray-100 text-gray-700 font-bold transition-colors text-lg">−</button>
                            <input type="number" id="quantity" name="quantity" value="1" min="1" max="${product.stockQuantity}" 
                                   class="w-16 text-center py-2.5 border-x border-gray-200 font-semibold text-gray-800 focus:outline-none"
                                   ${product.stockQuantity == 0 ? 'disabled' : ''}>
                            <button type="button" onclick="changeQty(1)" 
                                    class="px-4 py-2.5 bg-gray-50 hover:bg-gray-100 text-gray-700 font-bold transition-colors text-lg">+</button>
                        </div>
                    </div>

                    <div class="flex flex-wrap gap-3">
                        <button type="submit" 
                                class="flex-1 min-w-[200px] py-3.5 bg-indigo-600 hover:bg-indigo-700 text-white font-bold rounded-xl transition-all duration-300 shadow-lg hover:shadow-indigo-600/30 hover:-translate-y-0.5 disabled:opacity-50 disabled:cursor-not-allowed disabled:hover:translate-y-0"
                                ${product.stockQuantity == 0 ? 'disabled' : ''}>
                            🛒 Add to Cart
                        </button>
                    </div>
                </form>

                <!-- Features -->
                <div class="grid grid-cols-2 gap-3">
                    <div class="flex items-center gap-2 p-3 bg-gray-50 rounded-lg">
                        <span class="text-lg">🚚</span>
                        <span class="text-xs text-gray-600">Free Delivery</span>
                    </div>
                    <div class="flex items-center gap-2 p-3 bg-gray-50 rounded-lg">
                        <span class="text-lg">🔄</span>
                        <span class="text-xs text-gray-600">7-Day Returns</span>
                    </div>
                    <div class="flex items-center gap-2 p-3 bg-gray-50 rounded-lg">
                        <span class="text-lg">✅</span>
                        <span class="text-xs text-gray-600">Genuine Product</span>
                    </div>
                    <div class="flex items-center gap-2 p-3 bg-gray-50 rounded-lg">
                        <span class="text-lg">🔒</span>
                        <span class="text-xs text-gray-600">Secure Payment</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Related Products -->
        <c:if test="${not empty relatedProducts}">
            <div class="border-t border-gray-200 pt-12">
                <h2 class="text-2xl font-bold text-gray-900 mb-8">You Might Also Like</h2>
                <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-5">
                    <c:forEach var="related" items="${relatedProducts}" begin="0" end="3">
                        <c:if test="${related.productId != product.productId}">
                            <c:set var="relImgUrl" value="${related.imageUrl}" />
                            <c:if test="${not fn:startsWith(relImgUrl, 'http')}">
                                <c:set var="relImgUrl" value="${pageContext.request.contextPath}/${related.imageUrl}" />
                            </c:if>
                            <a href="${pageContext.request.contextPath}/product-details?id=${related.productId}" 
                               class="group bg-white border border-gray-100 rounded-xl overflow-hidden shadow-sm card-hover transition-all duration-500">
                                <div class="overflow-hidden img-zoom">
                                    <img src="${relImgUrl}" alt="${related.productName}" 
                                         class="w-full h-48 object-cover transition-transform duration-700"
                                         onerror="this.src='https://placehold.co/300x400/e2e8f0/64748b?text=Image'">
                                </div>
                                <div class="p-3">
                                    <p class="text-xs text-indigo-600 font-semibold mb-1">${related.brand}</p>
                                    <h4 class="text-sm font-semibold text-gray-800 mb-1 line-clamp-1 group-hover:text-indigo-600 transition-colors">${related.productName}</h4>
                                    <span class="text-sm font-bold text-gray-900">₹${related.discountPrice > 0 ? related.discountPrice : related.price}</span>
                                </div>
                            </a>
                        </c:if>
                    </c:forEach>
                </div>
            </div>
        </c:if>
    </div>

    <jsp:include page="components/footer.jsp" />
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
    <script>
        function changeQty(delta) {
            const input = document.getElementById('quantity');
            let val = parseInt(input.value) + delta;
            const max = parseInt(input.max) || 99;
            if (val < 1) val = 1;
            if (val > max) val = max;
            input.value = val;
        }
    </script>
</body>
</html>
