function validateForm() {
    let isValid = true;

    // Get input values
    let firstName = document.getElementById("first_name").value.trim();
    let lastName = document.getElementById("last_name").value.trim();
    let dob = document.getElementById("dob").value.trim();
    let accountNumber = document.getElementById("account_number").value.trim();
    let whatsappNumber = document.getElementById("whatsapp_number").value.trim();

    // Regex patterns
    let namePattern = /^[A-Za-z]+$/; // Only letters
    let accountPattern = /^[0-9]+$/; // Only numbers
    let phonePattern = /^[6-9]\d{9}$/; // Valid 10-digit Indian phone number

    // Clear previous error messages
    document.getElementById("firstNameError").innerText = "";
    document.getElementById("lastNameError").innerText = "";
    document.getElementById("dobError").innerText = "";
    document.getElementById("accountNumberError").innerText = "";
    document.getElementById("whatsappNumberError").innerText = "";

    // First Name Validation
    if (!namePattern.test(firstName)) {
        document.getElementById("firstNameError").innerText = "Only letters allowed (no spaces, numbers, or symbols).";
        isValid = false;
    }

    // Last Name Validation
    if (!namePattern.test(lastName)) {
        document.getElementById("lastNameError").innerText = "Only letters allowed (no spaces, numbers, or symbols).";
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

    // Account Number Validation
    // if (!accountPattern.test(accountNumber)) {
    //     document.getElementById("accountNumberError").innerText = "Only numbers allowed (no letters, spaces, or symbols).";
    //     isValid = false;
    // }

    // WhatsApp Number Validation
    if (!phonePattern.test(whatsappNumber)) {
        document.getElementById("whatsappNumberError").innerText = "Enter a valid 10-digit Indian phone number.";
        isValid = false;
    }

    return isValid;
}
