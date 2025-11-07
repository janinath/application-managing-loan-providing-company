
function validateAddThanalForm() {

    let isValid = true;

    // Get input values
    let full_name = document.getElementById("full_name").value.trim();
    let address = document.getElementById("address").value.trim();
    let dob = document.getElementById("dob").value.trim();
    let email = document.getElementById("email").value.trim();
    let whatsapp_number = document.getElementById("whatsapp_number").value.trim();
    let nominee_name = document.getElementById("nominee_name").value.trim();

    // Regex patterns
    let namePattern = /^[A-Za-z\s]+$/; // Only letters
    let phonePattern = /^[6-9]\d{9}$/; // Valid 10-digit Indian phone number

    // Clear previous error messages
    document.getElementById("fullNameError").innerText = "";
    document.getElementById("addressError").innerText = "";
    document.getElementById("dobError").innerText = "";
    document.getElementById("emailError").innerText = "";
    document.getElementById("whatsappNumberError").innerText = "";
    document.getElementById("nomineeNameError").innerText = "";
    // First Name Validation
    if (!namePattern.test(full_name)) {
        document.getElementById("fullNameError").innerText = "Only letters and spaces allowed.";
        isValid = false;
    }
    // address Validation
    if (!address) {
        document.getElementById("addressError").innerText = "Address is required.";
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
    // Nominee Name Validation
    if (!namePattern.test(nominee_name)) {
        document.getElementById("nomineeNameError").innerText = "Only letters allowed (no spaces, numbers, or symbols).";
        isValid = false;
    }

     // Date of Birth Validation
     if (dob === "") {
        document.getElementById("dobError").innerText = "Date of Birth is required.";
        isValid = false;
    } else {
        let birthDate = new Date(dob);
        let today = new Date();
        let age = today.getFullYear() - birthDate.getFullYear();
        let monthDiff = today.getMonth() - birthDate.getMonth();
        let dayDiff = today.getDate() - birthDate.getDate();

        // Adjust age if birth date hasn't occurred this year
        if (monthDiff < 0 || (monthDiff === 0 && dayDiff < 0)) {
            age--;
        }

        if (age < 18) {
            document.getElementById("dobError").innerText = "User must be at least 18 years old.";
            isValid = false;
        }
    }

   

    // WhatsApp Number Validation
    if (!phonePattern.test(whatsapp_number)) {
        document.getElementById("whatsappNumberError").innerText = "Enter a valid 10-digit Indian phone number.";
        isValid = false;
    }

    return isValid;
}
