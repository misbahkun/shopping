function upadateCaseNumber(product, price, isIncreasing) {
   const caseInput = document.getElementById(product + "-number");
   let caseNumber = caseInput.value;
   if (isIncreasing) {
      caseNumber = parseInt(caseNumber) + 1;
   } else if (caseNumber > 0) {
      caseNumber = parseInt(caseNumber) - 1;
   }

   caseInput.value = caseNumber;
   // update case total
   const caseTotal = document.getElementById(product + "-total");
   caseTotal.innerText = caseNumber * price;
   calculateTotal();
}

function getInputvalue(product) {
   const productInput = document.getElementById(product + "-number");
   const productNumber = parseInt(productInput.value);
   return productNumber;
}
function calculateTotal() {
   const phoneTotal = getInputvalue("phone") * 30.0;
   const caseTotal = getInputvalue("case") * 30.0;
   const caseTotalO1 = getInputvalue("case2") * 30.0;
   const caseTotalC1 = getInputvalue("case1") * 30.0;
   const subTotal = phoneTotal + caseTotal + caseTotalC1 + caseTotalO1;
   // const tax = subTotal / 10;
   const totalPrice = subTotal;

   // update on the html
   document.getElementById("sub-total").innerText = subTotal;
   // document.getElementById('tax-amount').innerText = tax;
   document.getElementById("total-price").innerText = totalPrice;
}

document.getElementById("case-plus").addEventListener("click", function () {
   // const caseInput = document.getElementById('case-number');
   // const caseNumber = caseInput.value;
   // caseInput.value = parseInt(caseNumber) + 1;
   upadateCaseNumber("case", 30, true);
});

document.getElementById("case-minus").addEventListener("click", function () {
   // const caseInput = document.getElementById('case-number');
   //     const caseNumber = caseInput.value;
   //    if(caseInput.value > 1){
   //         caseInput.value = parseInt(caseNumber) - 1;
   //    }
   upadateCaseNumber("case", 30, false);
});

// phone price update using add event linstner
document.getElementById("phone-plus").addEventListener("click", function () {
   upadateCaseNumber("phone", 30, true);
});

document.getElementById("phone-minus").addEventListener("click", function () {
   upadateCaseNumber("phone", 30, false);
});

document.getElementById("case1-plus").addEventListener("click", function () {
   // const caseInput = document.getElementById('case-number');
   // const caseNumber = caseInput.value;
   // caseInput.value = parseInt(caseNumber) + 1;
   upadateCaseNumber("case1", 30, true);
});

document.getElementById("case1-minus").addEventListener("click", function () {
   // const caseInput = document.getElementById('case-number');
   //     const caseNumber = caseInput.value;
   //    if(caseInput.value > 1){
   //         caseInput.value = parseInt(caseNumber) - 1;
   //    }
   upadateCaseNumber("case1", 30, false);
});

document.getElementById("case2-plus").addEventListener("click", function () {
   // const caseInput = document.getElementById('case-number');
   // const caseNumber = caseInput.value;
   // caseInput.value = parseInt(caseNumber) + 1;
   upadateCaseNumber("case2", 30, true);
});

document.getElementById("case2-minus").addEventListener("click", function () {
   // const caseInput = document.getElementById('case-number');
   //     const caseNumber = caseInput.value;
   //    if(caseInput.value > 1){
   //         caseInput.value = parseInt(caseNumber) - 1;
   //    }
   upadateCaseNumber("case2", 30, false);
});
