function validateForm() {
    let isValid = true;

    const accountInput = document.getElementById("account_number");
    const amountInput = document.getElementById("amount");
    const receiptInput = document.getElementById("receipt");

    const accountError = document.getElementById("account_error");
    const amountError = document.getElementById("amount_error");
    const receiptError = document.getElementById("receipt_error");

    const accountPattern = /^(TD|SD)\d+$/i;
    const amountPattern = /^\d+(\.\d{2})?$/;

    // Validate account number
    if (!accountPattern.test(accountInput.value.trim())) {
        accountError.classList.remove("d-none");
        isValid = false;
    } else {
        accountError.classList.add("d-none");
    }

    // Validate amount
    if (!amountPattern.test(amountInput.value.trim())) {
        amountError.classList.remove("d-none");
        isValid = false;
    } else {
        amountError.classList.add("d-none");
    }

    //Validate receipt
    if (receiptInput.value.trim() === "") {
        receiptError.classList.remove("d-none");
        isValid = false;
    } else {
        receiptError.classList.add("d-none");
    }

    return isValid;
}

function resetErrors() {
    document.getElementById("account_error").classList.add("d-none");
    document.getElementById("amount_error").classList.add("d-none");
}