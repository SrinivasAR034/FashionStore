<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<nav class="bg-gradient-to-r from-indigo-700 via-indigo-600 to-purple-600 sticky top-0 z-50 shadow-lg" id="mainNav">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between h-16 lg:h-18">

            <!-- Logo -->
            <a href="${pageContext.request.contextPath}/home" class="flex items-center gap-2 flex-shrink-0">
                <span class="text-2xl">👗</span>
                <span class="text-xl font-bold text-white tracking-wide">Fashion<span class="text-amber-300">Store</span></span>
            </a>

            <!-- Search Bar (Desktop) -->
            <div class="hidden md:flex flex-1 max-w-lg mx-6">
                <form action="${pageContext.request.contextPath}/search" method="GET" class="flex w-full">
                    <input type="text" name="q" placeholder="Search products, brands..." 
                           class="w-full px-4 py-2 rounded-l-full text-sm text-gray-800 bg-white/95 border-0 focus:outline-none focus:ring-2 focus:ring-amber-400 placeholder-gray-400" 
                           value="${param.q}">
                    <button type="submit" class="px-5 py-2 bg-amber-500 hover:bg-amber-400 text-white font-semibold rounded-r-full transition-all duration-300 text-sm">
                        🔍
                    </button>
                </form>
            </div>

            <!-- Desktop Nav Links -->
            <div class="hidden lg:flex items-center gap-1">
                <a href="${pageContext.request.contextPath}/home" 
                   class="px-3 py-2 text-sm font-medium text-white/90 hover:text-white hover:bg-white/10 rounded-lg transition-all duration-200">
                    Home
                </a>
                <a href="${pageContext.request.contextPath}/products" 
                   class="px-3 py-2 text-sm font-medium text-white/90 hover:text-white hover:bg-white/10 rounded-lg transition-all duration-200">
                    Products
                </a>
                <a href="${pageContext.request.contextPath}/cart" 
                   class="relative px-3 py-2 text-sm font-medium text-white/90 hover:text-white hover:bg-white/10 rounded-lg transition-all duration-200">
                    🛒 Cart
                </a>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <a href="${pageContext.request.contextPath}/my-orders" 
                           class="px-3 py-2 text-sm font-medium text-white/90 hover:text-white hover:bg-white/10 rounded-lg transition-all duration-200">
                            📦 Orders
                        </a>
                        <a href="${pageContext.request.contextPath}/profile" 
                           class="px-3 py-2 text-sm font-medium text-white/90 hover:text-white hover:bg-white/10 rounded-lg transition-all duration-200">
                            👤 Profile
                        </a>
                        <a href="${pageContext.request.contextPath}/logout" 
                           class="ml-2 px-4 py-2 text-sm font-semibold text-indigo-700 bg-white hover:bg-amber-50 rounded-full transition-all duration-200 shadow-sm">
                            Logout
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/login" 
                           class="ml-2 px-4 py-2 text-sm font-semibold text-white border border-white/40 hover:bg-white/10 rounded-full transition-all duration-200">
                            Login
                        </a>
                        <a href="${pageContext.request.contextPath}/register" 
                           class="ml-1 px-4 py-2 text-sm font-semibold text-indigo-700 bg-amber-400 hover:bg-amber-300 rounded-full transition-all duration-200 shadow-sm">
                            Register
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Mobile Menu Button -->
            <button id="mobileMenuBtn" class="lg:hidden p-2 text-white hover:bg-white/10 rounded-lg transition-colors">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path id="menuIcon" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"/>
                </svg>
            </button>
        </div>

        <!-- Mobile Search -->
        <div class="md:hidden pb-3">
            <form action="${pageContext.request.contextPath}/search" method="GET" class="flex">
                <input type="text" name="q" placeholder="Search..." 
                       class="w-full px-4 py-2 rounded-l-full text-sm text-gray-800 bg-white/95 focus:outline-none" value="${param.q}">
                <button type="submit" class="px-4 py-2 bg-amber-500 text-white rounded-r-full text-sm">🔍</button>
            </form>
        </div>
    </div>

    <!-- Mobile Menu Dropdown -->
    <div id="mobileMenu" class="hidden lg:hidden bg-indigo-800/95 backdrop-blur-sm border-t border-white/10">
        <div class="px-4 py-3 space-y-1">
            <a href="${pageContext.request.contextPath}/home" class="block px-3 py-2.5 text-white/90 hover:text-white hover:bg-white/10 rounded-lg transition-all text-sm font-medium">🏠 Home</a>
            <a href="${pageContext.request.contextPath}/products" class="block px-3 py-2.5 text-white/90 hover:text-white hover:bg-white/10 rounded-lg transition-all text-sm font-medium">🛍️ Products</a>
            <a href="${pageContext.request.contextPath}/cart" class="block px-3 py-2.5 text-white/90 hover:text-white hover:bg-white/10 rounded-lg transition-all text-sm font-medium">🛒 Cart</a>
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <a href="${pageContext.request.contextPath}/my-orders" class="block px-3 py-2.5 text-white/90 hover:text-white hover:bg-white/10 rounded-lg transition-all text-sm font-medium">📦 My Orders</a>
                    <a href="${pageContext.request.contextPath}/profile" class="block px-3 py-2.5 text-white/90 hover:text-white hover:bg-white/10 rounded-lg transition-all text-sm font-medium">👤 Profile</a>
                    <div class="pt-2 border-t border-white/10">
                        <a href="${pageContext.request.contextPath}/logout" class="block px-3 py-2.5 text-amber-300 hover:text-amber-200 rounded-lg transition-all text-sm font-medium">🚪 Logout</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="pt-2 border-t border-white/10 flex gap-2">
                        <a href="${pageContext.request.contextPath}/login" class="flex-1 text-center px-3 py-2.5 text-white border border-white/30 rounded-full text-sm font-medium">Login</a>
                        <a href="${pageContext.request.contextPath}/register" class="flex-1 text-center px-3 py-2.5 text-indigo-800 bg-amber-400 rounded-full text-sm font-semibold">Register</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</nav>
