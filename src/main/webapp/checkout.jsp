<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout - Fashion Store</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>tailwind.config = { theme: { extend: { fontFamily: { sans: ['Inter', 'sans-serif'] } } } }</script>
</head>
<body class="font-sans bg-gray-50 text-gray-800 flex flex-col min-h-screen">
    <jsp:include page="components/navbar.jsp" />

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 flex-1">

        <!-- Step Indicator -->
        <div class="flex items-center justify-center gap-2 mb-10">
            <div class="flex items-center gap-2">
                <span class="w-8 h-8 bg-indigo-100 text-indigo-600 rounded-full flex items-center justify-center text-sm font-bold">✓</span>
                <span class="text-sm font-medium text-indigo-600">Cart</span>
            </div>
            <div class="w-12 h-0.5 bg-indigo-300"></div>
            <div class="flex items-center gap-2">
                <span class="w-8 h-8 bg-indigo-600 text-white rounded-full flex items-center justify-center text-sm font-bold">2</span>
                <span class="text-sm font-bold text-indigo-600">Checkout</span>
            </div>
            <div class="w-12 h-0.5 bg-gray-200"></div>
            <div class="flex items-center gap-2">
                <span class="w-8 h-8 bg-gray-200 text-gray-500 rounded-full flex items-center justify-center text-sm font-bold">3</span>
                <span class="text-sm font-medium text-gray-400">Success</span>
            </div>
        </div>

        <h1 class="text-2xl md:text-3xl font-bold text-gray-900 mb-8">Checkout</h1>

        <c:if test="${not empty param.error}">
            <div class="mb-4 p-3 bg-red-50 border border-red-200 text-red-700 rounded-xl text-sm flex items-center gap-2">
                <span>⚠️</span> ${param.error}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/place-order" method="POST" id="checkoutForm">
            <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
                
                <!-- Delivery & Payment -->
                <div class="lg:col-span-2 space-y-6">
                    <!-- Delivery Details Card -->
                    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6">
                        <h2 class="text-lg font-bold text-gray-900 pb-4 border-b border-gray-100 mb-4 flex items-center gap-2">
                            📍 Delivery Details
                        </h2>
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4 mb-4">
                            <div>
                                <label class="block text-sm font-semibold text-gray-700 mb-1.5">Full Name</label>
                                <input type="text" value="${sessionScope.user.fullName}" readonly
                                       class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl text-sm text-gray-600">
                            </div>
                            <div>
                                <label class="block text-sm font-semibold text-gray-700 mb-1.5">Phone Number</label>
                                <input type="text" value="${sessionScope.user.phone}" readonly
                                       class="w-full px-4 py-3 bg-gray-50 border border-gray-200 rounded-xl text-sm text-gray-600">
                            </div>
                        </div>
                        <div>
                            <label for="deliveryAddress" class="block text-sm font-semibold text-gray-700 mb-1.5">Delivery Address</label>
                            <textarea id="deliveryAddress" name="deliveryAddress" rows="3" required
                                      class="w-full px-4 py-3 border border-gray-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all resize-none">${sessionScope.user.address}</textarea>
                            <p class="text-xs text-gray-400 mt-1">You can update the address for this order</p>
                        </div>
                    </div>

                    <!-- Payment Method Card -->
                    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6">
                        <h2 class="text-lg font-bold text-gray-900 pb-4 border-b border-gray-100 mb-4 flex items-center gap-2">
                            💳 Payment Method
                        </h2>
                        <div class="space-y-3">
                            <!-- COD Option -->
                            <div class="payment-option border-2 border-indigo-500 bg-indigo-50/50 rounded-xl transition-all duration-300">
                                <label class="flex items-center gap-4 p-4 cursor-pointer">
                                    <input type="radio" name="paymentMethod" value="Cash on Delivery" checked
                                           class="w-4 h-4 text-indigo-600 focus:ring-indigo-500" onchange="switchPaymentMethod('COD')">
                                    <div>
                                        <span class="font-semibold text-gray-800 text-sm">Cash on Delivery (COD)</span>
                                        <p class="text-xs text-gray-500 mt-0.5">Pay with cash when your order is delivered</p>
                                    </div>
                                </label>
                            </div>
                            
                            <!-- UPI Option -->
                            <div class="payment-option border border-gray-200 rounded-xl transition-all duration-300">
                                <label class="flex items-center gap-4 p-4 cursor-pointer">
                                    <input type="radio" name="paymentMethod" value="UPI"
                                           class="w-4 h-4 text-indigo-600 focus:ring-indigo-500" onchange="switchPaymentMethod('UPI')">
                                    <div>
                                        <span class="font-semibold text-gray-800 text-sm">UPI Payment (QR Code)</span>
                                        <p class="text-xs text-gray-500 mt-0.5">Scan to pay instantly via PhonePe, GPay, or Paytm</p>
                                    </div>
                                </label>
                                <!-- UPI Details Container -->
                                <div id="upiDetailsContainer" class="hidden border-t border-gray-100 p-5 bg-gray-50/50 rounded-b-xl space-y-4">
                                    <div class="flex flex-col sm:flex-row items-center gap-5">
                                        <!-- QR Code -->
                                        <div class="bg-white p-3 rounded-xl shadow-sm border border-gray-100 flex-shrink-0 flex items-center justify-center">
                                            <img src="https://api.qrserver.com/v1/create-qr-code/?size=150x150&amp;data=upi://pay?pa=fashionstore@upi%26pn=FashionStore%26am=${totalAmount}%26cu=INR" 
                                                 alt="UPI QR Code" class="w-28 h-28">
                                        </div>
                                        <div class="flex-1 text-center sm:text-left">
                                            <span class="inline-block px-2.5 py-1 bg-green-100 text-green-700 text-xs font-semibold rounded-full mb-2">⚡ Instant UPI Verification</span>
                                            <p class="text-xs font-medium text-gray-700 leading-relaxed mb-2">
                                                Scan the QR code with any UPI app to transfer exactly <span class="font-bold text-indigo-600">₹${totalAmount}</span>.
                                            </p>
                                            <p class="text-xs text-gray-400">
                                                UPI ID: <span class="font-mono font-semibold text-gray-700 select-all">fashionstore@okaxis</span>
                                            </p>
                                        </div>
                                    </div>
                                    <div>
                                        <label for="upiId" class="block text-xs font-semibold text-gray-600 mb-1.5">Enter your UPI ID (for verification)</label>
                                        <input type="text" id="upiId" name="upiId" placeholder="username@okaxis" 
                                               class="w-full px-4 py-2.5 bg-white border border-gray-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all">
                                    </div>
                                </div>
                            </div>

                            <!-- Card Option -->
                            <div class="payment-option border border-gray-200 rounded-xl transition-all duration-300">
                                <label class="flex items-center gap-4 p-4 cursor-pointer">
                                    <input type="radio" name="paymentMethod" value="Credit Card"
                                           class="w-4 h-4 text-indigo-600 focus:ring-indigo-500" onchange="switchPaymentMethod('Card')">
                                    <div>
                                        <span class="font-semibold text-gray-800 text-sm">Credit/Debit Card</span>
                                        <p class="text-xs text-gray-500 mt-0.5">Secure payment using Visa, MasterCard, or RuPay</p>
                                    </div>
                                </label>
                                <!-- Card Details Container -->
                                <div id="cardDetailsContainer" class="hidden border-t border-gray-100 p-5 bg-gray-50/50 rounded-b-xl space-y-4">
                                    <span class="inline-block px-2.5 py-1 bg-blue-100 text-blue-700 text-xs font-semibold rounded-full">🔒 Secure Card Processing</span>
                                    <div class="space-y-3">
                                        <div>
                                            <label for="cardHolder" class="block text-xs font-semibold text-gray-600 mb-1.5">Cardholder Name</label>
                                            <input type="text" id="cardHolder" name="cardHolder" placeholder="John Doe" 
                                                   class="w-full px-4 py-2.5 bg-white border border-gray-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all">
                                        </div>
                                        <div>
                                            <label for="cardNumber" class="block text-xs font-semibold text-gray-600 mb-1.5">Card Number</label>
                                            <input type="text" id="cardNumber" name="cardNumber" placeholder="4111 2222 3333 4444" maxlength="19"
                                                   class="w-full px-4 py-2.5 bg-white border border-gray-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all">
                                        </div>
                                        <div class="grid grid-cols-2 gap-4">
                                            <div>
                                                <label for="cardExpiry" class="block text-xs font-semibold text-gray-600 mb-1.5">Expiry Date</label>
                                                <input type="text" id="cardExpiry" name="cardExpiry" placeholder="MM/YY" maxlength="5"
                                                       class="w-full px-4 py-2.5 bg-white border border-gray-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all">
                                            </div>
                                            <div>
                                                <label for="cardCvv" class="block text-xs font-semibold text-gray-600 mb-1.5">CVV</label>
                                                <input type="password" id="cardCvv" name="cardCvv" placeholder="***" maxlength="3"
                                                       class="w-full px-4 py-2.5 bg-white border border-gray-200 rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:border-transparent transition-all">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Order Summary -->
                <div class="lg:col-span-1">
                    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-6 sticky top-24">
                        <h3 class="text-lg font-bold text-gray-900 pb-4 border-b border-gray-100 mb-4">Order Summary</h3>
                        
                        <!-- Items List -->
                        <div class="max-h-60 overflow-y-auto space-y-3 mb-4 pr-1">
                            <c:forEach var="item" items="${cartItems}">
                                <div class="flex justify-between items-start gap-2">
                                    <div class="flex-1 min-w-0">
                                        <p class="text-sm font-medium text-gray-800 line-clamp-1">${item.product.productName}</p>
                                        <p class="text-xs text-gray-400">Qty: ${item.quantity}</p>
                                    </div>
                                    <span class="text-sm font-semibold text-gray-800 whitespace-nowrap">
                                        ₹${(item.product.discountPrice > 0 ? item.product.discountPrice : item.product.price) * item.quantity}
                                    </span>
                                </div>
                            </c:forEach>
                        </div>

                        <div class="space-y-2 text-sm border-t border-gray-100 pt-4">
                            <div class="flex justify-between">
                                <span class="text-gray-600">Subtotal</span>
                                <span class="font-medium">₹${totalAmount}</span>
                            </div>
                            <div class="flex justify-between">
                                <span class="text-gray-600">Shipping</span>
                                <span class="font-medium text-green-600">Free</span>
                            </div>
                        </div>

                        <div class="flex justify-between items-center pt-4 mt-3 border-t border-gray-200">
                            <span class="text-base font-bold text-gray-900">Total</span>
                            <span class="text-xl font-extrabold text-indigo-600">₹${totalAmount}</span>
                        </div>

                        <button type="submit" 
                                class="block w-full text-center mt-6 py-3.5 bg-indigo-600 hover:bg-indigo-700 text-white font-bold rounded-xl transition-all duration-300 shadow-lg hover:shadow-indigo-600/30 hover:-translate-y-0.5">
                            🛍️ Place Order
                        </button>

                        <a href="${pageContext.request.contextPath}/cart" 
                           class="block text-center mt-3 text-sm text-gray-500 hover:text-indigo-600 transition-colors">
                            ← Back to Cart
                        </a>
                    </div>
                </div>
            </div>
        </form>
    </div>

    <jsp:include page="components/footer.jsp" />
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
    <script>
        function switchPaymentMethod(method) {
            // Hide all sub-containers
            document.getElementById('upiDetailsContainer').classList.add('hidden');
            document.getElementById('cardDetailsContainer').classList.add('hidden');
            
            // Reset all borders and backgrounds
            const options = document.querySelectorAll('.payment-option');
            options.forEach(opt => {
                opt.classList.remove('border-2', 'border-indigo-500', 'bg-indigo-50/50');
                opt.classList.add('border', 'border-gray-200');
            });
            
            // Activate selection visual styling & panels
            if (method === 'COD') {
                const codOpt = options[0];
                codOpt.classList.remove('border', 'border-gray-200');
                codOpt.classList.add('border-2', 'border-indigo-500', 'bg-indigo-50/50');
            } else if (method === 'UPI') {
                const upiOpt = options[1];
                upiOpt.classList.remove('border', 'border-gray-200');
                upiOpt.classList.add('border-2', 'border-indigo-500', 'bg-indigo-50/50');
                document.getElementById('upiDetailsContainer').classList.remove('hidden');
            } else if (method === 'Card') {
                const cardOpt = options[2];
                cardOpt.classList.remove('border', 'border-gray-200');
                cardOpt.classList.add('border-2', 'border-indigo-500', 'bg-indigo-50/50');
                document.getElementById('cardDetailsContainer').classList.remove('hidden');
            }
        }

        // Live formatting for Credit Card inputs
        const cardNumberInput = document.getElementById('cardNumber');
        if (cardNumberInput) {
            cardNumberInput.addEventListener('input', function (e) {
                let val = this.value.replace(/\D/g, '');
                let formatted = '';
                for (let i = 0; i < val.length; i++) {
                    if (i > 0 && i % 4 === 0) {
                        formatted += ' ';
                    }
                    formatted += val[i];
                }
                this.value = formatted;
            });
        }

        const cardExpiryInput = document.getElementById('cardExpiry');
        if (cardExpiryInput) {
            cardExpiryInput.addEventListener('input', function (e) {
                let val = this.value.replace(/\D/g, '');
                if (val.length > 2) {
                    this.value = val.substring(0, 2) + '/' + val.substring(2, 4);
                } else {
                    this.value = val;
                }
            });
        }

        const cardCvvInput = document.getElementById('cardCvv');
        if (cardCvvInput) {
            cardCvvInput.addEventListener('input', function (e) {
                this.value = this.value.replace(/\D/g, '');
            });
        }

        // Form Submit-Time Validations
        document.getElementById('checkoutForm').addEventListener('submit', function (e) {
            const selectedMethod = document.querySelector('input[name="paymentMethod"]:checked').value;
            
            if (selectedMethod === 'UPI') {
                const upiId = document.getElementById('upiId').value.trim();
                if (!upiId) {
                    alert('Please enter your UPI ID for verification.');
                    e.preventDefault();
                    return false;
                }
                if (!upiId.includes('@')) {
                    alert('Please enter a valid UPI ID format (e.g. username@upi).');
                    e.preventDefault();
                    return false;
                }
            } else if (selectedMethod === 'Credit Card') {
                const cardHolder = document.getElementById('cardHolder').value.trim();
                const cardNumber = document.getElementById('cardNumber').value.trim();
                const cardExpiry = document.getElementById('cardExpiry').value.trim();
                const cardCvv = document.getElementById('cardCvv').value.trim();
                
                if (!cardHolder) {
                    alert('Please enter the cardholder\'s name.');
                    e.preventDefault();
                    return false;
                }
                if (cardNumber.replace(/\s/g, '').length < 16) {
                    alert('Please enter a valid 16-digit card number.');
                    e.preventDefault();
                    return false;
                }
                if (!cardExpiry.includes('/') || cardExpiry.length < 5) {
                    alert('Please enter a valid expiry date in MM/YY format.');
                    e.preventDefault();
                    return false;
                }
                if (cardCvv.length < 3) {
                    alert('Please enter a valid 3-digit CVV code.');
                    e.preventDefault();
                    return false;
                }
            }
        });
    </script>
</body>
</html>
