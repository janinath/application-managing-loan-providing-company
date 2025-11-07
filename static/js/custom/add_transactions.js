document.addEventListener("DOMContentLoaded", function () {
//     const logoURL = "{% static 'images/logo/thanal.png' %}";
//     function printModal() {
//     const printableContent = document.querySelector(".printable").innerHTML;
//     const currentDate = new Date().toLocaleDateString();

//     const win = window.open('', '', 'height=700,width=900');
//     win.document.write(`
//         <html>
//         <head>
//             <title>Account Details</title>
//             <style>
//                 body {
//                     font-family: Arial, sans-serif;
//                     margin: 20px;
//                 }
//                 .header {
//                     display: flex;
//                     justify-content: space-between;
//                     align-items: center;
//                     border-bottom: 1px solid #ccc;
//                     padding-bottom: 10px;
//                     margin-bottom: 20px;
//                 }
//                 .logo {
//                     max-height: 60px;
//                 }
//                 .print-date {
//                     font-size: 14px;
//                     color: #555;
//                 }
//                 .content {
//                     width: 100%;
//                 } 
//                 th, td {
//                 text-align: left;
//                 padding: 8px;
//                 vertical-align: top;
//                 }
//             </style>
//         </head>
//         <body>
//             <div class="header">
//                 <div class="logo">
//                     <img src="${logoURL}" alt="Thanal Logo" class="logo">
//                 </div>
//                 <div class="print-date">
//                     Printed on: ${currentDate}
//                 </div>
//             </div>
//             <div class="content" style="margin-top: 20px;">
//                 <h2 style="text-align: center;">Account Details</h2>
//                 ${printableContent}
//             </div>
//         </body>
//         </html>
//     `);

//     win.document.close();
//     win.print();
// }

    

    function downloadDetails() {
        const table = document.querySelector("#printContent table").outerHTML;
        const blob = new Blob([table], { type: "application/msword" });
        const link = document.createElement("a");
        link.href = window.URL.createObjectURL(blob);
        link.download = "thanal_account_details.doc";
        link.click();
    }

    function updateWhatsAppShare() {
        const rows = document.querySelectorAll('#printContent table tbody tr');
        if (rows.length < 6) return;

        const name = rows[0].children[1].textContent.trim();        
        const accountType = rows[1].children[1].textContent.trim();  
        const accNumber = rows[2].children[1].textContent.trim();    
        const amount = rows[3].children[1].textContent.trim();       
        const balance = rows[4].children[1].textContent.trim();      
        const phone = rows[5].children[1].textContent.trim();        

        const message = `Hello ${name},\n\nYour deposit of ${amount} to your ${accountType} account (${accNumber}) was successful.\nNew Balance: ${balance}.\n\nThank you!`;

        const cleanPhone = phone.replace(/\D/g, '');
        const whatsappURL = `https://wa.me/${cleanPhone}?text=${encodeURIComponent(message)}`;

        const whatsappBtn = document.getElementById('whatsappShareBtn');
        if (whatsappBtn) {
            whatsappBtn.href = whatsappURL;
        }
    }

    const depositModal = document.getElementById('depositConfirmModal');
    if (depositModal) {
        depositModal.addEventListener('shown.bs.modal', updateWhatsAppShare);
    }

    // Make these functions accessible globally if needed in onclick
    window.printModal = printModal;
    window.downloadDetails = downloadDetails;
});
