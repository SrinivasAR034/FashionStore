<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders - Fashion Store</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>tailwind.config = { theme: { extend: { fontFamily: { sans: ['Inter', 'sans-serif'] } } } }</script>
</head>
<body class="font-sans bg-gray-50 text-gray-800 flex flex-col min-h-screen">
    <jsp:include page="components/navbar.jsp" />

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 flex-1">
        <div class="mb-8">
            <h1 class="text-2xl md:text-3xl font-bold text-gray-900">My Orders</h1>
            <p class="text-gray-500 text-sm mt-1">Track and manage your purchases</p>
        </div>

        <c:choose>
            <c:when test="${empty orders}">
                <div class="text-center py-20 bg-white rounded-2xl shadow-sm border border-gray-100">
                    <span class="text-6xl block mb-4">📦</span>
                    <h2 class="text-2xl font-bold text-gray-800 mb-2">No orders yet</h2>
                    <p class="text-gray-500 mb-6">Start shopping to see your orders here!</p>
                    <a href="${pageContext.request.contextPath}/products" 
                       class="inline-flex px-6 py-3 bg-indigo-600 hover:bg-indigo-700 text-white font-semibold rounded-full transition-all shadow-lg hover:-translate-y-0.5">
                        Start Shopping →
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="space-y-6">
                    <c:forEach var="order" items="${orders}">
                        <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden hover:shadow-md transition-shadow duration-300">
                            <!-- Order Header -->
                            <div class="bg-gray-50 px-5 py-4 border-b border-gray-100">
                                <div class="flex flex-wrap items-center justify-between gap-3">
                                    <div class="flex flex-wrap items-center gap-4 md:gap-8">
                                        <div>
                                            <p class="text-xs text-gray-500 uppercase tracking-wider">Order ID</p>
                                            <p class="font-bold text-gray-800">#${order.orderId}</p>
                                        </div>
                                        <div>
                                            <p class="text-xs text-gray-500 uppercase tracking-wider">Date</p>
                                            <p class="font-medium text-gray-800 text-sm">
                                                <fmt:formatDate value="${order.orderDate}" pattern="dd MMM yyyy" />
                                            </p>
                                        </div>
                                        <div>
                                            <p class="text-xs text-gray-500 uppercase tracking-wider">Total</p>
                                            <p class="font-bold text-gray-800">₹${order.totalAmount}</p>
                                        </div>
                                    </div>
                                    <!-- Status Badge -->
                                    <c:choose>
                                        <c:when test="${order.orderStatus == 'Pending'}">
                                            <span class="px-3 py-1.5 bg-amber-100 text-amber-700 text-xs font-bold rounded-full uppercase tracking-wider">
                                                ⏳ ${order.orderStatus}
                                            </span>
                                        </c:when>
                                        <c:when test="${order.orderStatus == 'Delivered'}">
                                            <span class="px-3 py-1.5 bg-green-100 text-green-700 text-xs font-bold rounded-full uppercase tracking-wider">
                                                ✅ ${order.orderStatus}
                                            </span>
                                        </c:when>
                                        <c:when test="${order.orderStatus == 'Cancelled'}">
                                            <span class="px-3 py-1.5 bg-red-100 text-red-700 text-xs font-bold rounded-full uppercase tracking-wider">
                                                ❌ ${order.orderStatus}
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="px-3 py-1.5 bg-blue-100 text-blue-700 text-xs font-bold rounded-full uppercase tracking-wider">
                                                📦 ${order.orderStatus}
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>

                            <!-- Order Items -->
                            <div class="p-5">
                                <div class="space-y-4">
                                    <c:forEach var="item" items="${order.orderItems}">
                                        <c:set var="oiImgUrl" value="${item.product.imageUrl}" />
                                        <c:if test="${not fn:startsWith(oiImgUrl, 'http')}">
                                            <c:set var="oiImgUrl" value="${pageContext.request.contextPath}/${item.product.imageUrl}" />
                                        </c:if>
                                        <div class="flex items-center gap-4 pb-4 border-b border-dashed border-gray-100 last:border-0 last:pb-0">
                                            <img src="${oiImgUrl}" alt="${item.product.productName}" 
                                                 class="w-16 h-16 sm:w-20 sm:h-20 object-cover rounded-lg flex-shrink-0"
                                                 onerror="this.src='https://placehold.co/80x80/e2e8f0/64748b?text=Img'">
                                            <div class="flex-1 min-w-0">
                                                <a href="${pageContext.request.contextPath}/product-details?id=${item.productId}" 
                                                   class="text-sm font-semibold text-gray-800 hover:text-indigo-600 transition-colors line-clamp-1">
                                                    ${item.product.productName}
                                                </a>
                                                <p class="text-xs text-gray-500 mt-1">
                                                    ₹${item.price} × ${item.quantity}
                                                </p>
                                            </div>
                                            <span class="text-sm font-bold text-gray-800 whitespace-nowrap">₹${item.price * item.quantity}</span>
                                        </div>
                                    </c:forEach>
                                </div>

                                <!-- Order Footer -->
                                <div class="mt-4 pt-4 border-t border-gray-100 flex flex-wrap items-center justify-between gap-2 text-sm">
                                    <div class="text-gray-500">
                                        <span class="font-medium text-gray-700">Payment:</span> ${order.paymentMethod}
                                    </div>
                                    <div class="text-gray-500 text-xs max-w-xs truncate" title="${order.deliveryAddress}">
                                        <span class="font-medium text-gray-700">Delivery:</span> ${order.deliveryAddress}
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <jsp:include page="components/footer.jsp" />
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
