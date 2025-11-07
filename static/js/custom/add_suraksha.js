function validateAddSurakshaForm() {
    let isValid = true;

    // Get input values
    let business_name = document.getElementById("business_name").value.trim();
    let owner_name = document.getElementById("owner_name").value.trim();
    let whatsapp_number = document.getElementById("contact_number").value.trim();
    let email = document.getElementById("email").value.trim();
    let gst_number = document.getElementById("gst_number").value.trim();
    let business_address = document.getElementById("business_address").value.trim();
    

    // Regex patterns
    let namePattern = /^[A-Za-z\s]+$/; // Only letters
    let phonePattern = /^[6-9]\d{9}$/; // Valid 10-digit Indian phone number

    // Clear previous error messages
    document.getElementById("business_nameError").innerText = "";
    document.getElementById("owner_nameError").innerText = "";
    document.getElementById("contact_numberError").innerText = "";
    document.getElementById("emailError").innerText = "";
    document.getElementById("gst_numberError").innerText = "";
    document.getElementById("business_addressError").innerText = "";
    // Business Name Validation
    if (!business_name) {
        document.getElementById("business_nameError").innerText = "Please Enter Your Business Name.";
        isValid = false;
    }
    // address Validation
    if (!namePattern.test(owner_name)) {
        document.getElementById("owner_nameError").innerText = "Only alphabets and spaces are allowed.";
        isValid = false;
    }
    // Email Validation
    if (email === "") {
        document.getElementById("emailError").innerText = "Email is required.";
        isValid = false;
    } else {
        let emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailPattern.test(email)) {
            document.getElementById("emailError").innerText = "Invalid email format.";
            isValid = false;
        }
    }

    // GST Number Validation
    if (!gst_number) {
        document.getElementById("gst_numberError").innerHTML = "GST Number is required.";
        isValid = false;
    }
     
    // Business Address Validation
    if (!business_address) {
        document.getElementById("business_addressError").innerText = "Business Address is required.";
        isValid = false;
    }
    // WhatsApp Number Validation
    if (!phonePattern.test(whatsapp_number)) {
        document.getElementById("contact_numberError").innerText = "Enter a valid 10-digit Indian phone number.";
        isValid = false;
    }

    return isValid;
}
