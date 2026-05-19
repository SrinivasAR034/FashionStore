<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Fashion Store</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>tailwind.config = { theme: { extend: { fontFamily: { sans: ['Inter', 'sans-serif'] } } } }</script>
    <style>
        @keyframes fadeInUp { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        .animate-fade-in-up { animation: fadeInUp 0.6s ease-out forwards; }
    </style>
</head>
<body class="font-sans bg-gradient-to-br from-indigo-50 via-white to-purple-50 text-gray-800 flex flex-col min-h-screen">
    <jsp:include page="components/navbar.jsp" />

    <div class="flex-1 flex items-center justify-center px-4 py-12">
        <div class="w-full max-w-md animate-fade-in-up">
            <!-- Card -->
            <div class="bg-white rounded-2xl shadow-xl border border-gray-100 overflow-hidden">
                <!-- Header -->
                <div class="bg-gradient-to-r from-indigo-600 to-purple-600 px-8 py-8 text-center">
                    <span class="text-4xl block mb-2">👋</span>
                    <h1 class="text-2xl font-bold text-white">Welcome Back</h1>
                    <p class="text-indigo-200 text-sm mt-1">Sign in to your FashionStore account</p>
                </div>

                <div class="px-8 py-8">
                    <!-- Alerts -->
                    <c:if test="${not empty errorMessage}">
                        <div class="mb-4 p-3 bg-red-50 border border-red-200 text-red-700 rounded-xl text-sm flex items-center gap-2">
                            <span>⚠️</span> ${errorMessage}
                        </div>
                    </c:if>
                    <c:if test="${not empty param.message}">
                        <div class="mb-4 p-3 bg-green-50 border border-green-200 text-green-700 rounded-xl text-sm flex items-center gap-2">
                            <span>✅</span> ${param.message}
                        </div>
                    </c:if>

                    <!-- Login Form -->
                    <form action="${pageContext.request.contextPath}/login" method="POST" class="space-y-5">
                        <div>
                            <label for="email" class="block text-sm font-semibold text-gray-700 mb-1.5">Email Address</label>
                            <input type="email" id="email" name="email" required
                                   class="w-full px-4 py-3 border border-gray-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all placeholder-gray-400"
                                   placeholder="you@example.com">
                        </div>
                        <div>
                            <label for="password" class="block text-sm font-semibold text-gray-700 mb-1.5">Password</label>
                            <input type="password" id="password" name="password" required
                                   class="w-full px-4 py-3 border border-gray-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all placeholder-gray-400"
                                   placeholder="Enter your password">
                        </div>
                        <button type="submit" 
                                class="w-full py-3.5 bg-indigo-600 hover:bg-indigo-700 text-white font-bold rounded-xl transition-all duration-300 shadow-lg hover:shadow-indigo-600/30 hover:-translate-y-0.5">
                            Sign In
                        </button>
                    </form>

                    <!-- Divider -->
                    <div class="flex items-center gap-3 my-6">
                        <div class="flex-1 h-px bg-gray-200"></div>
                        <span class="text-xs text-gray-400 font-medium">OR</span>
                        <div class="flex-1 h-px bg-gray-200"></div>
                    </div>

                    <!-- Register Link -->
                    <p class="text-center text-sm text-gray-600">
                        Don't have an account? 
                        <a href="${pageContext.request.contextPath}/register" class="text-indigo-600 font-semibold hover:text-indigo-800 transition-colors">
                            Create one →
                        </a>
                    </p>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="components/footer.jsp" />
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
