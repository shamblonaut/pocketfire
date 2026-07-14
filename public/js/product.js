const addStockForm = document.getElementById("add-stock-form");
const removeStockForm = document.getElementById("remove-stock-form");
const internalForm = document.getElementById("internal-form");

addStockForm.addEventListener("submit", (event) => {
  event.preventDefault();

  const internalData = new FormData(internalForm);
  const addStockData = new FormData(addStockForm);

  const id = internalData.get("id");
  const current = Number(internalData.get("inventory"));
  const amount = Number(addStockData.get("amount"));

  if (amount === 0) {
    return;
  }

  internalData.delete("id");
  internalData.set("inventory", current + amount);

  fetch(`/products/${id}`, {
    method: "PUT",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(Object.fromEntries(internalData)),
  })
    .then((response) => {
      if (!response.ok) throw new Error("Could not update product");
      window.location.reload();
    })
    .catch((error) => {
      console.error(error);
      alert(error.message);
    });
});

removeStockForm.addEventListener("submit", (event) => {
  event.preventDefault();

  const internalData = new FormData(internalForm);
  const removeStockData = new FormData(removeStockForm);

  const id = internalData.get("id");
  const current = Number(internalData.get("inventory"));
  const amount = Number(removeStockData.get("amount"));

  if (amount === 0) {
    return;
  }

  internalData.delete("id");
  internalData.set("inventory", current - amount);

  fetch(`/products/${id}`, {
    method: "PUT",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(Object.fromEntries(internalData)),
    redirect: "manual",
  })
    .then((response) => {
      if (!response.ok) throw new Error("Could not update product");
      window.location.reload();
    })
    .catch((error) => {
      console.error(error);
      alert(error.message);
    });
});
