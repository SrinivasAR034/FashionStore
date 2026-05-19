<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - Fashion Store</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>tailwind.config = { theme: { extend: { fontFamily: { sans: ['Inter', 'sans-serif'] } } } }</script>
</head>
<body class="font-sans bg-gray-50 text-gray-800 flex flex-col min-h-screen">
    <jsp:include page="components/navbar.jsp" />

    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8 flex-1">
        <div class="mb-8">
            <h1 class="text-2xl md:text-3xl font-bold text-gray-900">My Profile</h1>
            <p class="text-gray-500 text-sm mt-1">Manage your account settings</p>
        </div>

        <!-- Alerts -->
        <c:if test="${not empty successMessage}">
            <div class="mb-6 p-4 bg-green-50 border border-green-200 text-green-700 rounded-xl text-sm flex items-center gap-2">
                <span>✅</span> ${successMessage}
            </div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="mb-6 p-4 bg-red-50 border border-red-200 text-red-700 rounded-xl text-sm flex items-center gap-2">
                <span>⚠️</span> ${errorMessage}
            </div>
        </c:if>

        <div class="space-y-6">
            <!-- Profile Header Card -->
            <div class="bg-gradient-to-r from-indigo-600 to-purple-600 rounded-2xl p-6 text-white shadow-lg">
                <div class="flex items-center gap-5">
                    <!-- Avatar -->
                    <div class="w-20 h-20 bg-white/20 rounded-full flex items-center justify-center text-3xl font-bold border-2 border-white/30 flex-shrink-0">
                        ${fn:substring(sessionScope.user.fullName, 0, 1)}
                    </div>
                    <div>
                        <h2 class="text-xl font-bold">${sessionScope.user.fullName}</h2>
                        <p class="text-indigo-200 text-sm mt-0.5">${sessionScope.user.email}</p>
                        <p class="text-indigo-300 text-xs mt-1">
                            Member since <fmt:formatDate value="${sessionScope.user.createdAt}" pattern="MMM yyyy" />
                        </p>
                    </div>
                </div>
            </div>

            <!-- Personal Information Form -->
            <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6">
                <h2 class="text-lg font-bold text-gray-900 pb-4 border-b border-gray-100 mb-5 flex items-center gap-2">
                    👤 Personal Information
                </h2>
                <form action="${pageContext.request.contextPath}/profile" method="POST" class="space-y-4">
                    <input type="hidden" name="action" value="updateProfile">
                    
                    <div>
                        <label class="block text-sm font-semibold text-gray-700 mb-1.5">Email Address</label>
                        <input type="email" value="${sessionScope.user.email}" readonly disabled
                               class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl text-sm text-gray-500 cursor-not-allowed">
                        <p class="text-xs text-gray-400 mt-1">Email cannot be changed</p>
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                        <div>
                            <label for="fullName" class="block text-sm font-semibold text-gray-700 mb-1.5">Full Name</label>
                            <input type="text" id="fullName" name="fullName" required
                                   value="${sessionScope.user.fullName}"
                                   class="w-full px-4 py-3 border border-gray-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all">
                        </div>
                        <div>
                            <label for="phone" class="block text-sm font-semibold text-gray-700 mb-1.5">Phone Number</label>
                            <input type="tel" id="phone" name="phone" required
                                   value="${sessionScope.user.phone}"
                                   class="w-full px-4 py-3 border border-gray-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all">
                        </div>
                    </div>

                    <div>
                        <label for="address" class="block text-sm font-semibold text-gray-700 mb-1.5">Default Address</label>
                        <textarea id="address" name="address" rows="3" required
                                  class="w-full px-4 py-3 border border-gray-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all resize-none">${sessionScope.user.address}</textarea>
                    </div>

                    <div class="pt-2">
                        <button type="submit" 
                                class="px-6 py-3 bg-indigo-600 hover:bg-indigo-700 text-white font-semibold rounded-xl transition-all duration-300 shadow-md hover:shadow-indigo-600/30 hover:-translate-y-0.5 text-sm">
                            Save Changes
                        </button>
                    </div>
                </form>
            </div>

            <!-- Change Password Form -->
            <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6">
                <h2 class="text-lg font-bold text-gray-900 pb-4 border-b border-gray-100 mb-5 flex items-center gap-2">
                    🔒 Change Password
                </h2>
                <form action="${pageContext.request.contextPath}/profile" method="POST" class="space-y-4">
                    <input type="hidden" name="action" value="changePassword">
                    
                    <div>
                        <label for="currentPassword" class="block text-sm font-semibold text-gray-700 mb-1.5">Current Password</label>
                        <input type="password" id="currentPassword" name="currentPassword" required
                               class="w-full px-4 py-3 border border-gray-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all"
                               placeholder="Enter current password">
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                        <div>
                            <label for="newPassword" class="block text-sm font-semibold text-gray-700 mb-1.5">New Password</label>
                            <input type="password" id="newPassword" name="newPassword" required minlength="6"
                                   class="w-full px-4 py-3 border border-gray-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all"
                                   placeholder="Min 6 characters">
                        </div>
                        <div>
                            <label for="confirmPassword" class="block text-sm font-semibold text-gray-700 mb-1.5">Confirm New Password</label>
                            <input type="password" id="confirmPassword" name="confirmPassword" required
                                   class="w-full px-4 py-3 border border-gray-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all"
                                   placeholder="Re-enter new password">
                        </div>
                    </div>

                    <div class="pt-2">
                        <button type="submit" 
                                class="px-6 py-3 bg-gray-800 hover:bg-gray-900 text-white font-semibold rounded-xl transition-all duration-300 shadow-md hover:-translate-y-0.5 text-sm">
                            Update Password
                        </button>
                    </div>
                </form>
            </div>

            <!-- Quick Links -->
            <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6">
                <h2 class="text-lg font-bold text-gray-900 pb-4 border-b border-gray-100 mb-4">Quick Links</h2>
                <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
                    <a href="${pageContext.request.contextPath}/my-orders" 
                       class="flex items-center gap-3 p-4 bg-gray-50 hover:bg-indigo-50 rounded-xl transition-colors group">
                        <span class="text-2xl">📦</span>
                        <div>
                            <p class="text-sm font-semibold text-gray-800 group-hover:text-indigo-600">My Orders</p>
                            <p class="text-xs text-gray-500">Track your purchases</p>
                        </div>
                    </a>
                    <a href="${pageContext.request.contextPath}/cart" 
                       class="flex items-center gap-3 p-4 bg-gray-50 hover:bg-indigo-50 rounded-xl transition-colors group">
                        <span class="text-2xl">🛒</span>
                        <div>
                            <p class="text-sm font-semibold text-gray-800 group-hover:text-indigo-600">My Cart</p>
                            <p class="text-xs text-gray-500">View your cart</p>
                        </div>
                    </a>
                    <a href="${pageContext.request.contextPath}/logout" 
                       class="flex items-center gap-3 p-4 bg-gray-50 hover:bg-red-50 rounded-xl transition-colors group">
                        <span class="text-2xl">🚪</span>
                        <div>
                            <p class="text-sm font-semibold text-gray-800 group-hover:text-red-600">Logout</p>
                            <p class="text-xs text-gray-500">Sign out of account</p>
                        </div>
                    </a>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="components/footer.jsp" />
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
