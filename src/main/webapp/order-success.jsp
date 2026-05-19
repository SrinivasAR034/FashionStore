<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Success - Fashion Store</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>tailwind.config = { theme: { extend: { fontFamily: { sans: ['Inter', 'sans-serif'] } } } }</script>
    <style>
        @keyframes checkScale {
            0% { transform: scale(0); opacity: 0; }
            50% { transform: scale(1.2); }
            100% { transform: scale(1); opacity: 1; }
        }
        @keyframes fadeInUp { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        @keyframes confetti { 0% { transform: translateY(-10px) rotate(0deg); opacity: 1; } 100% { transform: translateY(100px) rotate(720deg); opacity: 0; } }
        .animate-check { animation: checkScale 0.6s cubic-bezier(0.175, 0.885, 0.32, 1.275) 0.2s forwards; opacity: 0; }
        .animate-fade-up-1 { animation: fadeInUp 0.6s ease-out 0.6s forwards; opacity: 0; }
        .animate-fade-up-2 { animation: fadeInUp 0.6s ease-out 0.8s forwards; opacity: 0; }
        .animate-fade-up-3 { animation: fadeInUp 0.6s ease-out 1s forwards; opacity: 0; }
        .confetti { position: absolute; width: 10px; height: 10px; border-radius: 50%; animation: confetti 2s ease-out forwards; }
    </style>
</head>
<body class="font-sans bg-gradient-to-br from-green-50 via-white to-indigo-50 text-gray-800 flex flex-col min-h-screen">
    <jsp:include page="components/navbar.jsp" />

    <div class="flex-1 flex items-center justify-center px-4 py-12">
        <div class="relative w-full max-w-md text-center">
            
            <!-- Decorative Confetti -->
            <div class="confetti bg-amber-400" style="top: -20px; left: 20%; animation-delay: 0.3s;"></div>
            <div class="confetti bg-indigo-500" style="top: -10px; left: 50%; animation-delay: 0.5s;"></div>
            <div class="confetti bg-green-400" style="top: -15px; left: 70%; animation-delay: 0.7s;"></div>
            <div class="confetti bg-red-400" style="top: -5px; left: 35%; animation-delay: 0.9s;"></div>
            <div class="confetti bg-purple-500" style="top: -20px; left: 80%; animation-delay: 0.4s;"></div>

            <div class="bg-white rounded-2xl shadow-xl border border-gray-100 p-8 md:p-10">
                
                <!-- Checkmark -->
                <div class="animate-check">
                    <div class="w-24 h-24 mx-auto bg-gradient-to-br from-green-400 to-emerald-500 rounded-full flex items-center justify-center shadow-lg shadow-green-500/30 mb-6">
                        <svg class="w-12 h-12 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="3" d="M5 13l4 4L19 7"/>
                        </svg>
                    </div>
                </div>

                <div class="animate-fade-up-1">
                    <h1 class="text-2xl md:text-3xl font-extrabold text-gray-900 mb-2">Order Placed!</h1>
                    <p class="text-gray-500 mb-6">Thank you for shopping with FashionStore</p>
                </div>

                <div class="animate-fade-up-2">
                    <div class="bg-indigo-50 border border-indigo-100 rounded-xl p-4 mb-6">
                        <p class="text-sm text-indigo-600 font-medium">Order ID</p>
                        <p class="text-2xl font-bold text-indigo-700">#${param.orderId}</p>
                    </div>

                    <p class="text-sm text-gray-500 mb-6">
                        We'll send you a confirmation email with order details. Your order is being processed and will be delivered soon!
                    </p>
                </div>

                <div class="animate-fade-up-3 flex flex-col sm:flex-row gap-3 justify-center">
                    <a href="${pageContext.request.contextPath}/my-orders" 
                       class="px-6 py-3 border-2 border-indigo-600 text-indigo-600 hover:bg-indigo-600 hover:text-white font-semibold rounded-xl transition-all duration-300 text-sm">
                        View My Orders
                    </a>
                    <a href="${pageContext.request.contextPath}/home" 
                       class="px-6 py-3 bg-indigo-600 hover:bg-indigo-700 text-white font-semibold rounded-xl transition-all duration-300 shadow-lg hover:shadow-indigo-600/30 text-sm">
                        Continue Shopping →
                    </a>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="components/footer.jsp" />
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
