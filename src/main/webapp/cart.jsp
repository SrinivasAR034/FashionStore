<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart - Fashion Store</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>tailwind.config = { theme: { extend: { fontFamily: { sans: ['Inter', 'sans-serif'] } } } }</script>
</head>
<body class="font-sans bg-gray-50 text-gray-800 flex flex-col min-h-screen">
    <jsp:include page="components/navbar.jsp" />

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 flex-1">
        <!-- Page Header -->
        <div class="flex items-center justify-between mb-8">
            <div>
                <h1 class="text-2xl md:text-3xl font-bold text-gray-900">Shopping Cart</h1>
                <p class="text-gray-500 text-sm mt-1">Review your items before checkout</p>
            </div>
        </div>

        <c:if test="${not empty param.message}">
            <div class="mb-4 p-3 bg-amber-50 border border-amber-200 text-amber-700 rounded-xl text-sm flex items-center gap-2">
                <span>⚠️</span> ${param.message}
            </div>
        </c:if>

        <c:choose>
            <c:when test="${empty cartItems}">
                <!-- Empty Cart -->
                <div class="text-center py-20 bg-white rounded-2xl shadow-sm border border-gray-100">
                    <span class="text-6xl block mb-4">🛒</span>
                    <h2 class="text-2xl font-bold text-gray-800 mb-2">Your cart is empty</h2>
                    <p class="text-gray-500 mb-6">Looks like you haven't added anything yet.</p>
                    <a href="${pageContext.request.contextPath}/products" 
                       class="inline-flex px-6 py-3 bg-indigo-600 hover:bg-indigo-700 text-white font-semibold rounded-full transition-all shadow-lg hover:-translate-y-0.5">
                        Start Shopping →
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
                    <!-- Cart Items -->
                    <div class="lg:col-span-2 space-y-4">
                        <c:forEach var="item" items="${cartItems}">
                            <c:set var="itemImgUrl" value="${item.product.imageUrl}" />
                            <c:if test="${not fn:startsWith(itemImgUrl, 'http')}">
                                <c:set var="itemImgUrl" value="${pageContext.request.contextPath}/${item.product.imageUrl}" />
                            </c:if>
                            <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-4 sm:p-5 flex flex-col sm:flex-row gap-4 hover:shadow-md transition-shadow duration-300">
                                <!-- Product Image -->
                                <a href="${pageContext.request.contextPath}/product-details?id=${item.productId}" class="flex-shrink-0">
                                    <img src="${itemImgUrl}" alt="${item.product.productName}" 
                                         class="w-full sm:w-28 h-28 object-cover rounded-lg"
                                         onerror="this.src='https://placehold.co/120x120/e2e8f0/64748b?text=Img'">
                                </a>

                                <!-- Product Details -->
                                <div class="flex-1 min-w-0">
                                    <div class="flex flex-col sm:flex-row sm:items-start sm:justify-between gap-2">
                                        <div>
                                            <a href="${pageContext.request.contextPath}/product-details?id=${item.productId}" 
                                               class="text-base font-semibold text-gray-800 hover:text-indigo-600 transition-colors line-clamp-1">
                                                ${item.product.productName}
                                            </a>
                                            <p class="text-sm text-gray-500 mt-0.5">
                                                Unit Price: ₹${item.product.discountPrice > 0 ? item.product.discountPrice : item.product.price}
                                            </p>
                                        </div>
                                        <span class="text-lg font-bold text-gray-900 whitespace-nowrap">
                                            ₹${(item.product.discountPrice > 0 ? item.product.discountPrice : item.product.price) * item.quantity}
                                        </span>
                                    </div>

                                    <!-- Actions -->
                                    <div class="flex items-center justify-between mt-4">
                                        <!-- Quantity Form -->
                                        <form action="${pageContext.request.contextPath}/cart" method="POST" class="flex items-center gap-2">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="cartId" value="${item.cartId}">
                                            <div class="flex items-center border border-gray-200 rounded-lg overflow-hidden">
                                                <input type="number" name="quantity" value="${item.quantity}" min="1" 
                                                       class="w-14 text-center py-1.5 text-sm font-semibold text-gray-800 focus:outline-none border-0">
                                            </div>
                                            <button type="submit" 
                                                    class="px-3 py-1.5 text-xs font-medium bg-gray-100 hover:bg-gray-200 text-gray-700 rounded-lg transition-colors">
                                                Update
                                            </button>
                                        </form>

                                        <!-- Remove -->
                                        <form action="${pageContext.request.contextPath}/cart" method="POST">
                                            <input type="hidden" name="action" value="remove">
                                            <input type="hidden" name="cartId" value="${item.cartId}">
                                            <button type="submit" 
                                                    class="px-3 py-1.5 text-xs font-medium text-red-600 hover:bg-red-50 border border-red-200 rounded-lg transition-colors">
                                                🗑️ Remove
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>

                        <a href="${pageContext.request.contextPath}/products" 
                           class="inline-flex items-center gap-2 text-sm font-medium text-indigo-600 hover:text-indigo-800 transition-colors mt-2">
                            ← Continue Shopping
                        </a>
                    </div>

                    <!-- Order Summary Sidebar -->
                    <div class="lg:col-span-1">
                        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6 sticky top-24">
                            <h3 class="text-lg font-bold text-gray-900 pb-4 border-b border-gray-100 mb-4">Order Summary</h3>
                            
                            <div class="space-y-3 text-sm">
                                <div class="flex justify-between">
                                    <span class="text-gray-600">Subtotal</span>
                                    <span class="font-medium text-gray-800">₹${subtotal}</span>
                                </div>
                                <div class="flex justify-between">
                                    <span class="text-gray-600">Shipping</span>
                                    <span class="font-medium text-green-600">Free</span>
                                </div>
                                <div class="flex justify-between">
                                    <span class="text-gray-600">Tax</span>
                                    <span class="font-medium text-gray-800">Included</span>
                                </div>
                            </div>

                            <div class="flex justify-between items-center pt-4 mt-4 border-t border-gray-100">
                                <span class="text-base font-bold text-gray-900">Total</span>
                                <span class="text-xl font-extrabold text-indigo-600">₹${subtotal}</span>
                            </div>

                            <a href="${pageContext.request.contextPath}/checkout" 
                               class="block w-full text-center mt-6 py-2.5 bg-indigo-600 hover:bg-indigo-700 text-white text-sm font-bold rounded-xl transition-all duration-300 shadow-lg hover:shadow-indigo-600/30 hover:-translate-y-0.5">
                                Proceed to Checkout →
                            </a>

                            <div class="mt-4 flex items-center justify-center gap-2 text-xs text-gray-400">
                                <span>🔒</span>
                                <span>Secure SSL Checkout</span>
                            </div>
                        </div>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <jsp:include page="components/footer.jsp" />
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
