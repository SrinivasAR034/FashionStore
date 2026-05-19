<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<footer class="bg-gradient-to-b from-gray-900 to-gray-950 text-gray-300 mt-auto">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-8">
            <!-- Brand -->
            <div>
                <div class="flex items-center gap-2 mb-4">
                    <span class="text-2xl">👗</span>
                    <span class="text-xl font-bold text-white">Fashion<span class="text-amber-400">Store</span></span>
                </div>
                <p class="text-gray-400 text-sm leading-relaxed mb-4">
                    Your premium destination for the latest fashion trends. Quality clothing, footwear, and accessories for Men, Women & Kids.
                </p>
                <div class="flex gap-3">
                    <a href="#" class="w-9 h-9 bg-gray-800 hover:bg-indigo-600 rounded-full flex items-center justify-center transition-all duration-300 text-sm">📘</a>
                    <a href="#" class="w-9 h-9 bg-gray-800 hover:bg-pink-600 rounded-full flex items-center justify-center transition-all duration-300 text-sm">📸</a>
                    <a href="#" class="w-9 h-9 bg-gray-800 hover:bg-blue-500 rounded-full flex items-center justify-center transition-all duration-300 text-sm">🐦</a>
                    <a href="#" class="w-9 h-9 bg-gray-800 hover:bg-red-600 rounded-full flex items-center justify-center transition-all duration-300 text-sm">▶️</a>
                </div>
            </div>

            <!-- Quick Links -->
            <div>
                <h3 class="text-white font-semibold mb-4 text-sm uppercase tracking-wider">Quick Links</h3>
                <ul class="space-y-2.5">
                    <li><a href="${pageContext.request.contextPath}/home" class="text-gray-400 hover:text-amber-400 transition-colors duration-200 text-sm">Home</a></li>
                    <li><a href="${pageContext.request.contextPath}/products" class="text-gray-400 hover:text-amber-400 transition-colors duration-200 text-sm">All Products</a></li>
                    <li><a href="${pageContext.request.contextPath}/cart" class="text-gray-400 hover:text-amber-400 transition-colors duration-200 text-sm">My Cart</a></li>
                    <li><a href="${pageContext.request.contextPath}/profile" class="text-gray-400 hover:text-amber-400 transition-colors duration-200 text-sm">My Account</a></li>
                    <li><a href="${pageContext.request.contextPath}/my-orders" class="text-gray-400 hover:text-amber-400 transition-colors duration-200 text-sm">Track Orders</a></li>
                </ul>
            </div>

            <!-- Categories -->
            <div>
                <h3 class="text-white font-semibold mb-4 text-sm uppercase tracking-wider">Categories</h3>
                <ul class="space-y-2.5">
                    <li><a href="${pageContext.request.contextPath}/products?category=1" class="text-gray-400 hover:text-amber-400 transition-colors duration-200 text-sm">Men's Collection</a></li>
                    <li><a href="${pageContext.request.contextPath}/products?category=2" class="text-gray-400 hover:text-amber-400 transition-colors duration-200 text-sm">Women's Collection</a></li>
                    <li><a href="${pageContext.request.contextPath}/products?category=3" class="text-gray-400 hover:text-amber-400 transition-colors duration-200 text-sm">Kids' Collection</a></li>
                </ul>
            </div>

            <!-- Contact -->
            <div>
                <h3 class="text-white font-semibold mb-4 text-sm uppercase tracking-wider">Contact Us</h3>
                <ul class="space-y-2.5 text-sm text-gray-400">
                    <li class="flex items-start gap-2">
                        <span>📍</span>
                        <span>123 Fashion Street, Mumbai, India 400001</span>
                    </li>
                    <li class="flex items-center gap-2">
                        <span>📧</span>
                        <a href="mailto:support@fashionstore.com" class="hover:text-amber-400 transition-colors">support@fashionstore.com</a>
                    </li>
                    <li class="flex items-center gap-2">
                        <span>📞</span>
                        <span>+91 98765 43210</span>
                    </li>
                    <li class="flex items-center gap-2">
                        <span>⏰</span>
                        <span>Mon - Sat: 10AM - 8PM</span>
                    </li>
                </ul>
            </div>
        </div>
    </div>

    <!-- Bottom Bar -->
    <div class="border-t border-gray-800">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4">
            <div class="flex flex-col sm:flex-row items-center justify-between gap-3">
                <p class="text-gray-500 text-xs">&copy; 2026 FashionStore. All rights reserved.</p>
                <div class="flex items-center gap-4 text-xs text-gray-500">
                    <a href="#" class="hover:text-gray-300 transition-colors">Privacy Policy</a>
                    <span>•</span>
                    <a href="#" class="hover:text-gray-300 transition-colors">Terms of Service</a>
                    <span>•</span>
                    <a href="#" class="hover:text-gray-300 transition-colors">Refund Policy</a>
                </div>
            </div>
        </div>
    </div>
</footer>
