<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- Root index.jsp: if accessed directly (e.g. welcome-file), redirect to /home servlet --%>
<%
    // If products not loaded yet (direct JSP access), redirect to servlet
    if (request.getAttribute("products") == null) {
        response.sendRedirect(request.getContextPath() + "/home");
        return;
    }
%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="FashionStore - Your premium destination for the latest fashion trends in Men's, Women's, and Kids' clothing.">
    <title>Fashion Store - Elevate Your Style</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: { sans: ['Inter', 'sans-serif'] },
                }
            }
        }
    </script>
    <style>
        @keyframes fadeInUp { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes float { 0%, 100% { transform: translateY(0); } 50% { transform: translateY(-10px); } }
        .animate-fade-in-up { animation: fadeInUp 0.8s ease-out forwards; }
        .animate-float { animation: float 3s ease-in-out infinite; }
        .card-hover:hover { transform: translateY(-8px); box-shadow: 0 20px 40px rgba(0,0,0,0.12); }
        .img-zoom:hover img { transform: scale(1.08); }
    </style>
</head>
<body class="font-sans bg-gray-50 text-gray-800 flex flex-col min-h-screen">
    <jsp:include page="components/navbar.jsp" />

    <!-- Hero Section -->
    <section class="relative overflow-hidden bg-gradient-to-br from-indigo-900 via-indigo-800 to-purple-900 text-white">
        <div class="absolute inset-0 opacity-10">
            <div class="absolute top-10 left-10 w-72 h-72 bg-amber-400 rounded-full blur-3xl"></div>
            <div class="absolute bottom-10 right-10 w-96 h-96 bg-purple-500 rounded-full blur-3xl"></div>
        </div>
        <div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-20 md:py-28 lg:py-36">
            <div class="max-w-2xl animate-fade-in-up">
                <span class="inline-block px-4 py-1.5 bg-amber-500/20 text-amber-300 text-sm font-semibold rounded-full mb-6 border border-amber-500/30">
                    ✨ New Collection 2026
                </span>
                <h1 class="text-4xl md:text-5xl lg:text-6xl font-extrabold leading-tight mb-6">
                    Elevate Your <br>
                    <span class="bg-gradient-to-r from-amber-400 to-orange-400 bg-clip-text text-transparent">Personal Style</span>
                </h1>
                <p class="text-lg text-indigo-200 mb-8 max-w-lg leading-relaxed">
                    Discover curated fashion collections that define elegance. From everyday essentials to luxury wear — all at unbeatable prices.
                </p>
                <div class="flex flex-wrap gap-4">
                    <a href="${pageContext.request.contextPath}/products" 
                       class="px-8 py-3.5 bg-amber-500 hover:bg-amber-400 text-gray-900 font-bold rounded-full transition-all duration-300 shadow-lg hover:shadow-amber-500/30 hover:-translate-y-0.5">
                        Shop Now →
                    </a>
                </div>
            </div>
        </div>
    </section>

    <!-- Trust Badges -->
    <section class="bg-white border-b border-gray-100">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
            <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
                <div class="flex items-center justify-center gap-3 py-2">
                    <span class="text-2xl">🚚</span>
                    <div>
                        <p class="text-sm font-semibold text-gray-800">Free Shipping</p>
                        <p class="text-xs text-gray-500">On orders above ₹999</p>
                    </div>
                </div>
                <div class="flex items-center justify-center gap-3 py-2">
                    <span class="text-2xl">🔒</span>
                    <div>
                        <p class="text-sm font-semibold text-gray-800">Secure Payment</p>
                        <p class="text-xs text-gray-500">100% secure checkout</p>
                    </div>
                </div>
                <div class="flex items-center justify-center gap-3 py-2">
                    <span class="text-2xl">🔄</span>
                    <div>
                        <p class="text-sm font-semibold text-gray-800">Easy Returns</p>
                        <p class="text-xs text-gray-500">7-day return policy</p>
                    </div>
                </div>
                <div class="flex items-center justify-center gap-3 py-2">
                    <span class="text-2xl">⭐</span>
                    <div>
                        <p class="text-sm font-semibold text-gray-800">Top Quality</p>
                        <p class="text-xs text-gray-500">Premium brands only</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Shop by Category -->
    <section class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-16">
        <div class="text-center mb-10">
            <h2 class="text-3xl font-bold text-gray-900 mb-2">Shop by Category</h2>
            <p class="text-gray-500">Find exactly what you're looking for</p>
        </div>
        <div class="grid grid-cols-1 sm:grid-cols-3 gap-6">
            <!-- Men -->
            <a href="${pageContext.request.contextPath}/products?category=1" 
               class="group relative rounded-2xl overflow-hidden h-72 shadow-lg card-hover transition-all duration-500">
                <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=600&fit=crop" 
                     alt="Men's Collection" class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-700">
                <div class="absolute inset-0 bg-gradient-to-t from-black/70 via-black/20 to-transparent"></div>
                <div class="absolute bottom-0 left-0 right-0 p-6">
                    <h3 class="text-xl font-bold text-white mb-1">Men's Collection</h3>
                    <p class="text-white/70 text-sm group-hover:text-amber-300 transition-colors">Explore →</p>
                </div>
            </a>
            <!-- Women -->
            <a href="${pageContext.request.contextPath}/products?category=2" 
               class="group relative rounded-2xl overflow-hidden h-72 shadow-lg card-hover transition-all duration-500">
                <img src="https://images.unsplash.com/photo-1483985988355-763728e1935b?w=600&fit=crop" 
                     alt="Women's Collection" class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-700">
                <div class="absolute inset-0 bg-gradient-to-t from-black/70 via-black/20 to-transparent"></div>
                <div class="absolute bottom-0 left-0 right-0 p-6">
                    <h3 class="text-xl font-bold text-white mb-1">Women's Collection</h3>
                    <p class="text-white/70 text-sm group-hover:text-amber-300 transition-colors">Explore →</p>
                </div>
            </a>
            <!-- Kids -->
            <a href="${pageContext.request.contextPath}/products?category=3" 
               class="group relative rounded-2xl overflow-hidden h-72 shadow-lg card-hover transition-all duration-500">
                <img src="https://images.unsplash.com/photo-1503944583220-79d8926ad5e2?w=600&fit=crop" 
                     alt="Kids' Collection" class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-700">
                <div class="absolute inset-0 bg-gradient-to-t from-black/70 via-black/20 to-transparent"></div>
                <div class="absolute bottom-0 left-0 right-0 p-6">
                    <h3 class="text-xl font-bold text-white mb-1">Kids' Collection</h3>
                    <p class="text-white/70 text-sm group-hover:text-amber-300 transition-colors">Explore →</p>
                </div>
            </a>
        </div>
    </section>

    <!-- Featured Products -->
    <section class="bg-white">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-16">
            <div class="flex items-center justify-between mb-10">
                <div>
                    <h2 class="text-3xl font-bold text-gray-900 mb-2">Featured Products</h2>
                    <p class="text-gray-500">Our latest arrivals & bestsellers</p>
                </div>
                <a href="${pageContext.request.contextPath}/products" 
                   class="hidden sm:inline-flex px-5 py-2.5 border-2 border-indigo-600 text-indigo-600 hover:bg-indigo-600 hover:text-white font-semibold rounded-full transition-all duration-300 text-sm">
                    View All →
                </a>
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-6">
                <c:forEach var="product" items="${products}" begin="0" end="7">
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
                                <span class="absolute top-3 left-3 px-2.5 py-1 bg-red-500 text-white text-xs font-bold rounded-full">
                                    SALE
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

            <c:if test="${empty products}">
                <div class="text-center py-16">
                    <span class="text-5xl mb-4 block">🛍️</span>
                    <h3 class="text-xl font-semibold text-gray-700 mb-2">No products available</h3>
                    <p class="text-gray-500">Check back soon for new arrivals!</p>
                </div>
            </c:if>

            <!-- Mobile View All -->
            <div class="sm:hidden text-center mt-8">
                <a href="${pageContext.request.contextPath}/products" 
                   class="inline-flex px-6 py-3 bg-indigo-600 hover:bg-indigo-700 text-white font-semibold rounded-full transition-all shadow-lg">
                    View All Products →
                </a>
            </div>
        </div>
    </section>

    <!-- Promotional Banner -->
    <section class="bg-gradient-to-r from-amber-500 via-orange-500 to-red-500">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12 md:py-16 text-center">
            <h2 class="text-2xl md:text-4xl font-extrabold text-white mb-3">Mega Sale — Up to 50% Off!</h2>
            <p class="text-white/90 text-lg mb-6">Limited time offer on premium brands. Don't miss out!</p>
            <a href="${pageContext.request.contextPath}/products" 
               class="inline-flex px-8 py-3.5 bg-white text-orange-600 font-bold rounded-full hover:bg-gray-100 transition-all duration-300 shadow-lg hover:-translate-y-0.5">
                Shop the Sale 🔥
            </a>
        </div>
    </section>

    <jsp:include page="components/footer.jsp" />
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
