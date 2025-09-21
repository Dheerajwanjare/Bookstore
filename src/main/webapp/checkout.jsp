<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Checkout - Delivery Address</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
    <style>
        :root {
            --primary-dark: #232f3e;
            --amazon-yellow: #FFD814;
            --error-red: #ff6e6e;
        }
        body {
            background: linear-gradient(120deg,#e4edff 0,#f6fbff 100%);
            min-height: 100vh;
        }
        .checkout-panel {
            max-width: 560px;
            min-width: 320px;
            margin: 54px auto 0 auto;
            border-radius: 22px;
            box-shadow: 0 4px 32px #232f3e22;
            background: #f7fbff;
            padding: 0;
            position: relative;
        }
        .back-arrow {
            position: absolute;
            left: 21px;
            top: 21px;
            text-decoration: none;
            z-index: 10;
            transition: box-shadow 0.12s, transform 0.12s;
        }
        .back-arrow span {
            display:inline-flex;align-items:center;justify-content:center;
            background: var(--amazon-yellow);
            width:38px;height:38px;
            border-radius:50%;
            box-shadow:0 2px 6px #232f3e22;
            transition: background 0.15s, box-shadow 0.12s, transform 0.12s;
        }
        .back-arrow:hover span {
            background: #FF9900;
            box-shadow: 0 4px 14px #FFD81499;
            transform: scale(1.09);
        }
        .panel-header {
            background: var(--primary-dark);
            padding: 28px 31px 16px 31px;
            border-top-left-radius: 22px;
            border-top-right-radius: 22px;
            text-align: center;
            position: relative;
        }
        .checkout-title {
            font-size: 2.07rem;
            font-weight: 800;
            color: #fff;
            text-align: center;
            margin-bottom: 5px;
            letter-spacing: 1.2px;
            font-family: 'Segoe UI',sans-serif;
            display: inline-block;
        }
        .checkout-title .icon {
            color: #FFD814;
            font-size: 2.3rem;
            vertical-align:-6px;
        }
        .panel-body {
            background: #fff;
            padding: 21px 30px 27px 30px;
            border-bottom-left-radius: 22px;
            border-bottom-right-radius: 22px;
            border: 1px solid #e7e7f2;
        }
        .label-bold {
            font-weight: 600; color:#1c2c4a; letter-spacing:0.7px;
        }
        .form-control {
            background: #fff !important;
            box-shadow:0 1px 8px #23315317;
            color: #232F3E !important;
            border: 1.3px solid #b7c8eb;
            font-size:1.10rem;
            transition: border 0.13s, box-shadow 0.10s;
        }
        .form-control:focus {
            border-color: #186fd3;
            box-shadow:0 2px 8px #23315333;
            background: #f1f7ff;
            color: #232F3E;
            outline: none;
        }
        .form-control.error {
            border-color: var(--error-red) !important;
            background: #fff8f8;
        }
        .error-message {
            color: var(--error-red);
            font-size: 0.95rem;
            margin-bottom: 7px;
            margin-top: -7px;
            margin-left: 2px;
            display: none;
        }
        .error-message.active {
            display: block;
        }
        ::placeholder { color: #789; opacity: 1;}
        .select2-container--default .select2-selection--single {
            height:44px;
            border-radius:7px!important;
            border:1.3px solid #b7c8eb;
            background:#fff;
            font-size:1rem;
        }
        .select2-container--default .select2-selection--single .select2-selection__rendered {
            line-height:43px; padding-left:12px; color:#1c2c4a;
        }
        .select2-dropdown {
            border-radius:10px;
            border:1.3px solid #b7c8eb;
            font-size:1rem;
        }
        .select2-results { max-height: 215px; overflow-y: auto; }
        .location-btn {
            background: var(--primary-dark);
            color: var(--amazon-yellow);
            font-weight: 600;
            border: none;
            border-radius: 6px;
            font-size: 1rem;
            margin-left: 0;
            margin-top: 11px;
            box-shadow: 0 2px 10px #232f3e26;
            padding:7px 18px;
            transition: background 0.15s, color 0.15s, box-shadow 0.15s, transform 0.12s;
            display:inline-block;
        }
        .location-btn:hover {
            background: #33425b;
            color: #FFD814;
            transform: scale(1.04);
        }
        .location-btn i {margin-right:5px;}
        .payment-btn {
            background: linear-gradient(90deg,#FFD814,#FF9900 80%);
            color:#232F3E;
            font-weight: 700;
            border: none;
            border-radius: 9px;
            padding: 12px 35px;
            box-shadow: 0 2px 13px #ff990029;
            margin-top:14px;
            transition: background 0.14s,color 0.14s, box-shadow 0.14s;
            font-size:1.17rem;
        }
        .payment-btn:hover {
            background:linear-gradient(90deg,#FF9900,#FFD814 100%);
            color:#fff;
            box-shadow:0 4px 22px #ff990042;
        }
        @media (max-width:750px){
            .checkout-panel{min-width:98vw;max-width:99vw;}
            .panel-header{padding:12px 4vw;}
            .panel-body{padding:12px 2vw;}
            .checkout-title{font-size:1.21rem;}
            .payment-btn, .location-btn {width:96vw;}
            .back-arrow {left:9px;top:9px;}
        }
    </style>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
    <script>
        $(document).ready(function() {
            $('#state').select2({
                placeholder: "-- Select State --",
                allowClear: true,
                width: '100%',
                dropdownParent: $(".panel-body"),
                minimumResultsForSearch: 0
            });
        });

       
        function fillCurrentLocation() {
            if (navigator.geolocation) {
                navigator.geolocation.getCurrentPosition(function(position) {
                    const lat = position.coords.latitude;
                    const lng = position.coords.longitude;
                    fetch(https:
                    .then(response => response.json())
                    .then(data => {
                        if (data.address) {
                            document.querySelector('input[name="city"]').value = data.address.city || data.address.town || data.address.village || "";
                            if(data.address.state){
                                $("#state").val(data.address.state).trigger("change");
                            }
                            document.querySelector('input[name="pincode"]').value = data.address.postcode || "";
                            document.querySelector('input[name="locality"]').value = data.address.suburb || data.address.neighbourhood || data.address.hamlet || data.address.county || "";
                            document.getElementById('address').value = data.display_name || "";
                        } else {
                            document.getElementById('address').value = lat + ", " + lng;
                        }
                    })
                    .catch(err => {
                        document.getElementById('address').value = lat + ", " + lng;
                    })
                });
            } else {
                alert("Geolocation is not available on your device!");
            }
        }

       
        function validateCheckoutForm() {
            var valid = true;
            
            document.querySelectorAll('.form-control').forEach(function(i) { i.classList.remove('error'); });
            document.querySelectorAll('.error-message').forEach(function(e) { e.classList.remove('active'); });
            
            var required = [
                {name:'name',msg:'Enter full name'},
                {name:'state',msg:'Select state'},
                {name:'city',msg:'Enter city'},
                {name:'locality',msg:'Enter area'},
                {name:'pincode',msg:'Enter pincode'},
                {name:'contact',msg:'Enter contact number'},
                {name:'address',msg:'Enter full address'}
            ];
            required.forEach(function(x){
                var el = document.getElementsByName(x.name)[0];
                var val = el.value.trim();
                // Special for select2
                if(x.name=='state') val = $('#state').val()||'';
                if(!val) {
                    el.classList.add('error');
                    document.getElementById('err_'+x.name).textContent = x.msg + "!";
                    document.getElementById('err_'+x.name).classList.add('active');
                    valid = false;
                }
            });
           
            var pin = document.getElementsByName('pincode')[0].value.trim();
            if(pin && !/^\d{6}$/.test(pin)){
                document.getElementsByName('pincode')[0].classList.add('error');
                document.getElementById('err_pincode').textContent = "Enter valid 6-digit pincode!";
                document.getElementById('err_pincode').classList.add('active');
                valid = false;
            }
           
            var mobile = document.getElementsByName('contact')[0].value.trim();
            if(mobile && !/^\d{10}$/.test(mobile)){
                document.getElementsByName('contact')[0].classList.add('error');
                document.getElementById('err_contact').textContent = "Enter valid 10-digit number!";
                document.getElementById('err_contact').classList.add('active');
                valid = false;
            }
            return valid;
        }
    </script>
</head>
<body>
    <div>
        <div class="checkout-panel" style="position: relative;">
            <a href="cart.jsp" class="back-arrow" title="Go back to cart">
                <span>
                    <i class="bi bi-arrow-left-short" style="color:#232f3e;font-size:2rem;vertical-align:-1px;"></i>
                </span>
            </a>
            <div class="panel-header">
                <div class="checkout-title">
                    <span class="icon"><i class="bi bi-geo-alt"></i></span>
                    Delivery Address
                </div>
            </div>
            <div class="panel-body">
               <form method="post" action="payment.jsp" onsubmit="return validateCheckoutForm();">
                    <div class="form-group">
                        <label class="label-bold">Full Name:</label>
                        <input type="text" name="name" required class="form-control" placeholder="Your full name" />
                        <div id="err_name" class="error-message"></div>
                    </div>
                    <div class="form-group">
                        <label class="label-bold">State:</label>
                        <select name="state" id="state" required class="form-control">
                            <option value="">-- Select State --</option>
                            <option>Andhra Pradesh</option>
                            <option>Arunachal Pradesh</option>
                            <option>Assam</option>
                            <option>Bihar</option>
                            <option>Chhattisgarh</option>
                            <option>Goa</option>
                            <option>Gujarat</option>
                            <option>Haryana</option>
                            <option>Himachal Pradesh</option>
                            <option>Jharkhand</option>
                            <option>Karnataka</option>
                            <option>Kerala</option>
                            <option>Madhya Pradesh</option>
                            <option>Maharashtra</option>
                            <option>Manipur</option>
                            <option>Meghalaya</option>
                            <option>Mizoram</option>
                            <option>Nagaland</option>
                            <option>Odisha</option>
                            <option>Punjab</option>
                            <option>Rajasthan</option>
                            <option>Sikkim</option>
                            <option>Tamil Nadu</option>
                            <option>Telangana</option>
                            <option>Tripura</option>
                            <option>Uttar Pradesh</option>
                            <option>Uttarakhand</option>
                            <option>West Bengal</option>
                            <option>Delhi</option>
                            <option>Puducherry</option>
                            <option>Andaman & Nicobar</option>
                            <option>Chandigarh</option>
                            <option>Dadra & Nagar Haveli</option>
                            <option>Daman & Diu</option>
                            <option>Lakshadweep</option>
                            <option>Ladakh</option>
                            <option>Jammu & Kashmir</option>
                        </select>
                        <div id="err_state" class="error-message"></div>
                    </div>
                    <div class="form-group">
                        <label class="label-bold">City:</label>
                        <input type="text" name="city" required class="form-control" placeholder="City"/>
                        <div id="err_city" class="error-message"></div>
                    </div>
                    <div class="form-group">
                        <label class="label-bold">Locality/Area:</label>
                        <input type="text" name="locality" required class="form-control" placeholder="Type area"/>
                        <div id="err_locality" class="error-message"></div>
                    </div>
                    <div class="form-group">
                        <label class="label-bold">Pincode:</label>
                        <input type="text" name="pincode" required class="form-control" maxlength="6" pattern="\d{6}" placeholder="Type pincode" title="Enter 6 digit pincode"/>
                        <div id="err_pincode" class="error-message"></div>
                    </div>
                    <div class="form-group">
                        <label class="label-bold">Contact Number:</label>
                        <input type="text" name="contact" required class="form-control" maxlength="10" pattern="\d{10}" placeholder="Type number" title="Enter 10 digit number"/>
                        <div id="err_contact" class="error-message"></div>
                    </div>
                    <div class="form-group">
                        <label class="label-bold">Full Address:</label>
                        <textarea name="address" id="address" rows="2" required class="form-control" placeholder="Type full address here"></textarea>
                        <div id="err_address" class="error-message"></div>
                        <button type="button" class="location-btn" onclick="fillCurrentLocation()" title="Fill by location">
                            <i class="bi bi-geo"></i> Use Current Location
                        </button>
                    </div>
                    <div class="text-center mt-4 mb-2">
                        <button type="submit" class="payment-btn">
                            <i class="bi bi-credit-card"></i> Make Payment
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</body>
</html>